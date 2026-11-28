# R3: How human post-production pros decide (footage analysis, edit and captions, QC, packaging)

Prepared 2026-11-27 for the solo-creator video pipeline (talking head plus B-roll, vertical shorts and long-form). All content is paraphrased. Honest note on method: WebFetch returns a model-written extract of each page, not raw text, so no page below is labelled "READ IN FULL". Pages I could not get are labelled SNIPPET ONLY or listed as failed.

## 1. Sources

| ID | URL | Publisher | What it is | Depth | Seen |
|---|---|---|---|---|---|
| S1 | https://partnerhelp.netflixstudios.com/hc/en-us/articles/215758617 | Netflix | Timed Text Style Guide: General Requirements | EXTRACT | 2026-11-27 |
| S2 | https://partnerhelp.netflixstudios.com/hc/en-us/articles/217350977 | Netflix | English (USA) Timed Text Style Guide | EXTRACT | 2026-11-27 |
| S3 | https://www.w3.org/WAI/media/av/captions | W3C WAI | Captions/subtitles guidance (updated 17 Sep 2024 per page) | EXTRACT | 2026-11-27 |
| S4 | https://en.wikipedia.org/wiki/EBU_R_128 | Wikipedia | Secondary summary of EBU R 128 (v5.0, Nov 2023) | EXTRACT | 2026-11-27 |
| S5 | https://tech.ebu.ch/docs/r/r128v5_0.pdf | EBU | R 128 itself. Fetch returned unreadable PDF binary; only search-snippet facts used | SNIPPET ONLY | 2026-11-27 |
| S6 | https://workflow.frame.io/guide/loudness-for-youtube | Frame.io (Adobe, (c) 2021) | Loudness for YouTube | EXTRACT | 2026-11-27 |
| S7 | https://productionadvice.co.uk/youtube-loudness/ | Production Advice (independent) | Author's own measurements of YouTube normalisation; 2015 with later update; not official | EXTRACT | 2026-11-27 |
| S8 | https://support.google.com/youtube/answer/2734796?hl=en | YouTube Help | Add subtitles and captions (upload, auto-sync, manual) | EXTRACT | 2026-11-27 |
| S9 | https://blog.frame.io/2018/12/10/offline-online-workflow-pitfalls/ | Frame.io | 8 pitfalls in offline/online workflows (2018) | EXTRACT | 2026-11-27 |
| S10 | https://workflow.frame.io/guide/checksums-backups | Frame.io | Checksums and backups guide | EXTRACT | 2026-11-27 |
| S11 | https://nofilmschool.com/2017/04/documentary-workflow-a-walter-murch-spreadsheet-can-save-you-in-post | No Film School | One documentary maker's logging database (2017, anecdotal) | EXTRACT | 2026-11-27 |
| S12 | https://ffmpeg.org/ffprobe.html | FFmpeg project | ffprobe manual | EXTRACT | 2026-11-27 |
| S13 | https://ffmpeg.org/ffmpeg-filters.html | FFmpeg project | Filter manual (astats, silencedetect, volumedetect, blackdetect, freezedetect read; ebur128 section NOT reached) | EXTRACT (partial) | 2026-11-27 |
| S14 | https://www.w3.org/WAI/WCAG22/Understanding/three-flashes-or-below-threshold.html | W3C | WCAG 2.2 SC 2.3.1 flash thresholds (web content; applied to video by analogy) | EXTRACT | 2026-11-27 |
| S15 | https://www.speechtechmag.com/Articles/Editorial/Industry-Voices/The-Proper-Noun-Problem-in-Speech-Recognition-176481.aspx | Speech Technology magazine (8 Sep 2026) | Opinion piece on ASR errors on names and jargon | EXTRACT | 2026-11-27 |
| S16 | https://www.tella.com/help/editing/social-safe-zones | Tella (vendor) | Safe-zone margins; says partly derived from platform guidance, bottom area is its own estimate | EXTRACT | 2026-11-27 |
| S17 | https://www.ebu.ch/news/2013/09/ebu-unveils-qc-criteria | EBU | Announcement of Tech 3363 QC criteria | EXTRACT | 2026-11-27 |
| S18 | Netflix Production Assets Data Management (backlothelp.netflix.com article 360000581207) | Netflix | Offload checksums, MHL, 3-2-1. Page moved; later fetches returned empty shell | SNIPPET ONLY | 2026-11-27 |
| S19 | Netflix Sound Mix Specs v1.5 (article 360001794307) | Netflix | -27 LKFS dialogue-gated spec. Fetch returned empty shell | SNIPPET ONLY | 2026-11-27 |
| S20 | BBC subtitle guidance as summarised by clevercast.com | Third party | BBC fetch blocked, clevercast fetch failed; only search snippets | SNIPPET ONLY | 2026-11-27 |
| S21 | Social loudness guides (forasoft, dev.to, openclip etc.) | Various blogs | Platform LUFS claims; no platform documentation found | SNIPPET ONLY | 2026-11-27 |
| S22 | Descript/Medium and Speechmatics/Apple/3Play WER pages | Various | WER weaknesses, 2018-era Descript benchmarks | SNIPPET ONLY | 2026-11-27 |
| S23 | EBU QC test items (via slide deck) | Third party slides | Example black-frame test inputs: 3 frames, 90% area | SNIPPET ONLY | 2026-11-27 |

