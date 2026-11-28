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

## Erratum, dated 2026-11-28 (appended; the account above is left as written)

Scope. The account above was written on 2026-11-27 about the `agent-pack-final` (v1) folder on the build machine. It was never an examination of any copy you received elsewhere. On 2026-11-28 it was re-checked by read-only file hashing. Four corrections to its scope and wording follow.

1. **Checklist and templates: accurate for the build machine, but "not corrupted" went further than the evidence.** The build-machine files were identical in v1 and v2, and `templates\status.md` and `templates\topic.md` contain no `script.json`. The v1 `CHECKLIST.md` has 11 open items, as stated. SHA256 (v1 and v2 alike):
   - `CHECKLIST.md` `58021925f591d1a530ae0d0eb77b9781f7e376255a0a19bbb5b9cdd61e954656`
   - `templates\status.md` `c616eadb359064b49c7d485dfba106e27ede6f48b85330e0942e7ca0a4147a92`
   - `templates\topic.md` `e78d7f359c0332b0dd23d3eb1ad582460ab6a2bb06a9016d7673060a79d06939`
   The sentence saying that a copy showing different content "is damaged" is a conclusion about a copy this report never saw. A different hash shows only that a copy differs; it does not show when or why, and it does not explain why a copy you received appeared to need restoring. Compare any copy with `CHECKSUMS.txt` of v1 and v2.
2. **"Human gates ... are consistent across the README, playbook, skill and agents" (under "Checked, no defect found") was overstated.** "Nothing uploads" was consistent. The human gates were too, but the rule for evidence review of on-screen text was not: the README required it at step 6 unconditionally, while the playbook (stage 4) and `/produce` required it only if an on-screen item had no claim ID. That conflict was already present in v1 and v2. It is corrected in `agent-pack-final-checked` (see its `CHANGE-REPORT-checked.md`).
3. **The only machine path is the placeholder `D:\Footage Originals\` in the agent "never access" rules** is accurate, but it conflicts with the statement in `FOLDER-LAYOUT.md` that no agent is told where the originals are: the agent files themselves name that path. Corrected in the checked copy. The folder is the user's own, populated manually; this pack has never created it.
4. **Heading and first line.** The heading calls this file `CHANGE-REPORT.md`; the file is `CHANGE-REPORT-v2.md`. The "(Historical: ...)" line at the top was added during v3, not on 2026-11-27.
5. **"Placeholder" was the wrong word for `D:\Footage Originals\`.** It is the originals location you specified. You will populate it manually on your personal laptop; this pack never creates, reads or lists it. "No personal absolute paths" in the "Checked, no defect found" list above means no path belonging to the preparation computer; it does not mean there is no absolute path, because the agent files, `settings\settings.example.json` and several documents name `D:\Footage Originals\`.
