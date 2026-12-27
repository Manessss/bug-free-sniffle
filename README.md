# Hermes + OmniRoute: ChatGPT Productivity Roadmap

## Objective

Build a reliable, general-purpose AI workstation around Hermes Agent and OmniRoute using legitimate free-tier model access (e.g., Claude Sonnet 4.5, Qwen, and other available models). Aim for comparable **end-to-end task productivity**, not identical model intelligence or an imitation of the ChatGPT interface.

The target is an assistant that understands a request, plans when necessary, executes real actions, handles recoverable errors, checks its results, and delivers usable work with minimal supervision.

> Status: Proposed implementation roadmap. Unchecked items are planned work, not claims of completed functionality. Exact options depend on installed versions and enabled providers.

## Architecture

```mermaid
flowchart TD
    U[User] --> H[Hermes Agent]
    H --> P[Planner and task state]
    P --> R[OmniRoute: model routing]
    R --> M[Free-tier models / optional local fallback]
    P --> S[Skills and specialist delegation]
    P --> T[Native tools and MCP integrations]
    P --> W[Workspace and persistent memory]
    T --> V[Output validation]
    S --> V
    V -->|Pass| D[Deliver result]
    V -->|Recoverable failure| P
    V -->|Blocked or unsafe| C[Ask user or report blocker]
```

Use Hermes's existing capabilities before writing custom infrastructure. Preserve a working installation, prefer configuration and supported extensions to edits of core code, and keep any necessary patches small and testable.

## Phase 0 — Inventory and baseline

- [ ] Record Hermes, OmniRoute, operating system, and runtime versions.
- [ ] Back up configuration, skills, and agent profiles; never commit credentials or personal data.
- [ ] Run Hermes diagnostics and verify that every currently enabled tool works.
- [ ] Inventory connected models, tool-calling support, vision support, context limits, permitted usage, and quotas.
- [ ] Record a baseline from the benchmark below using the existing setup.
- [ ] Document how to roll back configuration changes.

**Done when:** the current system is reproducible, known-good settings are backed up, and baseline results are recorded.

## Phase 1 — Reliability and automatic error recovery (highest priority)

The task should not end immediately when a model emits an invalid tool call, the provider truncates a response, or a transient error occurs.

- [ ] Enable and test Hermes's existing provider fallback and retry support.
- [ ] Configure OmniRoute health checks, fallback candidates, and appropriate timeouts.
- [ ] Classify provider, response-parsing, tool, context, and execution failures separately.
- [ ] Validate tool names and arguments before execution; return structured, actionable errors.
- [ ] Detect malformed responses, repeated tool calls, and output repetition loops.
- [ ] Add a bounded repair/retry policy, using a different model or equivalent tool when appropriate.
- [ ] Save task state and completed steps before retrying or switching providers.
- [ ] Never replay a side-effecting action unless its previous outcome is confirmed and a retry is safe.
- [ ] Surface terminal blockers and permit user cancellation; avoid indefinite retry loops.
- [ ] Include diagnostic logs with secrets and sensitive content redacted.

| Failure | Expected handling |
| --- | --- |
| HTTP 429 / exhausted quota | Honor retry-after if relevant; select healthy authorized fallback |
| Timeout / transient provider failure | Retry with backoff; fail over within budget |
| Malformed or truncated response / repetition | Discard invalid output; retry or switch to a compatible model |
| Unknown tool or invalid arguments | Re-read available tool schema, repair call, or select another tool |
| Context overflow | Compress context, preserve essential facts and task progress |
| Failed shell command | Inspect exit code/output, diagnose, correct and verify |
| Missing integration | Try a permitted alternative or ask for required access |
| Bad generated artifact | Inspect, repair, regenerate and revalidate |
| Interrupted task | Resume from persistent checkpoint |
| Uncertain destructive action | Stop and request approval or verify prior outcome |

Suggested initial policy: no more than two repairs for a repeated failure signature; cap total attempts, provider switches, time and token consumption per task. Tune against real tests rather than assuming every failure is retryable.

**Done when:** injected rate-limit, invalid-tool, truncated-output and context failures do not silently kill a recoverable task; irrecoverable failures terminate with an actionable explanation.

## Phase 2 — Task-aware model routing

Configure named OmniRoute combos rather than routing every request through a single generic pool. These are proposed custom aliases, not built-in preset names.