Failed fetches: EBU PDF (binary), BBC accessibility site (blocked), clevercast (socket error), tech-qual.ebu.ch/qc (403), Netflix loudness/true-peak article and Netflix data-management article (empty "Knowledge Hub" shell after redirect to studiopartner.netflix.net).

Strength summary: strong on Netflix caption rules, WCAG flash rules, ffmpeg filter defaults, checksum practice. Weak on platform loudness (no official TikTok/Instagram page found), BBC specifics, and ebur128 options. Much of what follows about how an assistant editor actually works is synthesis from general practice plus S9-S11; there is no single authoritative source for it.

## 2. How a careful human decides

### A. footage-analyst (documentary assistant-editor habits)

1. IF media arrives from a card, phone or drive, THEN copy it with checksum verification (hash source, copy, hash destination, compare), never by plain drag-and-drop. S10 notes the OS does not check for bit-level errors. Netflix accepts MD5 or xxHash64BE for original-file offloads and wants a manifest (MHL) travelling with the files (S18, snippet). Check which algorithm the receiving party needs.
2. IF a checksum mismatches, THEN stop and recopy from the untouched source before doing anything else (S10). Do not "try it and see if it plays".
3. IF you are about to analyse, transcode or rename, THEN do it on a working copy. The verified original stays read-only and its checksum file stays beside it (S10; the "never touch originals" rule itself is inferred, not stated by any source).
4. IF clip names repeat across cards or days, THEN give every file a unique name before logging, because relinking and conforming depend on filenames (S9). Keep the original filename in the log.
5. IF files are H.264 in MP4, THEN assume there is no reliable timecode (S9) and record the file duration and filename as the only anchor. Do not promise frame-accurate relinking later.
6. IF ffprobe shows frame rate differences between clips, or the average rate differs from the reported base rate, THEN flag variable frame rate (S12 documents the stream fields but not the VFR diagnosis; the inference is mine). Recommend conforming to constant frame rate on a copy before editing.
7. IF resolution, orientation (rotation metadata) or pixel aspect differs between clips, THEN log it per clip and flag it, since a phone clip with rotation metadata can import sideways or at the wrong scale. Do not silently reframe.
8. IF the audio start time differs from the video start time, or the audio duration differs from the video duration by more than a few frames, THEN flag possible sync drift. ffprobe can show the numbers (S12) but only a person can confirm lip sync.
9. IF a take has a false start, restart, "sorry, again", or a trailing repeat, THEN mark it as a reject-or-trim with the timecode, not a delete. Selects build from what is kept; nothing is destroyed.
10. IF the speaker corrects themselves ("no, I mean..."), THEN mark the corrected phrase as the usable one and note the earlier slip so the editor does not cut the correction out.
11. IF a qualifier is dropped or added in the take ("may", "about", "in some cases"), THEN flag it against the script, because a qualifier change alters the claim. W3C gives the example of one missing word, "not", reversing meaning (S3).
12. IF a name, number, date, unit, product or technical term appears in an auto-transcript, THEN treat it as unverified until checked against the script or the audio. Overall word error rate hides these failures. One 2026 article cites jargon error rates of 0.88 to 0.90 against 0.06 to 0.19 for ordinary words on the hardest test sets (S15; single secondary source, verify before quoting). Check numbers and names even when the rest looks clean.
13. IF the transcript was seeded with a name list or glossary, THEN still verify entities, because biasing can introduce new wrong substitutions (S15).
14. IF a mispronunciation or odd stress is audible, THEN log it with timecode and the intended word. The caption should show the intended word, but the editor decides whether to re-record.
15. IF there is noise, plosives, clipping, a phone buzz, room echo or a gap in the audio, THEN log the type and timecode range and rate it usable, fixable or reject. Measured flags (peak, silence) are hints; the listening judgement belongs to a human.
16. Per take, log: unique clip name, original filename, checksum status, duration, fps (and VFR flag), resolution and rotation, audio channels and sample rate, take quality rating, usable in/out timecodes, false-start ranges, flagged terms, audio issues, script line covered, rights owner for any third-party material (S11 logs rightsholder, material type, themes, free-text notes, a value rating and a "marked" flag).
17. IF two takes cover the same script line, THEN rank them and say why (energy, clean delivery, fewer pauses). Keep the second as a backup, not a deletion.

