# DESIGN-RATIONALE.md: why the agents decide the way they do

This pack's agents were revised in v3 by asking how careful human professionals decide, then writing those decision habits into each agent as short, numbered rules. This file says where each habit came from, how strong the evidence is, and what is the author's own judgment. The full research notes (with URLs, the page-by-page status of what was actually read, and the open questions) are in `research-notes\`.

## Method
1. Five research passes (2026-11-27), each reading professional guidance and recording per role: IF/THEN decision rules, typical human mistakes, failure modes specific to an LLM agent that cannot see or hear, and what must stay a human gate.
2. The ten agents were read and criticized against those notes. New rules were added as a section named "How a careful ... decides/works/reviews" in each agent, plus a common final-message format.
3. The revised agents were tested with planted-flaw and clean-control fixtures (see `TEST-RESULTS.md` and `tests\`).

## Where the rules came from
| Agent | Human practice used | Research note |
|---|---|---|
| trend-researcher | newsroom story vetting; one-source rule; hype tests for AI claims and benchmarks; ranking on evidence readiness, not drama | R1, R5 |
| research-analyst | primary-source tracing; counter-evidence search; fields to record per claim type; volatile-fact marking; verb ceiling | R1, R5 |
| evidence-checker | IFCN and Full Fact practice; SIFT lateral reading; scope-and-qualifier comparison; recompute numbers; separate checker from writer | R1, R5 |
| explainer-scriptwriter | writing for the ear; answer first; one idea per sentence; hedging once in the same line; safe phrasing patterns; no minds for models | R2, R5 |
| script-editor | script-notes practice: cold read, structure before lines, notes with locations, promise-and-payoff check; editing is not fact-checking | R2 |
| storyboard-planner | shot list and storyboard practice; coverage of every claim; safe zones; fair use, Creative Commons and AI-imagery rules | R2, R4 |
| footage-analyst | documentary assistant-editor logging; checksum discipline; speech-to-text error patterns on names and numbers; honest "unheard" labels | R3 |
| video-editor | non-destructive editing; cut to the approved transcript; caption style; sidecar versus burned-in; lock the cut first | R3 |
| quality-checker | broadcast and streaming QC practice; severity grading; measuring and printing thresholds; "cannot inspect means cannot pass" | R3 |
| export-packager | delivery packaging; platform disclosure and metadata rules as read; FTC disclosure; rights log; one exact file | R3, R4 |
| all reviewers | reviewer-design guidance: independent context, rubric, "Unknown is not a pass", evidence for every finding, planted-defect tests with clean controls | R4 |

## How strong the evidence is (honest summary)
- Strongest available, but still fetch-tool extracts of the official or professional page (a full-text read is not verified from this package): YouTube's AI-disclosure, fair-use, Shorts, chapters and spam-policy pages; the US Copyright Office fair-use and AI report pages; Creative Commons attribution guidance; FTC endorsement guidance; Netflix English timed-text limits; W3C captions and flash guidance; Anthropic's published agent and evaluation guidance; IFCN, Full Fact, SIFT and several newsroom and craft pages.
- Every fetched page above was an extract: the fetch tool returns a summary, not raw page text, so no page is "read in full" in the strict sense, and how much of any page was read cannot be established from this package. (Corrected 2026-11-28; `research-notes\R1` and `R2` carried a "READ IN FULL" status that was relabelled.) Claims that matter must still be spot-checked by a person.
- Search snippet only (not used as fact): TikTok's official help pages (blocked), Instagram's help pages (empty shells), the EBU R 128 text, current Netflix loudness pages, BBC subtitle rules, Reuters and AP editorial guidelines.
- Author's judgment, not sourced (labelled in the notes as synthesis): the severity scheme (blocker, major, minor), the spot-check sampling rates, "never work on originals", jump-cut and ducking practice, the first-person narrator risk, and the rule that a reviewer should not see the producer's reasoning.
- Facts that change: every platform number, label name, loudness figure and safe-zone value is marked `[verify]` or "verify at time of use". The agents never state them as fact.

## What this does not prove
Better wording does not make an agent more accurate by itself. The test results show where the revised agents behaved well and where they did not. The first real run on your project, with your schema and a short disposable pilot, is still the real test, and the human gates (read-aloud, watching the whole render, platform labels, rights, publishing-day checks) cannot be automated.
