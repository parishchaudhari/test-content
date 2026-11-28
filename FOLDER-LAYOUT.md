# Folder layout

Default conventions the agents were written against. `<PROJECT_ROOT>` is the user's video project folder; `<video-id>` is one folder per video. Compare with the real project during install and tell the agents any difference in the brief.

```
<PROJECT_ROOT>\
  topics\                          trend-researcher output: <date>-candidates-vN.md
  reels\
    <video-id>\
      topic.md                     Producer (approved topic, angle, format, limits)
      status.md                    Producer (one line per gate result)
      approvals.md                 Producer records the user's approvals
      footage-manifest.md          USER-made at copy time (SHA256 of each working copy; no agent creates it)
      sources\                     USER-saved key pages or PDFs as text files (inputs; agents never download them)
      research\                    research-analyst: brief.md, claims.md (evidence ledger), brief-v2.md, claims-v2.md ...
      script\
        v1\                        explainer-scriptwriter: script.json, script.txt, facts.md, hooks.md
        v2\                        each revision adds changes.md; earlier versions stay intact
      storyboard\                  storyboard-planner: storyboard.md, shot-list.md, assets-licenses.md
      footage\
        working\                   USER-made working copies; READ-ONLY for every agent
      analysis\                    footage-analyst: transcript.txt, transcript.json or .srt, takes.md, report.md; USER-saved after review: transcript-approved.txt
      edit\                        video-editor: edl-v01.md, captions\, audio\, proxies\, renders\<name>-review-v01.<ext>, render-notes.md; Producer-written improvised-claims-vNN.md (text added during editing, awaiting evidence review)
      qc\                          reviewers' reports (see below)
      export\                      export-packager: render copy, captions, thumbnail-brief.md, metadata.md, credits.md, manifest.md
```

The user's footage manifest lives next to `status.md` as `footage-manifest.md`, not inside `footage\working\`.

Originals live elsewhere, in the user's own location. `D:\Footage Originals\` is the originals location you specified. You will populate it manually on your personal laptop. It was not created or accessed on the preparation computer, and this pack never creates, reads or lists it. The Producer gives no agent that location in a brief, but the agent files name it as a never-access path, so agents do see it. None may look for it. See `settings\NOTES.md` for what is enforced and what is not.

## Report filenames in `qc\`

First report in a series has no suffix; later ones are `-v2`, `-v3`. The highest version in a series governs. A pre-convention `evidence-report.md` counts as v1 of its series.

| Series | Written by | Files |
|---|---|---|
| Research evidence | evidence-checker | `evidence-report-research.md`, `evidence-report-research-v2.md` ... |
| Script evidence (script, hooks, on-screen text, and later caption or graphic text) | evidence-checker | `evidence-report-script.md`, `evidence-report-script-v2.md` ... |
| Metadata evidence (export metadata and credits) | evidence-checker | `evidence-report-metadata.md`, `evidence-report-metadata-v2.md` ... |
| Script review | script-editor | `script-review.md`, `script-review-v2.md` ... |
| Quality | quality-checker | `quality-report.md`, `quality-report-v2.md` ... |

The review series number does not have to match the script version number; each report names the script version it reviewed.

## Notes
- On Windows, `Glob qc/*` can return nothing; agents use `qc/**` or list the folder.
- Agents never overwrite: they write new version names. A missing folder means no files exist; `Write` creates it.
- The `tools` list does not limit folders. Folder rules are workflow rules; see `settings\NOTES.md`.