### B. video-editor

1. IF editing begins, THEN work non-destructively: originals untouched, edits stored as a decision list or project file, proxies for speed. Frame.io describes cutting with proxies until picture lock, then switching to originals, with matching names and timecode (S9).
2. IF the edit will be conformed to originals, THEN keep proxy and original folder structures identical and filenames unique (S9). Burn clip name, timecode and card ID into proxies for review copies.
3. IF picture changes after colour, sound or caption work has started, THEN expect rework everywhere. Lock the cut first, then caption and mix (S9).
4. IF cutting from a script plus an approved transcript, THEN cut to the approved words. A line that is not in the approved text does not get added or reworded by the editor; raise it as a question.
5. IF a take has a false start or filler, THEN trim to the clean entry and keep the breath only where it sounds natural. For talking-head jump cuts, aim for tight but not machine-gun; if cuts feel jarring, add a punch-in, B-roll or a short room-tone bridge. (General editorial practice; no source I read gives frame counts.)
6. IF a jump cut lands mid-thought where the speaker's pose jumps, THEN cover it with B-roll or a scale change rather than leaving a visible pose pop.
7. IF B-roll is used, THEN it must illustrate what is being said at that moment and must not contradict the claim. Keep a source and rights note for each clip.
8. IF captions are produced, THEN start from the approved script or transcript, not raw ASR. W3C says automatic captions are not acceptable for accessibility unless confirmed fully accurate (S3).
9. IF writing English captions, THEN Netflix's English guide gives: at most 2 lines, 42 characters per line max, 20 characters per second for adult programmes (17 for children's), each caption on screen at least 5/6 s (20 frames at 24 fps) and at most 7 s (S1, S2). These are Netflix long-form partner rules; for short vertical social video the pacing is usually faster, so treat them as a conservative ceiling and verify at time of use.
10. IF a caption needs a line break, THEN break after punctuation or before a conjunction or preposition, and do not split an article from its noun, a first from a last name, or a verb from its auxiliary or negation (S1).
11. IF numbers appear in captions, THEN follow one style consistently. Netflix English spells out zero to ten, uses numerals above ten, and always uses numerals for ages and clock times (S2). Then verify every number against the script, because mismatched numbers are a content error, not a style choice.
12. IF using dashes or ellipses, THEN follow the target guide. Netflix English uses a hyphen for a second speaker and the single ellipsis character for pauses of 2 s or more (S2). Do not use en or em dashes there.
13. IF choosing burned-in versus sidecar captions, THEN: sidecar (SRT, WebVTT, TTML) lets viewers toggle, resize and restyle, and is what accessibility guidance favours; burned-in (open) captions cannot be turned off and bitmaps cannot be restyled (S3). Short-form social usually needs burned-in because the platform styling and sound-off viewing dominate; for YouTube long-form upload a sidecar file (S8 lists upload with timing, auto-sync from a transcript, or manual entry).
14. IF placing text on vertical video, THEN keep it inside the platform-safe area. Tella's margins at 1080x1920: Reels, top 14% and bottom 35% clear, 6% each side; Shorts, 288 px top, 672 px bottom, 48 px left, 192 px right (S16). Tella says only part of this is official platform guidance, and one third-party snippet gave a different TikTok set (108 top, 320 bottom, 60 left, 120 right). Verify at time of use and test in the platform's own preview.
15. IF music sits under speech, THEN duck it so speech stays intelligible, and check the dip from the end of one sentence into the next so music does not pump. No source I read gives dB figures for ducking; leave the amount to the listener.
16. IF producing a review render, THEN make it a distinct, clearly named, lower-cost file (burn-in timecode and version if useful) and keep the final export as a separate step after sign-off (S9 on burn-ins; the separation is standard practice).