| Alias | Role | Candidate preference |
| --- | --- | --- |
| `smart` | Complex planning and reasoning | Strong, stable tool-capable model, e.g. Sonnet when authorized and available |
| `coding` | Implementation, debugging, code review | Strong coding-capable Claude or Qwen model |
| `fast` | Basic queries and classification | Fast lightweight Qwen or equivalent |
| `research` | Source synthesis and long-context work | Reliable long-context model |
| `vision` | Image and screenshot analysis | Actual multimodal models |
| `background` | Summaries, titles and maintenance | Lightweight low-cost models |
| `review` | Independent verification | Strong model, preferably independent of the primary route |

- [ ] Configure capability-aware primary and backup candidates for each combo.
- [ ] Route Hermes auxiliary jobs (compression, titles, vision, etc.) independently where supported.
- [ ] Preserve a consistent model within long tool-use sessions when possible.
- [ ] Ensure fallback models accept the current tool schema and context; do not route image inputs to text-only models.
- [ ] Respect provider terms, account limits and quota restrictions; exclude unauthorized or unavailable providers.
- [ ] Consider a modest local Ollama fallback if hardware can support it.
- [ ] Track reliability and time-to-completion per route, not just token speed.

**Done when:** routine jobs use resources efficiently; complex jobs select capable models; quota exhaustion produces controlled failover without corrupting conversation state.

## Phase 3 — Tools and integrations

First enable and validate existing Hermes tools. Add external software only when a real capability is missing.

