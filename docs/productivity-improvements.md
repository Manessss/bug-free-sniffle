# Productivity improvements for Hermes + OMH + OmniRoute

## Goal

Match a reference ChatGPT workflow on representative tasks: understand the request, use real tools, recover from failures, verify outputs and deliver usable files or actions. Results depend on the underlying model, tool access and provider limits. The items below are proposed work, pending local validation.

## 1. Establish the baseline

- [ ] Record versions, operating system, available tools, model IDs, context limits and quotas. Keep credentials out of the repository.
- [ ] Run the same test tasks on Hermes alone, Hermes with OMH, and Hermes with OMH plus reviewed catalog skills. Keep model routes fixed for comparisons where possible.
- [ ] Verify a real parent and worker request reaches the intended OmniRoute endpoint. Capture redacted route metadata and test tool calling, streaming, context limits and vision separately.
- [ ] Measure success rate, interventions, elapsed time, token usage and duplicate side effects. Record unavailable metrics as unknown.
- [ ] Compare against a reference assistant on equivalent inputs and acceptance checks. Repeat difficult cases to account for model variability.

## 2. Make tool access reliable

| Capability | Starting point | Acceptance check |
| --- | --- | --- |
| Search and research | Hermes web search/extract, SearXNG where appropriate | Answer includes working source links and dates; claims match sources |
| Browser | Hermes browser tools, Playwright for repeatable tests | Navigate a test site, fill a form, inspect screenshot and verify result |
| Coding | Terminal, file tools, Git, OMH workflows | Reproduce a failing test, fix it and pass the test suite |
| Office files | Python document libraries and LibreOffice where available | Open generated DOCX, XLSX and PPTX, inspect content, calculate formulas and render slides |
| PDF and OCR | PDF extraction and OCR tools | Extract text from both digital and scanned sample PDFs with page references |
| Data analysis | Python, pandas and plotting libraries | Reproduce totals from a known CSV and verify chart labels |
| Images and media | Vision-capable route, image tooling, FFmpeg | Inspect supplied image and verify a generated or converted media file |
| External services | Scoped MCP or API integrations | Read test data, verify authorized writes and prevent duplicate actions |

- [ ] Inventory installed capabilities before adding dependencies.
- [ ] Set up a disposable workspace with synthetic test data.
- [ ] Use narrowly scoped credentials and explicit approval for consequential writes.
- [ ] Report missing tools with a concrete alternative or an actionable blocker.

## 3. Manage context and free-tier limits

- [ ] Map OMH categories to actual OmniRoute aliases and maintain a capability matrix for tool calling, images, context length and structured output.
- [ ] Keep a stable model for a task where possible. Fail over only to a compatible route.
- [ ] Reserve context for tool results and the final answer. Retrieve relevant file ranges and skill instructions on demand.
- [ ] Summarize long sessions while retaining requirements, decisions, verified results and remaining work in a task ledger.
- [ ] Set one overall time, token and retry budget across router, runtime and workers. Track actual model calls.
- [ ] Set a low concurrency limit initially and tune it using measured rate limits and task completion time.

## 4. Recover safely

- [ ] Test invalid tool names, bad arguments, truncated streams, repeated calls, 429 responses and timeouts using a controlled test server or mocks.
- [ ] Reuse native retry and OMH persistence mechanisms before adding hooks. Capture failures with redacted logs.
- [ ] Limit repeated attempts, preserve successful steps and try a different compatible route or method when useful.
- [ ] Resume after a process restart from the last verified checkpoint. Confirm the outcome of writes before retrying them.
- [ ] Stop on exhausted budgets or ambiguous external side effects and explain what remains.

## 5. Make skills discoverable

- [ ] Use the local directory index and discovery workflow described in [skill catalog](skill-catalog.md).
- [ ] Add a reviewed metadata index for capability tags, required tools, license, revision, permissions, validation status and aliases. Search names first, then retrieve only a few candidate descriptions.
- [ ] Cache approved skill metadata and revisions. Exclude unreviewed code from automatic execution.
- [ ] Resolve duplicates with OMH's native skills and keep the best validated workflow for each capability.
- [ ] Test routing with positive and negative examples. Measure selection accuracy, added context size and latency as the catalog grows.

## 6. Verify outcomes

- [ ] Define acceptance criteria before starting multi-step work.
- [ ] Prefer deterministic checks: test exit codes, file parsing, formula results, rendered page inspection, and service readback.
- [ ] Have a reviewer inspect high-impact or ambiguous outputs when the extra model calls justify the cost.
- [ ] Distinguish planned, executed, verified and blocked steps in the final report.
- [ ] Store evidence paths and timestamps with each result.

## 7. Operate and maintain

- [ ] Record task IDs, selected model, retries, tool errors, duration and verification result without logging secrets.
- [ ] Add a way to inspect, cancel and resume a task. Review OMH's existing controls before creating a new interface.
- [ ] Pin tested versions and keep rollback instructions for configuration changes.
- [ ] Review upstream updates and rerun regression tests before adopting them.
- [ ] Review stored memory and log retention. Keep private content local where possible and understand what is sent to remote providers.

## Suggested milestones

| Milestone | Deliverable | Exit check |
| --- | --- | --- |
| A | Reproducible installation and baseline | Same test inputs run with recorded routes and results |
| B | Reliable tool use and recovery | Simulated transient failures recover within budget; no duplicate writes |
| C | Productive skill discovery | Relevant skills selected without loading the entire catalog |
| D | Office and research workflows | Research-to-document and spreadsheet tasks pass content and render checks |
| E | Measured productivity | Compare completion, intervention and time against the reference assistant |

Start with the existing [20-task benchmark](../README.md#benchmark-20-everyday-tasks). Add test fixtures and scripts as each milestone is implemented. No benchmark results are claimed here.