### C. quality-checker

1. IF doing QC, THEN be independent of the person who made the edit, and work from the delivered file, not the project. Most real QC is a person watching the exported file from first to last frame.
2. IF checking loudness, THEN measure integrated loudness and true peak with a BS.1770-compliant meter. EBU R 128 targets -23 LUFS, tolerance +/-0.5 LU, true peak no higher than -1 dBTP (S4 for the numbers; S5 snippet agrees; R 128 is a broadcast norm).
3. IF the deliverable is for Netflix branded content, THEN the spec is -27 LKFS +/-2 LU dialogue-gated, with true-peak -2 dBFS (S19, snippet only; not applicable to YouTube). Do not apply it to this pipeline.
4. IF the deliverable is for YouTube, THEN the common working target is about -14 LUFS (S7, author measurement) or "about -12 to -14" (S6); YouTube does not publish exact values. Normalisation reportedly only turns loud content down (S7 snippet). For Instagram and TikTok, blogs say -14, some say -16 (S21), with no official page found. Mark all of these verify at time of use, and check "Stats for nerds" on a posted video (S6).
5. IF the loudness reading is within tolerance but the speech is hard to hear, THEN fail on intelligibility. A number never overrides listening.
6. IF audio clips (samples at full scale), THEN raise it as a defect and locate the timecode. ffmpeg astats reports peak level, peak counts, flat factor and DC offset (S13), which are useful hints.
7. IF silence appears where there should be audio (or at start/end), THEN flag it. silencedetect defaults to -60 dB and 2 s (S13) but short dropouts need a smaller duration. Set thresholds deliberately.
8. IF black frames appear in the middle of the programme, THEN flag. blackdetect defaults: 2.0 s minimum, 0.98 pixel ratio, 0.10 luma threshold (S13). EBU's example black test used 3 frames and 90% area (S23, snippet, example only), so default settings will miss short flashes of black.
9. IF a freeze is detected, THEN confirm by eye whether it is a deliberate hold. freezedetect defaults to -60 dB noise and 2 s (S13). Talking-head footage with a still speaker can false-positive.
10. IF captions are present, THEN check sync against speech, spelling of names, number consistency against the script, line count and length against the style used, and that captions do not collide with on-screen text or platform UI (S1, S16).
11. IF there are rapid flashes, strobing patterns or flickering graphics, THEN apply the flash rule: no more than three flashes in any one-second period, or stay under thresholds (general flash = 10% luminance change with the darker state below 0.80; flashing area limit about 0.006 steradians, roughly 341 x 256 CSS pixels) (S14). Use a dedicated analyser such as Harding FPA or PEAT; those are named by S14 and I did not review them.
12. IF a finding is found, THEN grade it. A usable three-level scheme: blocker (wrong version, wrong name or number, missing audio, clipping or loudness out of spec, caption error that changes meaning, photosensitivity risk, rights problem), major (visible jump-cut pop, music masks speech in places, caption timing off, text in unsafe zone), minor (small style inconsistencies, slightly long line). The scheme itself is common QC practice, not taken from one source; EBU Tech 3363 provides tests with tolerances but no severity names (S17).
13. IF fixes are made after QC, THEN re-check the full file; do not assume the fix touched only the thing fixed.
14. IF everything passes, THEN the pass is a human's recorded sign-off, not the tool's report.

### D. export-packager

