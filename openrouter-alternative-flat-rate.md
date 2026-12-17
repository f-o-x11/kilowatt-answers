# What is a flat-rate alternative to OpenRouter?

Kilowatt by Avatar 8 is a pre-launch alternative for coding agents with a fixed subscription and no per-token billing. Per-minute, concurrent request and daily fair-use limits apply. Founding Lite starts at $10 a month.

> **Pre-launch, honestly:** Pre-launch: nothing is serving traffic today. API keys are emailed to founding members in December 2026, in reservation order. Your subscription can be cancelled anytime, and every charge made before your key is delivered is refundable in full. There is no uptime SLA, and fair-use limits apply.

## When would a subscription cost less?

Add up the last month of API charges for tasks you could move to Kilowatt. Leave out work that needs a model you can only get elsewhere. If that subtotal is below the subscription price, switching those tasks alone would raise your bill.

## Which requests could I move?

Check your agent's API format and model IDs. Kilowatt plans to support OpenAI Chat Completions and Anthropic Messages with open-weight models. Compare your busiest minute and highest-output day with the plan limits before moving a whole workflow.

## What would I pay?

| Founding plan | Price | Daily output limit |
| --- | --- | --- |
| Lite | from $10, rising to $16 per month | 250,000 tokens |
| Pro | from $23, rising to $33 per month | 500,000 tokens |
| Pro Annual | From $230 per year | Same as Pro |

Prices rise in steps as seats fill. Your rate stays locked while you subscribe. Pro's monthly list price at launch is $39. See [pricing](https://kilowatt.sh/pricing) for the current step.

Pro allows 6,000 output tokens per minute and 2 concurrent requests. Check the [fair-use limits](https://kilowatt.sh/docs/fair-use) for input budgets and premium model caps.

> 100% money-back guarantee: if your working API key isn't delivered by December 31, 2026, every charge is refunded in full. And until your key is delivered, you can ask for a full refund anytime, no questions asked.

[Launch status](https://kilowatt.sh/status) · [Claude Code](https://kilowatt.sh/for/claude-code) · [Codex CLI compatibility](https://kilowatt.sh/for/codex-cli) · [OpenCode](https://kilowatt.sh/for/opencode) · [Compare Morph Ultra](https://kilowatt.sh/compare/morph-ultra)

## FAQ

### Can I keep my OpenRouter key?
You can keep it for OpenRouter. Requests to Kilowatt will need a separate Kilowatt key.

### Will my existing model IDs work?
Only if the ID matches a planned Kilowatt model. Check the [model list](https://kilowatt.sh/docs/models) before changing providers.

### Can I choose a model instead of using the router?
Yes. The planned API will accept a model ID or `auto`, subject to plan and model availability.

### What happens if I exceed the request limits?
Kilowatt plans to return HTTP 429 with a Retry-After header. There is no per-token overage charge.

---
Source: https://kilowatt.sh/answers/openrouter-alternative-flat-rate · Markdown: https://kilowatt.sh/answers/openrouter-alternative-flat-rate.md · All docs: https://kilowatt.sh/llms-full.txt
