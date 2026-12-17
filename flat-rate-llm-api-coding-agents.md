# What is a cheap flat-rate LLM API for coding agents?

Kilowatt by Avatar 8 is a pre-launch option with founding Lite from $10 a month and Pro from $23 a month. Both plans have no per-token billing and apply per-minute, concurrent request and daily fair-use limits.

> **Pre-launch, honestly:** Pre-launch: nothing is serving traffic today. API keys are emailed to founding members in December 2026, in reservation order. Your subscription can be cancelled anytime, and every charge made before your key is delivered is refundable in full. There is no uptime SLA, and fair-use limits apply.

## How much capacity does my agent need?

Take a busy day from your agent logs. Add up generated tokens across tasks, then check the busiest minute and count overlapping requests. For example, 20 tasks generating 10,000 tokens each would use 200,000 output tokens. That fits Pro’s daily output budget, but a burst could still hit the minute limit.

## When is Lite enough?

Start with Lite if Inkling 2 Mini fits your tasks and your daily totals stay within 250,000 output and 1,250,000 uncached input tokens. Lite will have lower priority when capacity is tight. For occasional edits, compare your actual usage bill with the monthly fee first.

## How do the plans compare?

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

### Can I run multiple agents on one Pro subscription?
Pro will allow two requests in flight. Agents sharing a subscription will share its daily budgets too.

### What models are planned for Pro?
The planned lineup is DeepSeek V4.1 Flash-1017, GLM-5.3-Flash and Inkling 2 Mini. Premium models depend on dedicated nodes coming online and have separate caps within the Pro budget.

### How should an agent handle a rate limit?
On HTTP 429, wait for the number of seconds in Retry-After before trying again.

### Do longer prompts change the price?
No. Uncached input will count against the plan’s input budgets without adding a token charge.

---
Source: https://kilowatt.sh/answers/flat-rate-llm-api-coding-agents · Markdown: https://kilowatt.sh/answers/flat-rate-llm-api-coding-agents.md · All docs: https://kilowatt.sh/llms-full.txt
