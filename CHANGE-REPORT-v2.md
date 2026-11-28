(Historical: this is the v1 to v2 change report, kept for the record. The v2 to v3 report is CHANGE-REPORT.md.)

# CHANGE-REPORT.md: agent-pack-final-v2

Corrected copy of `agent-pack-final` (v1). v1 was left untouched. Nothing here was installed anywhere. Nothing was copied into any video project, `.claude` folder, `CLAUDE.md` or settings file.

## Findings on the three files named in the request
| File | Finding in v1 | Action in v2 |
|---|---|---|
| `CHECKLIST.md` | Already the first-pilot checklist: install checklist, pilot checklist, go/no-go list, no-go conditions, 11 open items. Not corrupted. | Carried over byte-identical. |
| `templates\status.md` | Already the status-log template (line format `date, stage, agent, result, next` separated by pipe characters). Contains no `script.json`. | Carried over byte-identical. |
| `templates\topic.md` | Already the approved-topic template (video ID, angle, format, length, narrator, music, fetch budget). Contains no `script.json`. | Carried over byte-identical. |

The only `script.json` example is `templates\script.json.example`, which is correctly marked EXAMPLE only. If a copy on another machine shows different content in these three files, that copy is damaged; compare it with `CHECKSUMS.txt`.

## Defects found and corrected
| # | File | Defect | Correction |
|---|---|---|---|
| 1 | `MANIFEST.md` | The purpose cell for `templates\status.md` contained unescaped pipe characters (`date, stage, agent, result, next` separated by pipe characters), which split the table row into extra columns. | Regenerated. The generator escapes pipes in purpose text. |
| 2 | `README.md` | "What is unproven" said the `settings\` and skill syntax "was checked against the docs when the bundle was built". False: the docs pages could not be opened; only search snippets were used. This contradicted `settings\NOTES.md`, `CHECKLIST.md` and `INSTALL.md`. | Reworded to say snippets only and to point to INSTALL steps 8 and 9. |
| 3 | `README.md`, `producer\skills\produce\SKILL.md` | Stage numbering conflict: README, INSTALL and CHECKLIST use ten steps; the Producer playbook and `/produce` use eight stages. | Added a mapping paragraph to `README.md` and a one-line note to the skill. No renumbering. |
| 4 | `producer\skills\produce\SKILL.md` | Stage 4 told the Producer to require the footage manifest but never said where it lives. | Now names `reels/<video-id>/footage-manifest.md`, outside `footage/working/`, with the template path. |
| 5 | `FOLDER-LAYOUT.md` | The manifest was only mentioned in prose ("for example"), and `analysis\transcript-approved.txt` (used in `templates\approvals.md`) was not listed. | Both added to the layout. The manifest wording is now definite. |
| 6 | `INSTALL.md` step 4 | Said to change only the word `Bash` to `PowerShell` for the four footage agents, but `export-packager` gives a POSIX example (`cp -n`) that does not exist in PowerShell. | Added a warning to tell the user and the Producer which equivalent to expect. Agent files not edited. |

## Checked, no defect found
- Duplicates: no two files in v1 have identical content.
- Filenames: every file named in `MANIFEST.md`, `INSTALL.md` and `README.md` exists; report filenames in the agents match the `FOLDER-LAYOUT.md` table.
- Template set: seven template files plus `sources\README.md`, matching INSTALL step 7.
- Agents: ten files; `name` equals filename; `tools` lists only real tool names; four of them (`footage-analyst`, `video-editor`, `quality-checker`, `export-packager`) list `Bash`, as INSTALL says.
- Draft markers: exactly four agent files carry a `DRAFT` comment (`trend-researcher`, `evidence-checker`, `explainer-scriptwriter`, `storyboard-planner`). Left in place. None replaced or merged.
- Human gates and "nothing uploads" are consistent across the README, playbook, skill and agents.
- No personal absolute paths and no references to `review\`. The only machine path is the placeholder `D:\Footage Originals\` in the agent "never access" rules and the settings example; INSTALL step 6 asks the user to confirm it.

## Agent files
All ten are byte-identical to v1 (and so to the drafts). No agent file was changed.

## Files changed from v1
`README.md`, `INSTALL.md`, `FOLDER-LAYOUT.md`, `producer\skills\produce\SKILL.md`, regenerated `MANIFEST.md` and `CHECKSUMS.txt`, and this new `CHANGE-REPORT.md`. Everything else is byte-identical to v1.

## Still unverified (unchanged from v1)
Windows absolute-path form in deny rules; whether `Edit` rules cover `Write`; whether `Read` denies reach shell commands; `$ARGUMENTS`; skill and command merging; bare `WebSearch` allow syntax; PowerShell rule syntax; whether subagents can start subagents; stages 7 to 10 only walked through on paper; compatibility with the existing four agents.
