# Content pipeline pack: README

Ten Claude Code subagents plus a Producer playbook for a channel that explains AI and technology in plain language (AI news, AI psychology, AI reality checks). This bundle is plain files. Nothing in it installs itself; `INSTALL.md` is the runbook.

## What it does

It takes one video from topic to an upload-ready package, with independent fact and editorial reviews in the middle. The main Claude Code session is the **Producer** (it is not an eleventh agent). It runs the stages in order, records results in `status.md`, and stops for the user at every human gate. **Nothing ever auto-uploads.**

## Stage order, and who does what

| # | Stage | Agent | Automatic or human gate |
|---|---|---|---|
| 1 | Topic shortlist | `trend-researcher` | Automatic. **Human: user picks the topic.** Producer saves `topic.md`. |
| 2 | Research brief and evidence ledger | `research-analyst` | Automatic |
| 3 | Research audit | `evidence-checker` (fresh) | Automatic gate: pass or needs revision |
| 4 | Script and five hooks | `explainer-scriptwriter` | Automatic |
| 5 | Script audit and editorial review | `evidence-checker` + `script-editor` (each fresh) | Automatic gates; both must pass. **Human: user approves the script.** |
| 6 | Storyboard, shot list, asset plan | `storyboard-planner`, then `evidence-checker` on every viewer-facing item the storyboard adds (always; see "Two rules" below) | **Human: user approves the storyboard, films, makes working copies and the manifest.** |
| 7 | Footage analysis and transcript | `footage-analyst` | **Human: user approves the transcript.** |
| 8 | Edit decision list, captions, review render | `video-editor` | Automatic, but it stops when a line, caption or graphic adds or changes a claim |
| 9 | Quality check | `quality-checker` (fresh) | Automatic gate. **Human: user watches the whole render and approves.** |
| 10 | Export package | `export-packager`, then `evidence-checker` on metadata (title, thumbnail and description claims included) | **Human: user reviews the package and uploads manually.** |

Human gates: topic choice, script approval, storyboard approval, filming, working copies and the footage manifest, transcript approval, watching the render, export approval, upload.

Numbering: this table has ten steps. `/produce` and the Producer playbook group the same flow into eight stages: stage 1 = step 1; stage 2 = steps 2 and 3; stage 3 = steps 4 and 5; stage 4 = step 6; stage 5 = step 7; stage 6 = step 8; stage 7 = step 9; stage 8 = step 10. `INSTALL.md` and `CHECKLIST.md` use this table's step numbers.

## Two rules that bind every gate

**Evidence review.** Every new or changed viewer-facing factual claim goes through a fresh `evidence-checker` before anything built on it is filmed, rendered or exported: spoken lines, storyboard text, numbers, labels, charts and graphics, title and thumbnail claims, descriptions, and any caption or burned-in text that adds or changes a claim. A claim ID does not exempt an item. Captions that are word for word the approved script may be accepted by an exact-text comparison; any difference goes to review. A claim improvised during editing stops the edit, is recorded and checked, and must pass before export. Details: `producer\CLAUDE-producer-section.md`, "Viewer-facing claims" and "Claims added during editing".

**Hashes and resume.** Every gate input carries a `path | version | sha256` line supplied by the Producer. A missing hash, or a missing, failed or stale report, stops the workflow at that gate, and `status.md` alone never lets a video resume. This is a written procedure. No script enforces it and no test run has exercised it.

## What this folder is

`agent-pack-final-checked` is a repaired copy of `agent-pack-final-v3`, made on 2026-11-28 (`CHANGE-REPORT-checked.md`). It has not been installed anywhere. The preparation computer's hidden `.git` folder (its history and remote configuration) is not part of it. If you place this package in your own Git repository, that repository's `.git` is yours and is not covered by `CHECKSUMS.txt`. Integrity: `CHECKSUMS.txt` is the authoritative list of every file except itself (a file cannot contain its own hash). `MANIFEST.md` repeats those hashes with a purpose for each file, is itself listed in `CHECKSUMS.txt`, and does not list its own hash. `tools\Test-Checksums.ps1` reports hidden entries such as `.git` as hidden and unchecked instead of ignoring them.

