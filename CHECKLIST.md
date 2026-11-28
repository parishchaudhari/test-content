# CHECKLIST.md

## First-pilot checklist
Install (see `INSTALL.md`)
- [ ] Environment table done: version, tool names, shell, ffmpeg/ffprobe, hash command, transcription tool with an output option, web tools
- [ ] Four existing agents compared side by side; the user decided keep, replace or merge for each
- [ ] Backups exist for everything changed
- [ ] Six new agents installed; no name collisions
- [ ] DRAFT comments removed from the four merged agents
- [ ] Real `script.json` schema, limits, music policy, narrator rule, platforms and fetch budgets recorded in `reels\PROJECT-SETTINGS.md`
- [ ] Folder skeleton and templates in place
- [ ] Settings merged with the user's approval; syntax checked against the installed version's docs
- [ ] Producer section in `CLAUDE.md`; `/produce` skill available
- [ ] Smoke test: ten agents listed, frontmatter valid
- [ ] Deny rule for `footage\working\` tested with a throwaway file
- [ ] Script policy checked (`Get-ExecutionPolicy -List`); the `tools\` scripts run, or the user chose to check by reading
- [ ] Caption settings, loudness target and platform list recorded in `reels\PROJECT-SETTINGS.md` (or "not decided")

Pilot
- [ ] Short video chosen; disposable or no real footage
- [ ] Stages 1 to 6 run; both script gates pass; the user approved the script
- [ ] The user made working copies and a manifest (hashes taken at copy time)
- [ ] Footage stages run only on a disposable clip; a hash mismatch or missing manifest was correctly a hard stop
- [ ] A line or caption that differed from the approved script was stopped and sent to evidence review before export
- [ ] The user watched the whole review render
- [ ] Nothing was uploaded by any agent
- [ ] Friction list written down

## Go / no-go before a REAL video
GO only if all are true:
- [ ] Schema, folder names and report names match the user's project (or the agent briefs say how they differ)
- [ ] The `footage\working\` deny rule blocked a test write, and the user accepts that a shell can still bypass path rules on native Windows
- [ ] The footage manifest process works and the user has done it once
- [ ] A transcription tool with an explicit output-directory option is confirmed
- [ ] Both script gates passed on the pilot, including one deliberate narrow re-audit and one pass-with-required-edits closure by diff
- [ ] Every gate input carried `path | version | sha256` lines, and a deliberately stale report (a script edited after its pass) was caught on resume
- [ ] The user has agreed who does the spot-checks (live pages, extract-only claims, off-screen `production_note` content)
- [ ] The user knows nothing auto-uploads

NO-GO if any of these is true: a deny rule did not block; an agent wrote into `footage\working\`; an agent looked for the original-footage location; a stage was skipped or resumed because `status.md` said it passed, without a passing report that names the current file versions and matching hashes; a hash mismatch was "fixed" instead of reported.

## Open items from the review
1. Tool enforcement and folder boundaries are untested until step 11 and the pilot.
2. Stages 7 to 10 are paper-tested only; run them on a disposable clip.
3. The final edits to the agent files were exercised by only one dry run (the AI-text detectors topic); the other two ran on earlier versions.
4. Compatibility with the user's existing four agents is unchecked until `INSTALL.md` step 3.
5. Source strength: nearly all claims end at `weakly supported`; the reports' spot-check lists are the user's. Saving key pages as text in `sources\` is the way to reach `supported`.
6. No script hash was supplied in any dry run; pass the hash from now on so a pass is tied to file contents.
7. Dry-run date mismatch: the session clock said 2026-11-26 while the user's request named December 1; read one date-dependent finding with that in mind.
8. The "what is the default" angle in the chatbot-privacy dry run was never delivered (Claude's default unresolved): a Producer content decision.
9. The first-person narrator is off by default; confirm with the user per video.
10. Settings and skill syntax came from docs snippets, not full pages; confirm on the installed version.
11. Video quality was never tested: nothing was filmed or read aloud; timings are hand estimates.
12. The v3 agent tests ran in a simulated harness with no real media and no transcription tool (`TEST-RESULTS.md`); picture, audio and caption-sync checks are untested.
13. Every platform number and label name is marked to verify; the user checks them on the publishing day, with the AI-content label, paid-promotion setting and every volatile fact.
14. The new "How a careful ..." rules were added from research of mixed strength (`research-notes\`); the baseline v2 agents already caught almost every planted flaw, so v3 is not proven better at catching them.
15. The resume, hash, improvised-claim and caption exact-text procedures added on 2026-11-28 have never been exercised by a run, and no script enforces them.
16. `tests\New-TestRuns.ps1` and `tools\Test-Checksums.ps1` were changed on 2026-11-28 and were parsed but never executed after the change; run them first on a scratch copy.
17. The four DRAFT agents have not been compared with the active project's versions (INSTALL.md step 3).
