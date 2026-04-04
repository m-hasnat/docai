class SprintFetchService
  def fetch
    tickets = JiraFetchMock.new.mock_tickets
    github = GithubFetchMock.new
    run_cache = RunCacheService.new

    results = tickets.map do |ticket|
      commits = ticket[:fields][:commits]

      pr = run_cache.fetch("pr_#{ticket[:key]}") do
        github.mock_pr_for_ticket(ticket[:key])
      end

      status_info = ::StatusHelper.resolve(ticket[:fields][:status][:name], pr)
      cache_key = "#{ticket[:key]}_#{commits.map { |c| c[:id] }.sort.join('_')}"
      result = CommitSummarizerService.new(commits, cache_key).summarize

      {
        ticket: ticket,
        pr: pr,
        summary: result[:summary],
        usage: result[:usage],
        cost: result[:cost],
        status_info: status_info
      }
    end

    run_cache.clear
    results
  end
end
