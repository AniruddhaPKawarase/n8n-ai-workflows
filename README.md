# n8n AI Workflow Templates

Production-ready n8n workflow templates with native AI nodes. Replace fragile Python scripts with visual, maintainable automation.

**Results:** Replaced 2,000 lines of Python with 12 workflows. Reduced debugging time by 80%.

---

## What's Included

| Template | Description | Nodes |
|----------|-------------|-------|
| [Content Pipeline](workflows/content_pipeline.json) | Weekly trend research across HackerNews, ArXiv, and GitHub Trending. AI ranks topics by relevance. | 7 |
| [Lead Enrichment](workflows/lead_enrichment.json) | Webhook-triggered lead scoring with Clearbit enrichment. Routes high-score leads to Slack. | 5 |
| [Infra Monitor](workflows/infra_monitor.json) | 5-minute health checks on endpoints with AI-powered error analysis and Slack alerts. | 6 |

## Quick Start

```bash
# Clone the repo
git clone https://github.com/AniruddhaKawarase/n8n-ai-workflows.git
cd n8n-ai-workflows

# Copy environment config
cp .env.example .env
# Edit .env with your values

# Start n8n
docker compose up -d

# Access n8n at http://localhost:5678
```

Or use the setup script:

```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

## n8n vs Make vs Zapier

| Feature | n8n | Make | Zapier |
|---------|-----|------|--------|
| **Self-hosted** | Yes | No | No |
| **Native AI nodes** | Yes (OpenAI, Ollama, LangChain) | Limited | Limited |
| **Code nodes** | JavaScript + Python | Limited | Limited |
| **Pricing** | Free (self-hosted) | Per operation | Per task |
| **Workflow as code** | JSON export/import | No | No |
| **Local AI (Ollama)** | Native support | No | No |
| **Error handling** | Built-in retry, error workflows | Basic | Basic |
| **Version control** | Git-friendly JSON | Not possible | Not possible |
| **Community nodes** | 900+ | 1,500+ | 7,000+ |
| **Data stays on your server** | Yes | No | No |

**Verdict:** n8n wins for engineers who want full control, local AI, and git-friendly workflows.

## Workflow Descriptions

### Content Pipeline (`content_pipeline.json`)

Runs every Monday at 8 AM. Pulls trending topics from HackerNews, ArXiv, and GitHub Trending. An AI node (OpenAI or Ollama) ranks and filters topics by relevance to your niche. Results are written to Google Sheets and a summary is posted to Slack.

### Lead Enrichment (`lead_enrichment.json`)

Triggered by a Typeform webhook. Enriches the lead with Clearbit data, runs a scoring algorithm (company size, role, tech stack), and routes leads scoring above 80 to a Slack channel for immediate follow-up.

### Infra Monitor (`infra_monitor.json`)

Runs every 5 minutes. Checks your endpoint health, compares response times against baseline thresholds, and uses an AI node to analyze error patterns when degradation is detected. Sends Slack alerts with context.

## Self-Hosting Setup

### Requirements

- Docker and Docker Compose
- (Optional) Ollama for local AI inference

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `N8N_BASIC_AUTH_USER` | n8n login username | `admin` |
| `N8N_BASIC_AUTH_PASSWORD` | n8n login password | `changeme` |
| `N8N_ENCRYPTION_KEY` | Encryption key for credentials (32+ chars) | - |
| `OLLAMA_HOST` | Ollama server URL for local AI | `http://host.docker.internal:11434` |

### Steps

1. Copy `.env.example` to `.env` and fill in your values.
2. Generate an encryption key: `openssl rand -hex 16`
3. Run `docker compose up -d`
4. Open `http://localhost:5678` and log in.
5. Import workflows from the `workflows/` directory via the n8n UI.

## Author

**Aniruddha Kawarase**

- Medium: [@aniruddha-kawarase](https://medium.com/@aniruddha-kawarase)
- GitHub: [@AniruddhaKawarase](https://github.com/AniruddhaKawarase)

## License

MIT License. See [LICENSE](LICENSE) for details.
