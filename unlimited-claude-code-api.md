# Is there a cheap unlimited API for Claude Code?

Kilowatt by Avatar 8 plans to offer Claude Code users a subscription from $10 a month on Lite. “Unlimited” means no per-token billing, with per-minute, concurrency and daily fair-use limits. The planned service will run open-weight models, so it won’t include Anthropic’s Claude models.

> **Pre-launch, honestly:** Pre-launch: nothing is serving traffic today. API keys are emailed to founding members in December 2026, in reservation order. Your subscription can be cancelled anytime, and every charge made before your key is delivered is refundable in full. There is no uptime SLA, and fair-use limits apply.

## What changes inside Claude Code?

You keep the terminal client. After key delivery, set `ANTHROPIC_BASE_URL` to `https://api.kilowatt.sh` and use your Kilowatt key for `ANTHROPIC_AUTH_TOKEN`. The client will send requests to Kilowatt, so review which files and project context it includes.

## How do I pick a plan for long sessions?

Check both sides of a typical edit. Reading files uses input tokens, while writing a patch uses output tokens. A session that repeatedly reads a large repository can reach its uncached input budget even if the patches are short.

## What are the subscription prices and limits?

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

### Does a reservation give me Claude access?
No. It reserves access to Kilowatt’s planned API. Claude Code is the client in this setup.

### Which model is planned for Lite?
The planned Lite model is Inkling 2 Mini.

### Can I run two requests at once?
Pro will allow two in-flight requests. Both will draw from the same subscription budgets.

### Does cached project context count toward daily input?
Cached input will be exempt up to 30 times the daily uncached input budget. Beyond that ceiling it will count as uncached input.

---
Source: https://kilowatt.sh/answers/unlimited-claude-code-api · Markdown: https://kilowatt.sh/answers/unlimited-claude-code-api.md · All docs: https://kilowatt.sh/llms-full.txt
