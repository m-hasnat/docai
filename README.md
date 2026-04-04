# DocAI

A Rails API that fetches a developer's active sprint tickets from Jira, retrieves associated PR data from GitHub, and uses OpenAI to generate human-readable status summaries per ticket.

## What It Does

- Fetches all tickets assigned to a user in the current sprint
- Retrieves associated pull requests for each ticket
- Filters noise commits using a heuristic scoring system
- Summarizes meaningful commits into clean Jira status updates using GPT-4o-mini
- Tracks token usage and cost per ticket and per sprint
- Caches summaries in Redis to avoid redundant API calls
- Outputs a standup summary or saves a full report to file

## Workflow Options

```bash
# Save full status report to file
curl -X POST http://localhost:3000/api/v1/summarize -d "choice=1"

# Get standup summary in terminal
curl -X POST http://localhost:3000/api/v1/summarize -d "choice=2"

# Both
curl -X POST http://localhost:3000/api/v1/summarize -d "choice=3"
```

## Setup

### Prerequisites

- Ruby 3.4+
- Rails 8+
- Redis
- OpenAI API key

### Installation

```bash
git clone https://github.com/your-username/docai.git
cd docai
bundle install
```

### Configure OpenAI API Key

```bash
VISUAL="code --wait" bin/rails credentials:edit
```

Add:

```yaml
openai:
  api_key: your_api_key_here
```

### Start Redis

```bash
brew services start redis
```

### Start Server

```bash
rails server
```

## Architecture

app/
controllers/ # HTTP layer - thin, delegates to services
services/ # Business logic and external API orchestration
commit_summarizer_service.rb # OpenAI integration + Redis caching
sprint_fetch_service.rb # Orchestrates ticket + PR fetching
run_cache_service.rb # In-memory run-scoped PR cache
scoring/ # Commit heuristic scoring
commit_scorer_service.rb
loggers/ # Output formatting
docai_logger.rb
helpers/ # Shared utilities
status_helper.rb # Status resolution + sprint commitment
token_cost_helper.rb # OpenAI cost calculation
user_prompt_helper.rb # User input handling
mocks/ # Jira and GitHub mock data
jira_fetch_mock.rb
github_fetch_mock.rb

## Ruby Version

- Ruby 3.4.9

## System Dependencies

- Redis — persistent summary caching
- OpenAI API — commit summarization via GPT-4o-mini

## Configuration

All secrets are stored in Rails encrypted credentials.

```bash
VISUAL="code --wait" bin/rails credentials:edit
```

Required keys:

```yaml
openai:
  api_key: your_api_key_here
```

## Token Reduction Strategy

| Optimization                         | Impact                               |
| ------------------------------------ | ------------------------------------ |
| Trim system prompt                   | ~46% input token reduction           |
| Filter noise commits before API call | Removes wasted tokens                |
| Skip API call for all-noise tickets  | Zero cost for uninvestigated tickets |
| JSON structured input                | Better model comprehension           |

## Caching Strategy

### Layer 1 — Run-scoped (in-memory)

- Scope: single request
- Purpose: deduplicate PR fetches when multiple tickets share a PR
- Storage: Ruby Hash, cleared after each run

### Layer 2 — Persistent (Redis)

- Scope: across requests, 24hr TTL
- Purpose: avoid re-summarizing unchanged tickets
- Key: `ticket_key + sorted commit IDs`
- Result: 8000ms → 3ms on cached runs

## Sprint Output Example

🔴 PROJ-101: In Progress | 10-30% complete
🟡 PROJ-104: Code Review | 40-70% complete
🟢 PROJ-109: Done | 90-100% complete
🎯 Sprint Commitment: 🚨 At Risk

## How to Run

```bash
# Load aliases (one time per terminal session)
source .env.sh

# Then just run:
docai_file      # Save full report to file
docai_standup   # Get standup summary
docai_both      # Both
```

And add `.env.sh` to `.gitignore` so it stays local:

```bash
echo ".env.sh" >> .gitignore
```

But also add a `.env.sh.example` to the repo so other users know what to create:

```bash
# DocAI CLI aliases
# Copy this file: cp .env.sh.example .env.sh
# Then run: source .env.sh

alias docai_file="curl -X POST http://localhost:3000/api/v1/summarize -d 'choice=1'"
alias docai_standup="curl -X POST http://localhost:3000/api/v1/summarize -d 'choice=2'"
alias docai_both="curl -X POST http://localhost:3000/api/v1/summarize -d 'choice=3'"
```

## Services

- **Redis** — persistent caching layer, 24hr TTL per ticket summary
- **OpenAI GPT-4o-mini** — commit summarization

## Future Improvements

- Replace mock data with real Jira REST API integration
- Replace mock PR data with real GitHub REST API integration
- Move OpenAI pricing constants to environment config
- Add cache invalidation when new commits are pushed
- Add Sidekiq for background job processing
- Add GraphQL layer for flexible querying
- Add multi-PR support per ticket
- Add web or mobile interface

## Tech Stack

- Ruby on Rails 8 (API mode)
- OpenAI GPT-4o-mini
- Redis
- REST API
