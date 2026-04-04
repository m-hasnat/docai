module StatusHelper
  def self.resolve(status, pr)
    case status
    when "In Progress"
      if pr.nil?
        { icon: "🔴", completion: "0-10%", pr_signal: "Still Investigating", label: "At Risk" }
      else
        { icon: "🔴", completion: "10-30%", pr_signal: "PR exists", label: "Needs Attention" }
      end
    when "Code Review"
      { icon: "🟡", completion: "40-70%", pr_signal: "PR in code review", label: "In Progress" }
    when "Ready for QA"
      { icon: "🟢", completion: "70-80%", pr_signal: "PR approved", label: "On Track" }
    when "Done"
      { icon: "🟢", completion: "90-100%", pr_signal: "PR merged", label: "Completed" }
    else
      { icon: "⚪", completion: "Unknown", pr_signal: "Unknown", label: "Unknown" }
    end
  end

  def self.sprint_commitment(results)
    labels = results.map { |r| r[:status_info][:label] }
    if labels.include?("At Risk")
      "🚨 At Risk"
    elsif labels.include?("Needs Attention")
      "⚠️ Needs Attention"
    elsif labels.all? { |l| l == "Completed" }
      "✅ Completed"
    else
      "🔄 On Track"
    end
  end
end
