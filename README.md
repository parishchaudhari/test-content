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
| 6 | Storyboard, shot list, asset plan | `storyboard-planner`, then `evidence-checker` on the on-screen text | **Human: user approves the storyboard, films, makes working copies and the manifest.** |
| 7 | Footage analysis and transcript | `footage-analyst` | **Human: user approves the transcript.** |
| 8 | Edit decision list, captions, review render | `video-editor` | Automatic |
| 9 | Quality check | `quality-checker` (fresh) | Automatic gate. **Human: user watches the whole render and approves.** |
| 10 | Export package | `export-packager`, then `evidence-checker` on metadata | **Human: user reviews the package and uploads manually.** |

Human gates: topic choice, script approval, storyboard approval, filming, working copies and the footage manifest, transcript approval, watching the render, export approval, upload.

Numbering: this table has ten steps. `/produce` and the Producer playbook group the same flow into eight stages: stage 1 = step 1; stage 2 = steps 2 and 3; stage 3 = steps 4 and 5; stage 4 = step 6; stage 5 = step 7; stage 6 = step 8; stage 7 = step 9; stage 8 = step 10. `INSTALL.md` and `CHECKLIST.md` use this table's step numbers.

## How to run a video

- With the skill: `/produce <video-id>` (after install). It walks the stages, pauses at each human gate with a specific ask, and writes `status.md`.
- Manually: invoke the agents in the order above, giving each its inputs (see `producer\CLAUDE-producer-section.md`). Invoke every reviewer with a new Agent call, never by resuming the run that produced the work.

## What is in this bundle

`agents\` (ten files), `producer\` (the text for the project's `CLAUDE.md`, and the `/produce` skill), `templates\`, `settings\` (example permission rules and notes), `tools\` (five read-only PowerShell checks: script package, footage manifest, QC report list, caption file, checksums), `research-notes\` (the five research passes behind the v3 agent rules, with sources and their strength), `tests\` (fictional planted-flaw projects, answer keys and a script that builds them), `DESIGN-RATIONALE.md`, `TEST-RESULTS.md`, `FOLDER-LAYOUT.md`, `INSTALL.md`, `CHECKLIST.md`, `CHANGE-REPORT.md` (v2 to v3) and `CHANGE-REPORT-v2.md`, `MANIFEST.md`, `CHECKSUMS.txt`. The ten agents are also packaged alone, with their own checksums, in the sibling folder `agent-pack-v3-agents\` if you want only the agents.

## What is unproven

Read this before trusting the pack.

- **Tool and folder enforcement.** An agent's `tools` list controls which tools it can call, not which folders. Folder rules are workflow rules. Deny rules were never tested; test them (INSTALL.md step 11).
- **Real compatibility.** Four of the agents (`trend-researcher`, `evidence-checker`, `explainer-scriptwriter`, `storyboard-planner`) already exist in the user's project. The drafts were never compared with them.
- **Stages 7 to 10 were only walked through on paper.** No footage, hashes, FFmpeg or exports were touched.
- **Dry runs covered stages 1 to 6 only**, on three topics, mostly on earlier versions of the agent files. The final edits were exercised only once.
- **Source strength.** `WebFetch` returns an extract, so most claims end at `weakly supported`. Verdicts depend on how claims are scoped in the spoken line. Spot-checks are the user's job.
- **No script hash was ever supplied** in the dry runs, so a pass was never tied to file contents. The Producer playbook now says to supply one.
- **The `script.json` schema, word limits and folder names are assumptions** until INSTALL.md step 6 replaces them with the user's real ones.
- **Syntax in `settings\` and the skill** came from documentation search snippets only; the documentation pages themselves could not be opened when the bundle was built. Verify it against the docs for the installed Claude Code version (INSTALL.md steps 8 and 9).

- **The v3 tests ran in a simulated harness**: a general-purpose subagent was given each agent file as its instructions. That is close to, but not the same as, Claude Code loading the file as a named subagent. No real video, audio or transcription tool was available, so the footage, edit, QC and export agents were tested on gate checks, hash checks and text-level findings only. See `TEST-RESULTS.md` for what each test did and did not show, including that the v2 reviewers already caught almost every planted flaw.
- **Platform rules change.** Every length limit, label name, loudness figure and safe-zone number in the agents is marked to verify; none is a fact to rely on.

**The first real run is the real test.** Use a short pilot video with disposable footage.