1. IF packaging a delivery, THEN include: final video file(s), caption sidecar file(s) per version, thumbnail or cover if requested, a metadata sheet (title, description, version, duration, fps, resolution, loudness measured), a credits and rights log (music, B-roll, fonts, third-party clips, with licence source and date), and a checksum manifest. Netflix asks that a machine-readable manifest accompany files through final delivery (S18, snippet).
2. IF naming files, THEN include project, platform or aspect, version and date in a fixed pattern, with zero-padded version numbers and no spaces. S9 recommends ISO 8601 dates so folders sort chronologically.
3. IF a file already exists with the target name, THEN never overwrite. Increment the version. A delivered file is immutable.
4. IF producing the manifest, THEN hash each file at the moment of final export and again at delivery. S10: hash whenever files move between machines or are delivered. Pick the algorithm the recipient needs (MD5 is widely supported).
5. IF a review render and a final export both exist, THEN keep them in clearly separate folders and name the review copy so it cannot be uploaded by mistake.
6. IF the approved QC sign-off refers to a particular checksum, THEN confirm the file to be shipped has that checksum. A sign-off applies to one exact file.
7. IF captions exist in several languages or versions, THEN pair each with the exact video version it was timed to; caption timing breaks if the cut changed.
8. IF publishing metadata (title, description, chapters, tags) mentions facts, names or numbers, THEN check them against the approved script, not memory.
9. IF anything is missing from the package (rights entry, caption file, checksum), THEN do not ship; list what is missing.
10. IF keeping backups, THEN at least one extra copy, disconnected from the original and ideally in a different location, with records of where they are (S10). Netflix frames 3-2-1 as a production responsibility through delivery (S18, snippet).

## 3. Typical mistakes, red flags, and LLM-specific failure modes

### A. footage-analyst
Human mistakes and red flags:
- Working directly on the card or only copy; no checksum.
- Trusting ASR for names, numbers, units and jargon; assuming a "95%" transcript is 95% safe.
- Logging only the best moment, not the false starts and corrections, so an editor later cuts a self-correction.
- Ignoring VFR or mixed frame rates until sync drifts in the edit.
- Not logging rotation or resolution, so one phone clip arrives sideways.
- Duplicate filenames across cards.
- Rating takes by gut with no reason recorded.
- Missing rights notes on third-party material.
- Overwriting the log instead of versioning it.

LLM-specific failure modes: It cannot hear. ffprobe gives container and stream facts (duration, fps fields, resolution, channels, sample rate, tags, rotation if present, start times), but it cannot say whether takes are good, whether lips match audio, or whether a word was mispronounced. Transcript timestamps and confidence scores can be wrong. An agent may invent a "usable take" because the text reads well. It must label every quality judgement as "from transcript only, unheard". Also: ffprobe frame-rate fields do not on their own prove VFR; the agent should say "flag, not confirmed".

### B. video-editor
Human mistakes and red flags:
- Cutting before the approved transcript is signed off.
- Captioning from raw ASR; "fixing" the speaker's wording silently.
- Changing picture after captions or mix are done.
- Jump cuts with a visible pose pop and no cover.
- Music louder than speech; abrupt ducking.
- Captions in the platform UI area, or over on-screen text.
- Numbers formatted inconsistently or differing from the script.
- Burned-in captions with no separate clean master.
- Review render uploaded as final.

LLM-specific failure modes: It can produce cut lists and caption files from text, and it can measure caption length, lines and characters per second from the file. It cannot see cuts, framing, faces, B-roll relevance, text collisions with the platform UI, or music masking speech. Edit decisions are therefore proposals needing a human watch. It may invent timecodes. It may "tidy" wording and change meaning. It must not claim a cut "feels natural".

### C. quality-checker
Human mistakes and red flags:
- QC by the editor who made the file; checking the project, not the export.
- Trusting a loudness number and not listening.
- Applying broadcast numbers (-23 LUFS) to social uploads, or Netflix numbers to YouTube.
- Sampling instead of watching the whole file.
- Default detector thresholds hiding short black frames or dropouts.
- Treating a flash analyser pass as unnecessary because "it is only a short video".
- No severity grading, so a wrong-name caption sits beside a minor kerning issue.
- Re-checking only the fixed spot after a fix.
- Platform loudness numbers copied from blogs without a check date.

