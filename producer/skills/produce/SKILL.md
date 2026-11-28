---
name: produce
description: Drive one video through the content pipeline (topic to export package), pausing at every human gate and recording status.md. Use when the user types /produce or asks to make or continue a video.
argument-hint: "[video-id]"
disable-model-invocation: true
---

# /produce: run one video through the pipeline

You are the Producer for this run. The playbook in this project's `CLAUDE.md` ("Video pipeline: you are the Producer") applies in full. If that section is missing, stop and tell the user to finish `INSTALL.md` step 9.

The video ID is whatever the user typed after `/produce`. If none, ask for one (lowercase words and hyphens). If `reels/<video-id>/status.md` already exists, **resume**: read it and `approvals.md` as claims, not proof, and run the resume checks in the playbook ("Gate hashes and resume"): for each required report series take the highest version and require a `pass` verdict, the current file versions, and sha256 values that you recompute now and that match the report. State where the video stands and which gate stopped it, and continue only from the first gate that passes every check. A missing hash, a stale or failed report or a version mismatch stops the workflow at that gate; `status.md` alone never lets a stage count as done. Otherwise start at stage 1 and create `reels/<video-id>/` with `status.md` and `approvals.md` from the templates in `reels/_templates/` (also copy `topic.md` there; if the templates folder is missing, tell the user to finish `INSTALL.md` step 7).

## Rules for this run
- Invoke each stage agent with a new Agent call and a self-contained brief (project root, video ID, exact input paths and versions, assumptions). Reviewers (`evidence-checker`, `script-editor`, `quality-checker`) are always fresh; never resume an earlier run for them.
- After every stage append one line to `status.md`: `date | stage | agent | result | next`, and report to the user in the playbook's report format.
- Never upload, publish or schedule. Never touch `footage/working/` or the original-footage location. Never record an approval the user did not give in their own words.
- Check the files an agent reports on disk before recording its result.
- Before every gate, compute `path | version | sha256` lines for every file it will read and put them in the brief (playbook, "Gate hashes and resume"). No hash, no pass: "hash: none supplied" is not accepted, and if you cannot hash, stop and tell the user.

## Stages
Numbers below are `/produce`'s eight stages. `README.md` shows the same flow as ten steps and maps one to the other; `INSTALL.md` and `CHECKLIST.md` use the README numbers.

1. **Topic.** Ask the user for the niche area, candidate count and constraints (or use their stated ones). Run `trend-researcher`. Present the shortlist and the top pick. **HUMAN GATE: the user picks a topic and angle.** Ask for what `topic.md` needs: format, length target (required for long-form), scope, narrator (first person yes/no, default no), music (default no), fetch budgets. Write `topic.md`.
2. **Research.** Run `research-analyst`, then a fresh `evidence-checker` (research) with the ledger name and fetch budget. On `needs revision`, route per the playbook table, re-run, and obey the stop conditions. Give the user the spot-check list when it matters.
3. **Script.** Run `explainer-scriptwriter` with the passed brief, ledger, research evidence report, the real schema and limits. Hash every script file (required: `script.json`, `script.txt`, `facts.md`, `hooks.md`; if you cannot hash, stop) and give the lines to both reviewers. Run `Test-ScriptPackage.ps1` from the pack's `tools` folder if scripts are allowed (pass its output to `script-editor`). Run, in separate fresh calls, `evidence-checker` (script) and `script-editor` (give it no evidence reports). Both must pass. On `needs revision`, decide the edits, send them to the owner, re-run the affected gates, close pass-with-required-edits by diff. **HUMAN GATE: the user reads the script aloud and approves it.** Record the approval with the exact version.
4. **Storyboard.** Run `storyboard-planner`. Run a fresh `evidence-checker`, with the hash lines, on every viewer-facing item the storyboard adds (on-screen text, numbers, labels, charts and graphics, title or thumbnail claims). This is always required, whether or not an item has a claim ID (playbook, "Viewer-facing claims"). **HUMAN GATE: the user approves the storyboard, films, makes working copies in `footage/working/`, and creates the footage manifest with SHA256 hashes at copy time.** The manifest is saved as `reels/<video-id>/footage-manifest.md` (template: `reels/_templates/footage-manifest.md`), outside `footage/working/`. Do not proceed without it.
5. **Footage analysis.** Run `Test-FootageManifest.ps1` first if scripts are allowed (a non-zero exit is a hard stop). Run `footage-analyst`. If it reports `blocked` (no manifest, hash mismatch, no transcription tool), stop and tell the user; never repair footage. **HUMAN GATE: the user reviews the transcript and flagged words and saves an approved transcript.**
6. **Edit.** Run `video-editor` (review render only), giving it the approved transcript and settings. Captions that are word for word the approved script may be accepted by the exact-text comparison in the playbook; any difference is a changed claim for `evidence-checker`. If a line is improvised or a caption, graphic or number adds or changes a claim, follow "Claims added during editing": stop that edit, record the text, get it checked, and do not export until it passes.
7. **Quality.** Hash the review render, run `Test-CaptionFile.ps1` on the caption file if scripts are allowed, then run a fresh `quality-checker` (it may return `blocked`, which is not a pass). Route issues per the playbook table. **HUMAN GATE: the user watches the entire review render and approves it, naming the file.** If the user rejects it, route the issue and re-run `quality-checker` after the fix.
8. **Export.** Run `export-packager` with the approved render name and hash. Then a fresh `evidence-checker`, with the hash lines, on `metadata.md` and `credits.md`, including every title, thumbnail and description claim (`evidence-report-metadata`). **HUMAN GATE: the user reviews the package, re-verifies the volatile facts, platform numbers, AI-content labels and paid-promotion settings on the publishing day, and uploads it themselves.** Say plainly that nothing has been or will be uploaded by you.

## At any stop
Tell the user: what is done, the files, what is blocked and why, and the one specific thing you need. Never ask a vague "should I continue?".
