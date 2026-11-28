# PILOT-READINESS.md (2026-11-28)

A frank assessment of what this pack is ready for. Read it before `INSTALL.md`.

## Bottom line
- **Ready to try:** a text-only pilot (topic, research, script, script approval) in a throwaway project, after installing step by step with `INSTALL.md`.
- **Not ready:** anything with real footage, transcription, editing, rendering, captions on a render, or export. Those stages have never been run on real media.
- **Not installed anywhere.** Nothing in this folder has been copied into a project, `.claude` folder, `CLAUDE.md` or settings file.
- **What a pass means:** a gate is a written check by an AI agent, tied to exact file hashes by the Producer. It lowers risk. It does not make a script true, engaging or safe, and it does not replace your own checks.

## What is ready for a text-only pilot
- Ten agent files and a Producer playbook with explicit gates, stop conditions and human gates (topic, script, storyboard, transcript, render, export, upload). Nothing uploads.
- One rule for evidence review of every new or changed viewer-facing claim, a route for claims improvised during editing, mandatory hash lines for every gate input, and resume checks that require a passing report naming the current files (`producer\CLAUDE-producer-section.md`).
- Read-only checks in `tools\` (script package, footage manifest, QC report list, caption file, checksums). They check form, not truth.
- Planted-flaw fixtures and an answer key in `tests\`, for the text agents.

## What is untested or unverified
- **Simulated one-run tests do not establish reliability.** They ran each agent once per scenario through a general-purpose subagent, on fictional fixtures that I (the pack's author) wrote. They do not show how often an agent misses a flaw or raises a false alarm, and they say nothing about audience performance (`TEST-RESULTS.md`).
- `trend-researcher` has never been run. The live web use of `research-analyst` and `evidence-checker` has never been tested.
- The 2026-11-28 procedures (hash lines, resume checks, improvised-claim route, caption exact-text comparison, no-overwrite copies) have never been exercised by a run. No script enforces them. The caption recipe was tried on one fictional fixture and five edge cases only.
- `tests\New-TestRuns.ps1` and `tools\Test-Checksums.ps1` were changed on 2026-11-28 and were parsed but not executed.
- Claude Code syntax (deny-rule path forms, skill frontmatter, agent fields, whether subagents obey the same permission rules) is unverified. It came from documentation search snippets.
- The four DRAFT agents (`trend-researcher`, `evidence-checker`, `explainer-scriptwriter`, `storyboard-planner`) keep their DRAFT markers and have **not been compared with the active project's versions**. Do the side-by-side review (`INSTALL.md` step 3) before replacing or merging anything.
- **Stages involving real footage, transcription, editing and rendering remain unvalidated.** The media fixtures are random bytes.

## Limits to keep in mind
- **Your real project has not been inspected** by whoever prepared this package. Agent compatibility, settings syntax, subagent permission behaviour and every media stage are unverified. `TRANSFER-PROMPT.md` makes your own Claude Code inspect the project first.
- **Parsed is not executed.** The PowerShell files were checked for syntax only. Only three snippets were ever executed: the caption comparison recipe and the no-overwrite copy, in a scratch folder, and read-only file hashing.
- **Simulated fixtures are not real media or audiences.** The planted-flaw runs used fictional text fixtures and random-byte placeholders. No real footage, transcription, editing, render or audience test has been done.
- **A matching hash proves which file a gate reviewed.** It does not prove the review was right. No hash check, report or gate guarantees factual accuracy or engagement.

## Controls: enforced, workflow rule, or untested
See the table in `settings\NOTES.md`. In short: the example deny rules are the only enforced control, only for Claude's file tools, only if their unverified syntax is right, and only the main session was ever meant to be tested. Everything an agent is "told" not to do is a workflow rule. Hashes detect change; they prevent nothing.

## Recommended first-pilot lineup (niche: current AI news, AI tools and comparisons, AI psychology, technology explained)
Each role is an observable responsibility with a limit. None is a person, none has credentials, and none can guarantee accuracy or engagement.

| Role | The distinct check it adds | First pilot? |
|---|---|---|
| Producer (the main session, not an agent) | Runs the stages, computes hashes, reads reports, owns `status.md` and `approvals.md`, stops at every human gate | Yes |
| `trend-researcher` | Finds current candidates; separates when something happened from when it was reported; traces each to its origin; flags vendor-only stories, hype claims, sensitive angles and duplicates; ranks with working notes | **Yes** (see below) |
| `research-analyst` | Builds the brief and an evidence ledger: one claim per row, the source and an extract quote, volatile and sensitive marks, a spot-check list | Yes |
| `evidence-checker` | A separate run re-reads the cited sources against each claim and each viewer-facing item; verdict `pass`, `needs revision` or `blocked` | Yes, fresh each time |
| `explainer-scriptwriter` | Writes only from the ledger's allowed claims; five distinct hooks; a promise-and-payoff map | Yes |
| `script-editor` | Editorial review without seeing evidence reports: clarity, speakability, hook payoff | Yes, fresh each time |
| `storyboard-planner` | Visual plan, coverage of every claim, asset-rights plan | Optional. A talking-head pilot can use the script's `onscreen` fields instead. If used, every item it adds goes to `evidence-checker` | 
| `footage-analyst` | Hash check against your manifest, transcript, take log | Defer until media tools are validated |
| `video-editor` | Edit decision list, captions, review render | Defer |
| `quality-checker` | Checks the delivered render and captions; returns `blocked` when it cannot inspect | Defer |
| `export-packager` | Package, metadata claim trace, credits, disclosure notes | Defer. For the pilot, write title and description yourself and have `evidence-checker` check them |

**How current topics are selected.** The niche is current news and tools, so topic discovery stays in the first pilot: `trend-researcher` is the only role that searches for current candidates and records the event date against the report date. It has never been run, so its first run is itself part of the test, and its shortlist is not a verified trend (at most "source read on <date>"). You still pick the topic. If you would rather not run it, supply three to six candidates yourself, each with a primary-source URL or a saved text in `sources\` and its date; you then lose its origin tracing, hype tests, duplicate check and rejected list.

**Niche-specific cautions.** AI tool and comparison topics produce volatile facts (prices, limits, defaults): they are marked `volatile` and you re-verify them on the publishing day. AI psychology topics are capped by the study's design (a preprint or a survey supports "found" or "linked to", not "proves") and carry a `sensitive` flag. AI news needs the original source, not a retelling.

**Overlap you can live with.** `research-analyst` and `evidence-checker` use the same tools but are separate runs, so one does not grade its own work. `footage-analyst` and `video-editor` both hash and probe; the second check exists because the first is a separate run. If the pilot shows a role adds no check you use, drop it.

## Mechanical checks versus AI judgment
- **Mechanical:** hash comparison, JSON parsing, id and order checks, script text equal to script JSON, word count, caption cue limits, file listing, the exact-text caption comparison.
- **AI judgment (the evidence for trusting each is a human check):** every `evidence-checker` verdict (your spot-check list and saved source texts), every `script-editor` verdict (your read-aloud), storyboard coverage, transcript flags (your listening), cuts and captions (your full watch of the render), `quality-checker` alignment and severity, `export-packager` claim trace, and the Producer's routing and its "closed by reading" step.

## Before media editing
1. Run `INSTALL.md` step 1 and have a validated tool set: `ffmpeg` and `ffprobe`, a hash command, and a transcription tool with an explicit output-directory option.
2. Make the footage manifest yourself at copy time, on a disposable clip. Run `tools\Test-FootageManifest.ps1`.
3. Test the deny rules (`INSTALL.md` step 11), including one made from a subagent, and accept in writing that a shell can still write anywhere.
4. Decide caption, loudness and platform settings; record them in `reels\PROJECT-SETTINGS.md` or "not decided".
5. Run stages 7 to 9 once on the disposable clip. Watch the whole render yourself. Record what failed.

## Before installation
1. Verify the copy with `tools\Test-Checksums.ps1 -Root <folder>` (if scripts are allowed; otherwise compare hashes by hand with `Get-FileHash`). Do not copy the preparation computer's `.git` folder (its history and remote configuration) with the pack.
2. Check Claude Code syntax against the documentation for your installed version.
3. Compare the four DRAFT agents with your versions, side by side, and decide per agent.
4. Confirm the real location of your originals (`INSTALL.md` step 6). `D:\Footage Originals\` is the originals location you specified. You will populate it manually on your personal laptop. It was not created or accessed on the preparation computer, and this pack never creates, reads or lists it. The agent files and example deny rules name it. If the real location differs, tell Claude (INSTALL step 6).
5. Prefer a throwaway copy of the project, or a change you can fully reverse, for the first install. After Claude has inspected your real project and shown a file-by-file plan with exact diffs, approve each change yourself; back up before any change.
