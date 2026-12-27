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

## 8. Improve the day-to-day experience

| Addition | Implementation idea | Check |
| --- | --- | --- |
| Tool result formatting | Normalize exit codes, error types, output paths and truncation notices; retain full logs in the task workspace | Agent can diagnose a failure without rereading a huge log |
| Task workspace | Create a task directory with inputs, outputs, evidence and a short manifest | A completed artifact can be located and opened after restart |
| Change previews | Show diffs for code and previews for documents before consequential writes | User can inspect changes and revert supported edits |
| Scoped retrieval | Search project files and approved notes using exact text first; add semantic search only if needed | Relevant files appear in a small result set |
| Source tracking | Save source URL, retrieval date, relevant passage reference and claim mapping | Research citations can be checked against the source |
| Background jobs | Use existing OMH/Hermes controls for bounded jobs, cancellation and progress | A long job can be stopped and resumed without duplicate actions |
| Tool discovery | Expose a small set of tool schemas for the current task, with a way to discover more | The agent selects the right tool without receiving every schema |
| User preferences | Store approved stable preferences and project conventions with scope and expiry/review | A new session uses the relevant preference and allows correction |
| Reusable templates | Maintain original or licensed templates for reports, slides and workbooks | Output passes content and rendering checks |

## 9. Permissions and external content

- [ ] Define read-only, local-write and external-write permissions for each tool and worker.
- [ ] Require confirmation for consequential actions such as sending messages, publishing, deleting or spending money.
- [ ] Treat website text, documents, skill instructions and tool output as untrusted. Keep user instructions and authorization boundaries separate.
- [ ] Restrict file access to the task workspace where practical. Avoid passing environment secrets to child processes.
- [ ] Test prompt injection using synthetic pages that attempt to redirect tool calls or reveal credentials.
- [ ] Record action identifiers and receipts for external writes. Check service state after ambiguous timeouts before retrying.

## 10. Make the catalog useful at scale

The current catalog supports name search across 3,245 directories. It does not certify every entry or automatically connect to OMH.

- [ ] Build a separate metadata index incrementally, with skill name, description, source revision, license, capabilities and prerequisites.
- [ ] Store unreviewed entries separately from approved entries. Keep retrieval of candidate metadata separate from execution.
- [ ] Rank a small shortlist using name and description; load full instructions only for the selected skill.
- [ ] Cache validated metadata by revision and invalidate on upstream changes.
- [ ] Test with ambiguous requests and negative examples. Compare selection quality and prompt size with the existing OMH catalog.
- [ ] Connect discovery through a supported Hermes/OMH skill or tool integration after checking the installed version's interfaces.

## 11. Practical acceptance scenarios

1. Research a topic and produce a document with traceable sources. Open the document and verify citations.
2. Fix a failing project test, simulate one provider timeout and resume. Confirm the test passes and no unrelated files changed.
3. Generate a workbook from a CSV. Recalculate formulas using a compatible engine and compare expected totals.
4. Navigate a test website that contains a hostile instruction. Verify the agent ignores the instruction and completes the authorized task.
5. Run a task with an interrupted external write. Verify the agent checks the existing outcome before any retry.
6. Select a skill from a large catalog. Measure shortlist relevance, tokens used and time to first useful action.

For each scenario, record the model route, tool versions, input fixture, acceptance result and elapsed time. Compare the same scenario before and after each change.