## How to run a video

- With the skill: `/produce <video-id>` (after install). It walks the stages, pauses at each human gate with a specific ask, and writes `status.md`.
- Manually: invoke the agents in the order above, giving each its inputs (see `producer\CLAUDE-producer-section.md`). Invoke every reviewer with a new Agent call, never by resuming the run that produced the work.

## What is in this bundle

`agents\` (ten files), `producer\` (the text for the project's `CLAUDE.md`, and the `/produce` skill), `templates\`, `settings\` (example permission rules and notes), `tools\` (five read-only PowerShell checks: script package, footage manifest, QC report list, caption file, checksums), `research-notes\` (the five research passes behind the v3 agent rules, with sources and their strength), `tests\` (fictional planted-flaw projects, answer keys and a script that builds them), `DESIGN-RATIONALE.md`, `TEST-RESULTS.md`, `FOLDER-LAYOUT.md`, `INSTALL.md`, `CHECKLIST.md`, `PILOT-READINESS.md` (read this first), `TRANSFER-PROMPT.md` (the setup prompt for your own Claude Code), `CHANGE-REPORT.md` (v2 to v3), `CHANGE-REPORT-v2.md`, `CHANGE-REPORT-checked.md` (v3 to this copy), `MANIFEST.md`, `CHECKSUMS.txt`. Both older change reports carry a dated erratum at the end. No separate agents-only package is included here; the ten agent files are in `agents\`.

## What is unproven

Read this before trusting the pack.

- **Tool and folder enforcement.** An agent's `tools` list controls which tools it can call, not which folders. Folder rules are workflow rules. Deny rules were never tested; test them (INSTALL.md step 11). That test runs in the main session, so whether a subagent is bound by the same rules is unverified. `settings\NOTES.md` lists which controls are enforced, which are workflow rules and which are untested.
- **Real compatibility.** Four of the agents (`trend-researcher`, `evidence-checker`, `explainer-scriptwriter`, `storyboard-planner`) already exist in the user's project. The drafts were never compared with them. They keep their DRAFT markers, and this package has not been compared with the active project's versions: do that side-by-side review (INSTALL.md step 3) before replacing or merging anything. The active personal project has not been inspected by whoever prepared this package, so agent compatibility, settings syntax, subagent permission behaviour and every media stage remain unverified.
- **Stages 7 to 10 were only walked through on paper.** No footage, hashes, FFmpeg or exports were touched.
- **Dry runs covered stages 1 to 6 only**, on three topics, mostly on earlier versions of the agent files. The final edits were exercised only once.
- **Source strength.** `WebFetch` returns an extract, so most claims end at `weakly supported`. Verdicts depend on how claims are scoped in the spoken line. Spot-checks are the user's job.
- **No script hash was ever supplied** in the dry runs, so no pass was ever tied to file contents. Hashes are now mandatory for every gate and resume check (playbook, "Gate hashes and resume"), but that procedure has never been exercised by a run and no script enforces it. A matching hash shows which file a gate reviewed; it does not show that the review was correct, and no gate guarantees factual accuracy or audience engagement. The same holds for the improvised-claim route and the caption exact-text comparison added on 2026-11-28.
- **The `script.json` schema, word limits and folder names are assumptions** until INSTALL.md step 6 replaces them with the user's real ones.
- **Syntax in `settings\` and the skill** came from documentation search snippets only; the documentation pages themselves could not be opened when the bundle was built. Verify it against the docs for the installed Claude Code version (INSTALL.md steps 8 and 9).

- **The v3 tests ran in a simulated harness**: a general-purpose subagent was given each agent file as its instructions. That is close to, but not the same as, Claude Code loading the file as a named subagent. No real video, audio or transcription tool was available, so the footage, edit, QC and export agents were tested on gate checks, hash checks and text-level findings only. See `TEST-RESULTS.md` for what each test did and did not show, including that the v2 reviewers already caught almost every planted flaw.
- **Platform rules change.** Every length limit, label name, loudness figure and safe-zone number in the agents is marked to verify; none is a fact to rely on.

**The first real run is the real test.** Use a short pilot video with disposable footage.