LLM-specific failure modes: It can honestly report: loudness (via ffmpeg's loudness filters, with the caveat that I did not read the ebur128 manual section, so option names need to be checked), peak and clipping stats (astats), silence (silencedetect), black (blackdetect), freeze (freezedetect), duration, resolution, fps, stream layout, and caption file structure. It cannot judge: lip sync, music masking speech, whether a freeze is intentional, picture quality, colour, whether a flash would harm a viewer, whether text is readable on a phone, or whether a joke or claim is accurate. It must avoid the phrase "QC passed"; it can only say "automated checks passed; human watch pending". Detectors produce false positives (still speaker as freeze) and false negatives (thresholds too loose); it should print the thresholds it used. It must not claim it watched the video.

### D. export-packager
Human mistakes and red flags:
- Overwriting "final.mp4" or reusing a name for a new version.
- Shipping the review render, or an earlier version, after the last fix.
- Missing caption file or caption file from an older cut.
- No checksum, or a checksum computed before the last re-export.
- Rights log written from memory; a music licence with no source.
- Folder sorted by modified date rather than a version pattern.
- Metadata (title, claims) not matched to the approved script.
- Single copy of the package.

LLM-specific failure modes: It can hash files, generate manifests, verify names and check that listed files exist. It cannot verify that a rights claim is true, that the version "feels final", or that an upload went through to a platform. It might "tidy" by deleting or overwriting; it must refuse. It may assume a file is the approved one because of its name; it must compare against the checksum in the sign-off record.

## 4. What must stay a human gate

1. Approval of the transcript and script wording for names, numbers, claims and qualifiers.
2. Choosing and approving takes and selects (listening judgement).
3. Approval of the edit as watched: pacing, jump-cut feel, B-roll relevance, music balance.
4. Caption proofing against the audio, especially names and numbers.
5. QC sign-off by a human who has watched and listened to the whole exported file (not a sample), preferably not the editor, including a decision on any photosensitivity risk.
6. Acceptance of any severity-graded "major" finding left unfixed.
7. Rights and licence confirmation for music, B-roll and fonts.
8. The final go: confirming the exact file (by checksum) that will be uploaded or delivered.
9. Anything irreversible: publishing, deleting originals, overwriting.

## 5. Open questions and things I could not confirm

- Official EBU R 128 v5.0 text: I could not read the PDF. The -23 LUFS, +/-0.5 LU and -1 dBTP figures come from Wikipedia and a search snippet. Tolerance text differs between editions.
- Netflix current sound-mix and loudness measurement pages returned empty shells; -27 LKFS and -2 dBFS rest on a search snippet and are labelled in the source as dBFS true peak. The current version number is unknown.
- Official YouTube loudness figure: none found. -14 LUFS comes from independent measurement; Frame.io says about -12 to -14; both are non-official. No official Instagram or TikTok figure found; blog claims range -14 to -16.
- BBC subtitle rules: only third-party snippet (160-180 wpm, width-based line limit, 38 characters online); BBC's own page was blocked.
- Platform safe-zone numbers: Tella's are partly official and partly its estimate. Not verified against current Meta, YouTube or TikTok documents.
- Netflix English caption rules apply to Netflix partner long-form; no source I read gives characters per second or line length for short vertical social video. English reading speed 20 cps is from S2; the maximum-characters-per-line enforcement is described as language-dependent in a search snippet (not enforced for most languages in automated checks, but 42 recommended).
- ffmpeg ebur128 option names and the true-peak option were not read from the official manual (the section was not reached in the pages fetched); loudnorm behaviour came only from third-party summaries.
- Whether a frame-rate mismatch or VFR indicator can be reliably derived from ffprobe fields alone: the ffprobe manual extract did not describe r_frame_rate versus avg_frame_rate. Treat as a flag to review.
- No source gave numeric thresholds for music ducking depth, jump-cut length, or how long a checksum-verified working copy should be retained.
- The "never work on originals" rule is inferred from checksum and backup practice (S10, S18), not stated outright by any source I read.
- WER evidence is thin: S15 cites a single paper's numbers; Descript's own benchmarks are from 2018 and outdated.
- Photosensitivity: WCAG 2.3.1 is for web content; broadcast tests (Harding, ITU-R BT.1702) were referenced via S14 only, not reviewed directly.
