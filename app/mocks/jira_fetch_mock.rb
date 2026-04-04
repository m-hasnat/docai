class JiraFetchMock
  def mock_tickets
    [
      {
        id: "10001",
        key: "PROJ-101",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10001",
        fields: {
          summary: "Fix mobile login bug",
          status: { name: "In Progress" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Bug" },
          priority: { name: "High" },
          commits: [
            { id: "abc123", message: "fix login bug on mobile" },
            { id: "def456", message: "wip" },
            { id: "ghi789", message: "actually fix login bug this time" }
          ]
        }
      },
      {
        id: "10002",
        key: "PROJ-102",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10002",
        fields: {
          summary: "UI improvements",
          status: { name: "In Progress" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Story" },
          priority: { name: "Medium" },
          commits: [
            { id: "jkl012", message: "updated styles" },
            { id: "mno345", message: "asdfgh" },
            { id: "pqr678", message: "fix button alignment on dashboard" },
            { id: "stu901", message: "wip styles" }
          ]
        }
      },
      {
        id: "10003",
        key: "PROJ-103",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10003",
        fields: {
          summary: "Performance improvements",
          status: { name: "In Progress" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Story" },
          priority: { name: "Low" },
          commits: [
            { id: "vwx234", message: "wip" },
            { id: "yza567", message: "wip" }
          ]
        }
      },
      {
        id: "10004",
        key: "PROJ-104",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10004",
        fields: {
          summary: "Refactor authentication service",
          status: { name: "Code Review" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Story" },
          priority: { name: "High" },
          commits: [
            { id: "bcd111", message: "refactor auth service to use JWT" },
            { id: "cde222", message: "add token expiry handling" },
            { id: "def333", message: "wip" }
          ]
        }
      },
      {
        id: "10005",
        key: "PROJ-105",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10005",
        fields: {
          summary: "Add pagination to user list",
          status: { name: "Code Review" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Story" },
          priority: { name: "Medium" },
          commits: [
            { id: "efg444", message: "add pagination logic to users index" },
            { id: "fgh555", message: "fix off by one error in page count" }
          ]
        }
      },
      {
        id: "10006",
        key: "PROJ-106",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10006",
        fields: {
          summary: "Fix memory leak in background jobs",
          status: { name: "Code Review" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Bug" },
          priority: { name: "High" },
          commits: [
            { id: "ghi666", message: "identify memory leak in job processor" },
            { id: "hij777", message: "fix object retention in sidekiq worker" },
            { id: "ijk888", message: "asdfgh" }
          ]
        }
      },
      {
        id: "10007",
        key: "PROJ-107",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10007",
        fields: {
          summary: "Write integration tests for payments",
          status: { name: "Ready for QA" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Task" },
          priority: { name: "High" },
          commits: [
            { id: "jkl999", message: "add stripe payment integration tests" },
            { id: "klm000", message: "mock stripe webhook responses in tests" }
          ]
        }
      },
      {
        id: "10008",
        key: "PROJ-108",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10008",
        fields: {
          summary: "Update onboarding email templates",
          status: { name: "Ready for QA" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Task" },
          priority: { name: "Low" },
          commits: [
            { id: "lmn123", message: "redesign welcome email template" },
            { id: "mno234", message: "wip" },
            { id: "nop345", message: "fix broken links in onboarding email" }
          ]
        }
      },
      {
        id: "10009",
        key: "PROJ-109",
        self: "https://your-domain.atlassian.net/rest/api/3/issue/10009",
        fields: {
          summary: "Migrate legacy user profiles to new schema",
          status: { name: "Done" },
          assignee: { displayName: "Fahim Muntasir", accountId: "abc123" },
          issuetype: { name: "Story" },
          priority: { name: "High" },
          commits: [
            { id: "opq456", message: "write migration script for user profiles" },
            { id: "pqr567", message: "test migration on staging data" },
            { id: "qrs678", message: "run migration on production" },
            { id: "rst789", message: "wip" }
          ]
        }
      }
    ]
  end
end
