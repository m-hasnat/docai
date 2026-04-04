class Api::V1::SummarizeController < ApplicationController
  def create
    choice = ::UserPromptHelper.ask_workflow_choice(params)
    results = SprintFetchService.new.fetch

    output = case choice
    when "1"
      filename = DocaiLogger.save_to_file(results)
      "✅ Status saved to #{filename}"
    when "2"
      DocaiLogger.standup_summary(results)
    when "3"
      filename = DocaiLogger.save_to_file(results)
      "#{DocaiLogger.standup_summary(results)}\n\n✅ Status also saved to #{filename}"
    else
      "Invalid choice."
    end

    render plain: output
  end
end
