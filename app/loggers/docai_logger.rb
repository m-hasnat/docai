module DocaiLogger
  def self.sprint_summary(results)
    output = []
    output << "\n========================================"
    output << "🏃 Sprint Summary | Total Tickets: #{results.length}"
    output << "========================================"

    results.each do |result|
      ticket = result[:ticket]
      commits = ticket[:fields][:commits]
      summary = result[:summary]
      status = ticket[:fields][:status][:name]
      status_info = result[:status_info]
      noise = commits.count { |c| !::CommitScorerService.new(c).meaningful? }
      meaningful = commits.length - noise

      output << "\n========================================"
      output << "#{status_info[:icon]} #{ticket[:key]} | #{ticket[:fields][:summary]}"
      output << "Status: #{status} | #{status_info[:completion]} complete | #{status_info[:pr_signal]}"
      output << "========================================"
      output << "Commits Processed: #{commits.length}"
      output << "Meaningful: #{meaningful} | Noise Filtered: #{noise}"
      if summary.nil?
        output << "Summary: ⚠️  Please edit summary manually as there were no meaningful commits."
      else
        output << "Summary: #{summary}"
      end
      output << "Tokens — Input: #{result[:usage][:input_tokens]} | Output: #{result[:usage][:output_tokens]} | Total: #{result[:usage][:total_tokens]}"
      output << "Cost — $#{"%.8f" % result[:cost][:total_cost]}"
      output << "========================================"
    end

    total_input = results.sum { |r| r[:usage][:input_tokens] }
    total_output = results.sum { |r| r[:usage][:output_tokens] }
    total_tokens = results.sum { |r| r[:usage][:total_tokens] }
    total_cost = results.sum { |r| r[:cost][:total_cost] }

    output << "\n========================================"
    output << "💰 Sprint Totals"
    output << "========================================"
    output << "Total Tickets: #{results.length}"
    output << "Tokens — Input: #{total_input} | Output: #{total_output} | Total: #{total_tokens}"
    output << "Total Cost — $#{"%.8f" % total_cost}"
    output << "========================================"
    output << "\n========================================"
    output << "🎯 Sprint Commitment: #{::StatusHelper.sprint_commitment(results)}"
    output << "========================================"

    output.join("\n")
  end

  def self.save_to_file(results)
    FileUtils.mkdir_p("reports")
    timestamp = Time.now.strftime("%Y-%m-%d_%H-%M")
    filename = "reports/docai_#{timestamp}.txt"
    content = sprint_summary(results)
    File.write(filename, content)
    filename
  end

  def self.standup_summary(results)
    output = []
    output << "\n========================================"
    output << "📋 Standup Summary"
    output << "========================================"

    results.each do |result|
      ticket = result[:ticket]
      status_info = result[:status_info]
      jira_url = "#{ticket[:self].split('/rest').first}/browse/#{ticket[:key]}"

      output << "#{status_info[:icon]} [#{ticket[:key]}](#{jira_url}): #{ticket[:fields][:status][:name]} | #{status_info[:completion]} complete"
    end

    output << "\n========================================"
    output << "🎯 Sprint Commitment: #{::StatusHelper.sprint_commitment(results)}"
    output << "========================================"
    output.join("\n")
  end
end
