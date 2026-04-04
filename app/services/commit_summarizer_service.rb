class CommitSummarizerService
  def initialize(commits, cache_key)
    @commits = commits
    @cache_key = cache_key
    @client = OpenAI::Client.new(access_token: Rails.application.credentials.openai[:api_key])
  end

  def summarize
    cached = REDIS.get(@cache_key)
    if cached
      puts "🟢 REDIS CACHE HIT: #{@cache_key}"
      return JSON.parse(cached, symbolize_names: true)
    end

    puts "🔴 REDIS CACHE MISS: #{@cache_key}"

    meaningful_commits = @commits.select { |c| CommitScorerService.new(c).meaningful? }

    if meaningful_commits.empty?
      result = {
        summary: nil,
        usage: { input_tokens: 0, output_tokens: 0, total_tokens: 0 },
        cost: { input_cost: 0, output_cost: 0, total_cost: 0 },
        no_meaningful_commits: true
      }
      REDIS.setex(@cache_key, 86400, result.to_json)
      return result
    end

    response = @client.chat(
      parameters: {
        model: "gpt-4o-mini",
        messages: [
          { role: "system", content: system_prompt },
          { role: "user", content: user_prompt }
        ],
        max_tokens: 300,
        temperature: 0.3
      }
    )

    usage = {
      input_tokens: response.dig("usage", "prompt_tokens"),
      output_tokens: response.dig("usage", "completion_tokens"),
      total_tokens: response.dig("usage", "total_tokens")
    }

    cost = TokenCostHelper.calculate(usage)

    result = {
      summary: response.dig("choices", 0, "message", "content"),
      usage: usage,
      cost: cost
    }

    REDIS.setex(@cache_key, 86400, result.to_json)
    result
  end

  private

  def system_prompt
    "Summarize git commits into a concise Jira ticket status update."
  end

  def user_prompt
    meaningful_commits = @commits.select do |c|
      CommitScorerService.new(c).meaningful?
    end

    commits_json = meaningful_commits.map { |c| { id: c[:id], message: c[:message] } }.to_json

    "Summarize these commits:\n#{commits_json}"
  end
end
