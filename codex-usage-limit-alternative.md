# What is an alternative when I hit a Codex usage limit?

A separate provider can handle coding tasks in a compatible client, but it cannot increase your Codex quota. Kilowatt by Avatar 8 is pre-launch and plans to support only Codex CLI versions that accept `wire_api = "chat"`. If your version requires the Responses API, Kilowatt won’t work with it.

> **Pre-launch, honestly:** Pre-launch: nothing is serving traffic today. API keys are emailed to founding members in December 2026, in reservation order. Your subscription can be cancelled anytime, and every charge made before your key is delivered is refundable in full. There is no uptime SLA, and fair-use limits apply.

## How do I check my CLI before paying?

Look up the supported provider settings for your installed release. Recent Codex CLI releases require the Responses API. If your release only accepts `responses`, skip the Kilowatt configuration and consider a compatible client such as [OpenCode](https://kilowatt.sh/for/opencode).

## Which limits would apply to a separate provider?

Requests sent to Kilowatt would use its own open-weight models and fair-use budgets. For parallel tasks, count how many requests overlap. A code review and a test-writing task could occupy both Pro request slots at once.

## What does a separate subscription cost?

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

### Will a Kilowatt key reset my Codex limit?
No. A Kilowatt key will authenticate requests to Kilowatt only.

### Can I use Kilowatt as a fallback today?
No. Reservations are open, but inference is still pre-launch.

### Is an OpenAI-compatible base URL enough?
No. The client must also support the planned Chat Completions format. Changing the URL alone won’t translate Responses API requests.

### Does annual billing increase my daily budget?
No. Pro Annual has the same daily and per-minute budgets as monthly Pro.

---
Source: https://kilowatt.sh/answers/codex-usage-limit-alternative · Markdown: https://kilowatt.sh/answers/codex-usage-limit-alternative.md · All docs: https://kilowatt.sh/llms-full.txt