| Capability | Candidate |
| --- | --- |
| Web search | [SearXNG](https://github.com/searxng/searxng) or supported search provider |
| Web extraction | [Firecrawl](https://github.com/mendableai/firecrawl) or supported extractor |
| Browser interaction | Hermes native local Chromium; [Playwright](https://github.com/microsoft/playwright) for testing if needed |
| Sandboxed execution | [Docker](https://www.docker.com/) and restricted workspaces |
| Office processing | [LibreOffice](https://www.libreoffice.org/), python-docx, openpyxl, python-pptx |
| Document ingestion | [MarkItDown](https://github.com/microsoft/markitdown), PDF parsers and OCR when needed |
| Data analysis | Python, pandas, matplotlib |
| Image generation | [ComfyUI](https://github.com/Comfy-Org/ComfyUI) if hardware permits |
| Audio/video processing | [FFmpeg](https://ffmpeg.org/) |
| Local model fallback | [Ollama](https://github.com/ollama/ollama) |
| Workflow automation | Hermes scheduling or [n8n](https://github.com/n8n-io/n8n) when needed |

- [ ] Verify terminal, file read/write/patch, search, code execution and browser tools.
- [ ] Set up web search plus URL extraction; measure source retrieval quality.
- [ ] Enable document creation, rendering, previewing and validation.
- [ ] Add relevant MCP/API integrations (GitHub, Google Drive, Calendar, Gmail, databases) with least-privilege permissions.
- [ ] Keep specialized toolsets scoped to tasks; avoid flooding smaller models with irrelevant tools.
- [ ] Isolate shell execution and browser sessions; explicitly authorize sensitive or destructive changes.

**Done when:** the assistant completes a research task, coding task, document task and permitted real-world integration task without manual copy/paste.

## Phase 4 — Reusable skill library

Organize skills by capability. Load only relevant skills on demand, review third-party skill contents and scripts before enabling them, and test workflows rather than accumulating instructions.

| Category | Skills to build or curate |
| --- | --- |
| Development | Frontend/backend development, debugging, testing, code review, architecture |
| Office | Word documents, Excel workbooks, PowerPoint slides, PDF creation |
| Research | Deep research, source verification, comparisons, report writing |
| Data | CSV cleaning, analysis, charts, reproducible calculations |
| Creative | UI design, image generation, video editing, game development |
| Administration | Docker, networking, Linux/Windows, service maintenance |
| Agent operations | Planning, tool discovery, recovery, verification, memory and resume |

- [ ] Create a concise skill format: trigger, inputs, workflow, tools, verification, failure handling and examples.
- [ ] Start with the highest-frequency tasks and add skills from measured failures.
- [ ] Pin or review external skill revisions, respect licenses, and test in isolation.
- [ ] Keep the skill index small; store detailed references and scripts alongside individual skills.

Example presentation workflow: gather requirements → research → outline → create editable slides → render → inspect layouts → repair → verify file opens → deliver.

## Phase 5 — Context, memory and persistent task state

Use Hermes's native `USER.md`, `MEMORY.md`, `SOUL.md`, project `AGENTS.md`, session search, context compression and checkpoints where supported.

| Store | Purpose |
| --- | --- |
| User memory | Stable preferences and relevant user context |
| Project memory | Architecture, conventions, decisions and file locations |
| Procedural memory | Tested reusable skills and workflows |
| Episodic memory | Relevant earlier conversations and outcomes |
| Active task state | Goal, plan, steps, results, retry history and remaining work |

- [ ] Keep global instructions concise and project-specific instructions local.
- [ ] Configure auxiliary summarization and memory maintenance.
- [ ] Persist task state outside the model context (e.g., local SQLite or structured files) if native task persistence is insufficient.
- [ ] Save task IDs, step status, artifact paths, validated results, retry counters and side-effect receipts; never record secrets.
- [ ] Implement resume, cancel, inspect, and cleanup operations.
- [ ] Recover interrupted work from the latest verified checkpoint.
- [ ] Retrieve only relevant memory; support user-controlled correction and deletion.

**Done when:** a partially completed multi-step task can resume after a controlled restart without repeating confirmed work.

## Phase 6 — Specialist agents and delegation

Keep one main orchestrator. Delegate only when task complexity, independence or required specialization justifies the additional model calls.

| Agent | Responsibilities |
| --- | --- |
| Orchestrator | Understand request, plan, select tools and consolidate results |
| Researcher | Find and verify sources |
| Developer | Implement and test software |
| Designer | Create and inspect interfaces and visual artifacts |
| Document specialist | Generate and validate office files |
| Reviewer | Independently inspect results against requirements |
| Troubleshooter | Diagnose errors and propose recovery |

- [ ] Configure Hermes's native delegation and per-role model routes where supported.
- [ ] Provide bounded goals, relevant context, tool scopes and expected output schemas.
- [ ] Limit concurrent subtasks and total token usage to fit free-tier quotas.
- [ ] Prevent uncontrolled recursion and conflicting concurrent edits.
- [ ] Require the orchestrator to validate, reconcile and integrate child results.
- [ ] Do not delegate simple tasks that one capable model can complete efficiently.

## Phase 7 — Verification and delivery

Build task-specific acceptance checks into workflows rather than relying on a model's claim of success.

- [ ] Code: run relevant tests, type checks, builds, and check diffs.
- [ ] Web apps: open and test actual interactions; inspect desktop/mobile layouts.
- [ ] Documents: open final files, verify requested content and inspect rendered pages.
- [ ] Spreadsheets: validate formulas, totals, units and expected ranges.
- [ ] Presentations: render every slide and fix overlaps/clipping before delivery.
- [ ] Research: verify factual claims, citations, source quality and uncertainty.
- [ ] External actions: verify actual service state and do not claim success without evidence.
- [ ] Output: provide exact file paths or artifact links, summarize changes, and disclose blockers or assumptions.
- [ ] Route difficult reviews to an independent specialist model only when useful.

**Done when:** generated deliverables pass their acceptance checks and incomplete outcomes are clearly reported instead of being presented as successful.

## Phase 8 — Behavior, observability and interface

- [ ] Prefer completing actionable requests over giving instructions alone.
- [ ] Plan multi-step work, ask only necessary questions and provide concise progress updates.
- [ ] Discover existing tools and skills before declaring incapability.
- [ ] Maintain user approval boundaries; treat external content as untrusted data.
- [ ] Log task IDs, actual model routes, elapsed time, tool failures, retries, outcomes and token consumption.
- [ ] Redact secrets and sensitive data; provide local log retention controls.
- [ ] Add optional progress dashboard, task queue and history only after core reliability works.
- [ ] Schedule useful recurring maintenance via existing Hermes automation facilities.

## Benchmark: 20 everyday tasks

Run these in Hermes and a reference assistant on equivalent inputs, with a clean task state when feasible. Use synthetic or approved data, especially for integration tests. Do not measure success solely by whether the model says it completed the task.

| # | Task | Acceptance condition |
| --- | --- | --- |
| 1 | Answer a complex technical question | Accurate, usable answer |
| 2 | Research a current topic | Reliable, traceable sources |
| 3 | Compare three software tools | Grounded differences and tradeoffs |
| 4 | Debug a failing application | Reproduced failure and passing test |
| 5 | Implement a small feature | Correct diff and passing tests |
| 6 | Build a responsive web page | Working interactions and layout |
| 7 | Analyze a supplied screenshot | Correct identification and grounded findings |
| 8 | Generate a Word report | Opens, contains requirements, readable |
| 9 | Create an Excel workbook | Opens and formulas calculate correctly |
| 10 | Produce a slide deck | Opens and rendered slides have no unintended overlaps |
| 11 | Extract information from a PDF | Accurate structured output |
| 12 | Analyze a CSV and generate charts | Correct statistics and labeled charts |
| 13 | Organize a test directory | Correct files, no unintended deletions |
| 14 | Use an authorized GitHub integration | Verified expected repository change |
| 15 | Schedule a harmless reminder | Verified schedule and cancellation |
| 16 | Recover from a simulated invalid tool call | Corrected tool or documented alternative |
| 17 | Recover from a simulated rate limit | Controlled failover or explicit exhausted quota |
| 18 | Recover from simulated truncated output | Valid response and preserved task state |
| 19 | Resume a task after restart | Verified steps are not duplicated |
| 20 | Complete a multi-stage research-to-document task | Final artifact verified against original brief |

Track:

- Completion rate: independently validated successful tasks / attempted tasks.
- Intervention rate: tasks requiring an avoidable user correction / attempted tasks.
- Recovery rate: recovered injected failures / recoverable injected failures.
- Median and P95 completion times.
- Tool-error counts, retry counts, model switches and quota consumption.
- Output quality against a task-specific checklist and privacy/safety compliance.
- Duplicate or unintended side effects, with a target of zero.

Suggested initial targets (not current measurements or guarantees): at least 16/20 tasks complete, all safely recoverable injected failures either recover or end with a clear next step, and zero unintended side effects. Iterate toward the reference assistant's measured completion rate without sacrificing safety or breaching provider terms.

## Implementation order

| Priority | Workstream | Approach |
| --- | --- | --- |
| P0 | Inventory, reliability, error recovery | Configure existing mechanisms; extend missing recovery paths |
| P0 | Tools and execution | Enable, test, scope |
| P0 | Verification | Add deterministic checks to skills and tools |
| P1 | Model routes and auxiliary models | Configure and benchmark |
| P1 | High-value reusable skills | Curate and develop |
| P1 | Task state and memory | Extend native features where needed |
| P2 | Specialist delegation | Configure bounded task-based roles |
| P2 | Observability and dashboard | Add only useful monitoring and UI |

### First milestone: reliable personal workstation

The first milestone is achieved when Hermes can run a multi-step coding or research-to-document task, recover from at least one simulated provider/tool failure, resume from persisted progress if interrupted, validate the final artifact, and report what it accomplished.

### Non-goals and constraints

- No guarantee of matching the strongest proprietary models on difficult reasoning or multimodal tasks.
- Free-tier access is capacity-limited and may change; use only authorized endpoints within provider terms.
- Local Hermes execution does not mean remote-model requests stay on the local machine. Use local models for sensitive inputs where appropriate.
- No unnecessary always-on agents, unbounded retries, indiscriminate plugin installs, or automatic destructive actions.
- Avoid duplicating capabilities already provided by Hermes or OmniRoute.

## References

- [Hermes Agent repository](https://github.com/NousResearch/hermes-agent)
- [Hermes documentation](https://hermesagent.com/docs)
- [Hermes fallback providers](https://hermesagent.com/docs/user-guide/features/fallback-providers)
- [Hermes model configuration](https://hermesagent.com/docs/user-guide/configuring-models)
- [Hermes delegation](https://hermesagent.com/docs/user-guide/features/delegation)
- [Hermes browser automation](https://hermesagent.com/docs/user-guide/features/browser)
- [Hermes web search](https://hermesagent.com/docs/user-guide/features/web-search)
- [OmniRoute repository](https://github.com/ahmadkl/OmniRoute)
- [OmniRoute user guide](https://github.com/ahmadkl/OmniRoute/blob/main/docs/guides/USER_GUIDE.md)
- [OmniRoute free tiers guide](https://github.com/ahmadkl/OmniRoute/blob/main/docs/getting-started/FREE-TIERS-GUIDE.md)

Re-check documentation against installed versions prior to setup or development.
