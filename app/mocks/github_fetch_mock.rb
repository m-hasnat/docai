class GithubFetchMock
  def mock_pr_for_ticket(ticket_key)
    prs = {
      "PROJ-101" => {
        id: 1001,
        number: 42,
        state: "open",
        title: "Fix mobile login bug",
        html_url: "https://github.com/your-org/your-repo/pull/42",
        merged: false,
        merged_at: nil,
        user: { login: "fahim-muntasir" },
        review_decision: "REVIEW_REQUIRED",
        reviews: []
      },
      "PROJ-102" => {
        id: 1002,
        number: 43,
        state: "open",
        title: "UI improvements",
        html_url: "https://github.com/your-org/your-repo/pull/43",
        merged: false,
        merged_at: nil,
        user: { login: "fahim-muntasir" },
        review_decision: "REVIEW_REQUIRED",
        reviews: []
      },
      "PROJ-103" => nil, # No PR — still investigating
      "PROJ-104" => {
        id: 1004,
        number: 44,
        state: "open",
        title: "Refactor authentication service",
        html_url: "https://github.com/your-org/your-repo/pull/44",
        merged: false,
        merged_at: nil,
        user: { login: "fahim-muntasir" },
        review_decision: "REVIEW_REQUIRED",
        reviews: [
          { state: "COMMENTED", user: { login: "reviewer1" } }
        ]
      },
      "PROJ-105" => {
        id: 1005,
        number: 45,
        state: "open",
        title: "Add pagination to user list",
        html_url: "https://github.com/your-org/your-repo/pull/45",
        merged: false,
        merged_at: nil,
        user: { login: "fahim-muntasir" },
        review_decision: "REVIEW_REQUIRED",
        reviews: [
          { state: "CHANGES_REQUESTED", user: { login: "reviewer2" } }
        ]
      },
      "PROJ-106" => {
        id: 1006,
        number: 46,
        state: "open",
        title: "Fix memory leak in background jobs",
        html_url: "https://github.com/your-org/your-repo/pull/46",
        merged: false,
        merged_at: nil,
        user: { login: "fahim-muntasir" },
        review_decision: "APPROVED",
        reviews: [
          { state: "APPROVED", user: { login: "reviewer1" } }
        ]
      },
      "PROJ-107" => {
        id: 1007,
        number: 47,
        state: "open",
        title: "Write integration tests for payments",
        html_url: "https://github.com/your-org/your-repo/pull/47",
        merged: false,
        merged_at: nil,
        user: { login: "fahim-muntasir" },
        review_decision: "APPROVED",
        reviews: [
          { state: "APPROVED", user: { login: "reviewer2" } }
        ]
      },
      "PROJ-108" => {
        id: 1008,
        number: 48,
        state: "open",
        title: "Update onboarding email templates",
        html_url: "https://github.com/your-org/your-repo/pull/48",
        merged: false,
        merged_at: nil,
        user: { login: "fahim-muntasir" },
        review_decision: "APPROVED",
        reviews: [
          { state: "APPROVED", user: { login: "reviewer1" } }
        ]
      },
      "PROJ-109" => {
        id: 1009,
        number: 49,
        state: "closed",
        title: "Migrate legacy user profiles to new schema",
        html_url: "https://github.com/your-org/your-repo/pull/49",
        merged: true,
        merged_at: "2026-04-03T10:00:00Z",
        user: { login: "fahim-muntasir" },
        review_decision: "APPROVED",
        reviews: [
          { state: "APPROVED", user: { login: "reviewer1" } },
          { state: "APPROVED", user: { login: "reviewer2" } }
        ]
      }
    }
    prs[ticket_key]
  end
end
