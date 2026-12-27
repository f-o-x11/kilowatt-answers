Canonical version: https://kilowatt.sh/answers/llm-gateway-routing-failover

# How should an LLM gateway handle rate limits and outages?

Pick a primary provider and one approved fallback for each task. Give them a shared deadline. If the primary can’t answer in time, switch only while it’s safe to replay the request. Once an agent has started editing files, recovery starts with checking what changed.

> **Pre-launch, honestly:** Pre-launch: nothing is serving traffic today. Keys ship to founding members before December 31, 2026. Every charge before key delivery is refundable in full. There is no uptime SLA, and fair-use limits apply.

## Which requests can use a fallback?

If you pay for a gateway such as OpenRouter, LiteLLM, Portkey or Requesty, start with a trace of one real coding session. Identify the client, the gateway and the upstream provider that served each turn. Find out which layers already retry and whether you can see each attempt.

Take two requests from that session. A short explanation of a compiler error might work on several models. A patch request might include a long conversation, private source code and a tool definition with a strict schema. A backup that handles the explanation could reject the patch or return a tool call your client can’t parse.

Write a routing rule for each task. For the patch, try the same model version on a second provider first. Check context length, output limits, tool support, data retention and region before allowing that route. If no approved provider qualifies, stop and tell the developer why. For the explanation, you might allow a different model after checking sample answers and setting a cost ceiling.

Check whether the two routes share a quota or deployment. Two model aliases backed by the same exhausted account won’t help with an account limit.

## When should I retry, switch or stop?

Give one layer control of retries. If the client makes three attempts and the gateway makes three per client attempt, one click can generate nine upstream requests. Count the first call and every fallback against the same attempt limit.

- **HTTP 429.** Find out whose limit you hit. For an upstream limit, honor `Retry-After` on that route. Use an independent approved route if the wait is too long. For a gateway-wide quota, queue the work or return the reset time if known.
- **HTTP 502, 503 or 504.** For a request that’s safe to repeat, try a short delay or switch if the primary is already failing across requests. Use exponential backoff with jitter. For example, pick a random delay up to 250 milliseconds, then up to 500 milliseconds, with a cap. Respect any longer server-requested wait.
- **Invalid request or access denied.** Check the payload, credentials and permissions. Repeating the same malformed request wastes capacity. Keep access restrictions in force across every route.

## How much time should the primary get?

Suppose a developer will wait eight seconds for output to start. Allow the primary three seconds to send the first token. If it times out, cancel that attempt and give the fallback the remaining time, allowing for connection setup and any delay already spent. If the primary returns a 429 asking you to wait 30 seconds, you can make that decision immediately.

Set separate limits for connecting, waiting for the first token and waiting between chunks. Also cap total elapsed time so a trickle of tokens can’t keep a job open forever. A background review can wait in a queue longer than an editor completion.

## How do I keep a failing provider out of rotation?

Use a circuit breaker to track recent failures for each provider, model and region. After enough timeouts or server errors in a rolling window, open the circuit and skip that route. Keep account-specific throttling separate so one busy team can’t take the route offline for everyone.

After a cooldown, let a few requests through. For a health check, send a small synthetic prompt through the same gateway and model, then validate the response. A successful connection alone tells you little about whether the model can return a valid tool call. Restore traffic gradually after successful probes. Reopen the circuit if failures resume.

Limit concurrency on the fallback too. If it fills up, pause background work first so interactive requests still have room.

## What if the stream breaks halfway through?

Mark the response incomplete. Don’t append a second model’s output to the first model’s partial answer. Discard incomplete tool arguments. If the client already displayed text, offer a clean restart and make the interruption visible.

For tools that change state, assign a stable operation ID before execution and record the result. Pass that ID as an idempotency key where the tool supports one. If a create-issue call times out, look up the operation before trying again. A new model response may supply a different tool call ID for the same action. If you can’t establish whether the issue exists, ask for review.

## What should I log?

Give each user request one trace ID. Record every attempt under it with the requested model, actual upstream and model, elapsed time, time to first token, status and reason for switching. Mark which attempt supplied the final answer. If the gateway hides the upstream, record it as unknown and keep the gateway request ID for support.

Track fallback frequency and cost alongside final success rates. A steady success rate can hide a primary outage if the backup serves every request. Keep prompts, source files and credentials out of routing logs.

## Failover test checklist

Use a stub upstream in staging and synthetic requests. Check the trace and the client’s behavior for each case.

- Return a 429 with a wait longer than the deadline. Verify that the primary gets no early retry.
- Delay the first token. Confirm the fallback starts with time left and a late primary response never reaches the user.
- Return repeated 503s. Watch the breaker open, then restore the primary and verify gradual recovery.
- Drop a stream after a tool succeeds but before its result arrives. Confirm that only one issue exists after recovery.
- Send a request that exceeds the backup’s context window. Check that the client gets a clear error and no code gets silently truncated.
- Fail both routes. Verify the attempt count, total wait and final error against your policy.

## Where does Kilowatt fit?

Kilowatt by Avatar 8 plans to accept a model ID or `auto` and return HTTP 429 with `Retry-After` at [fair-use limits](https://kilowatt.sh/docs/fair-use). The private GPU test has not started. Keep Kilowatt out of your active fallback list until you have access and can run your own checks.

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

### Can I switch providers without changing models?
Yes, if both serve the version you need. Replay representative requests to check that both handle your tool definitions and streaming format.

### What if the gateway itself goes down?
A rule inside an unreachable gateway can’t run. If you need a second path, configure it in the calling application and test it with the gateway disconnected.

### Does a timeout mean the provider stopped working?
No. The provider may finish after your client stops waiting. Check usage records for both attempts when estimating the cost of retries.

### How often should I test failover?
Run the checklist before changing a model, gateway policy or client retry setting. Repeat it after an incident using the failure pattern you observed.

---
Source: https://kilowatt.sh/answers/llm-gateway-routing-failover · Markdown: https://kilowatt.sh/answers/llm-gateway-routing-failover.md · All docs: https://kilowatt.sh/llms-full.txt
