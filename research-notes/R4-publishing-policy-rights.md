# R4: Publishing policy, rights, pre-upload practice, and multi-agent review design

Research date: 2026-11-27. Every "date seen" below is 2026-11-27. Policies change; nothing here is legal advice.

Method note: 21 searches run; 36 pages attempted. WebFetch returns a model-written extract of each page rather than raw text, so no page is labeled "read in full"; fetched pages are EXTRACT. Several official TikTok and Instagram help pages did not fetch (403 or empty "Help Center" shell). Facts from those come from search snippets and are marked SNIPPET ONLY. code.claude.com was unreachable (socket closed on two attempts).

## 1. Sources table

| # | URL | Publisher | What it is | Status | Date seen |
|---|---|---|---|---|---|
| 1 | support.google.com/youtube/answer/14328491 | YouTube Help | Disclosing altered/synthetic content | EXTRACT | 2026-11-27 |
| 2 | support.google.com/youtube/answer/15447836 | YouTube Help | "How this content was made" labels | EXTRACT | 2026-11-27 |
| 3 | support.google.com/youtube/answer/15424877 | YouTube Help | Three-minute Shorts | EXTRACT | 2026-11-27 |
| 4 | support.google.com/youtube/answer/2801973 | YouTube Help | Spam, deceptive practices, scams policy | EXTRACT | 2026-11-27 |
| 5 | support.google.com/youtube/answer/12948449 | YouTube Help | Description guidance (page truncated; only description section seen) | EXTRACT (partial) | 2026-11-27 |
| 6 | support.google.com/youtube/answer/146402 | YouTube Help | Tags | EXTRACT | 2026-11-27 |
| 7 | support.google.com/youtube/answer/9884579 | YouTube Help | Video chapters | EXTRACT | 2026-11-27 |
| 8 | support.google.com/youtube/answer/154235 | YouTube Help | Paid promotion / branded content disclosure | EXTRACT | 2026-11-27 |
| 9 | support.google.com/youtube/answer/13486873 | YouTube Help | Shorts music eligibility | EXTRACT | 2026-11-27 |
| 10 | support.google.com/youtube/answer/3376882 | YouTube Help | Audio Library use and attribution | EXTRACT | 2026-11-27 |
| 11 | about.fb.com/news/2024/04/metas-approach-to-labeling-ai-generated-content-and-manipulated-media/ | Meta newsroom | Meta AI labeling approach (2024, with later updates) | EXTRACT | 2026-11-27 |
| 12 | creators.instagram.com/blog/ai-generated-profile-label | Instagram | AI-generated profile label, dated 31 Aug 2026 | EXTRACT | 2026-11-27 |
| 13 | creators.instagram.com/faq | Instagram | Creator FAQ (reach, length, hashtags) | EXTRACT | 2026-11-27 |
| 14 | about.instagram.com/features/reels | Instagram | Reels feature page | EXTRACT | 2026-11-27 |
| 15 | help.instagram.com/761121959519495 | Instagram Help | AI label for content | FETCH FAILED; SNIPPET ONLY | 2026-11-27 |
| 16 | help.instagram.com/1038071743007909 | Instagram Help | Reels resolution/size | FETCH FAILED; SNIPPET ONLY | 2026-11-27 |
| 17 | support.tiktok.com/en/using-tiktok/creating-videos/ai-generated-content | TikTok Support | About AI-generated content | 403; SNIPPET ONLY | 2026-11-27 |
| 18 | developers.tiktok.com (media transfer guide); tiktok.com/creators creator-portal page | TikTok | Upload limits (API; creator academy) | 403; SNIPPET ONLY | 2026-11-27 |
| 19 | ads.tiktok.com/help/article?aid=10005905 | TikTok Ads Help | Commercial Music Library | 403; SNIPPET ONLY | 2026-11-27 |
| 20 | help.instagram.com/ipad-app/402084904469945 | Instagram Help | Music library, Sound Collection | FETCH FAILED; SNIPPET ONLY | 2026-11-27 |
| 21 | copyright.gov/fair-use/ | US Copyright Office | Fair use index/basics | EXTRACT | 2026-11-27 |
| 22 | copyright.gov/help/faq/faq-fairuse.html | US Copyright Office | Fair use FAQ | EXTRACT | 2026-11-27 |
| 23 | copyright.gov/newsnet/2025/1060.html | US Copyright Office | AI report Part 2 (29 Jan 2025) | EXTRACT | 2026-11-27 |
| 24 | wiki.creativecommons.org/Best_practices_for_attribution | Creative Commons | TASL attribution practice | EXTRACT | 2026-11-27 |
| 25 | ftc.gov/business-guidance/resources/disclosures-101-social-media-influencers | FTC | Influencer disclosure brochure (Nov 2019) | EXTRACT | 2026-11-27 |
| 26 | ftc.gov/business-guidance/resources/ftcs-endorsement-guides-what-people-are-asking | FTC | Endorsement Guides Q&A (first ~92% read) | EXTRACT | 2026-11-27 |
| 27 | openai.com/brand/ | OpenAI | Third-party brand guidelines (one vendor, as an example) | EXTRACT | 2026-11-27 |
| 28 | anthropic.com/engineering/building-effective-agents | Anthropic | Workflows vs agents, evaluator-optimizer | EXTRACT | 2026-11-27 |
| 29 | anthropic.com/engineering/multi-agent-research-system | Anthropic | Subagent prompting, evals | EXTRACT | 2026-11-27 |
| 30 | anthropic.com/engineering/demystifying-evals-for-ai-agents | Anthropic | Agent evals | EXTRACT | 2026-11-27 |
| 31 | anthropic.com/engineering/writing-tools-for-agents | Anthropic | Tool/eval writing | EXTRACT | 2026-11-27 |
| 32 | platform.claude.com/docs/en/test-and-evaluate/develop-tests | Anthropic docs | Success criteria and evals (partial read) | EXTRACT (partial) | 2026-11-27 |
| 33 | platform.claude.com/docs/en/build-with-claude/prompt-engineering/overview | Anthropic docs | Prompt engineering overview (a pointer page) | EXTRACT | 2026-11-27 |
| 34 | arxiv.org/abs/2410.21819 | Academic | Self-preference bias in LLM judges | EXTRACT (abstract) | 2026-11-27 |
| 35 | arxiv.org/abs/2410.02736 | Academic | CALM: 12 judge biases | EXTRACT (abstract) | 2026-11-27 |
| 36 | arXiv 2611.05251, 2606.09500, 2610.30495, 2511.01650, 2603.25773 | Academic | Seeded-defect studies of LLM reviewers | SNIPPET ONLY | 2026-11-27 |
| 37 | code.claude.com/docs/en/sub-agents | Anthropic | Subagent docs | UNREACHABLE (socket closed x2) | 2026-11-27 |
| 38 | Search Engine Land, Vista Create, Socialblade, Hootsuite, Epidemic Sound, Soundstripe pages | Third-party | Hashtag cap, TikTok/IG music, TikTok AI | SECONDARY, SNIPPET ONLY | 2026-11-27 |

Tags used below: OFFICIAL-READ (extract of an official page), OFFICIAL-SNIPPET (official page, search snippet only), SECONDARY (third party or academic snippet).

## 2. Findings by topic

### Topic 1: AI/synthetic content disclosure

YouTube
- Must disclose realistic content that is meaningfully AI-generated or altered: making a real person appear to say or do something they did not, altering footage of a real event or place, generating a realistic scene that did not happen, and music that is the main focus of the video. [1] OFFICIAL-READ
- Need not disclose: clearly non-realistic or animated content, minor aesthetic edits (filters, blur, audio repair), generative AI used for scripts, outlines, titles, thumbnails, infographics or ideas, caption creation, upscaling/sharpening, and cloning your own voice for voiceover or dubs. [1] OFFICIAL-READ
- Where: set by the uploader in YouTube Studio at upload, under Attributes, "AI use", Yes or No. [1] OFFICIAL-READ. A search snippet quoted older wording ("Altered content" under Details), so menu names have changed; verify at time of use. [SECONDARY]
- YouTube may add a label itself for its own GenAI tools, valid C2PA metadata, or detected AI content; labels from those routes generally cannot be removed by the creator. Repeated non-disclosure can bring penalties, including Partner Program suspension. Disclosure alone does not limit reach or monetization. [1][2] OFFICIAL-READ
- Photorealistic or music cases may show the label in the player; other cases in the expanded description. [1] OFFICIAL-READ
- Synthetic voice or avatar: the page lists cloning your own voice as not needing disclosure, but a realistic voice or avatar depicting a real person saying things they did not say does need it. A fully synthetic narrator that is not a real person is not clearly addressed; treat as an open question (section 6). [1] inference.

Instagram / Meta
- Instagram's help page (snippet) says a label is expected for photorealistic video or realistic-sounding audio that was digitally created or altered, with a realistic AI voiceover as an example; a cartoon-style landscape is not. A "Made with AI" label is applied if Meta detects AI and the creator did not label. Penalties may apply for unlabeled required content. [15] OFFICIAL-SNIPPET
- Meta renamed "Made with AI" to "AI info" in July 2024 because minor edits were being labeled; labels trigger from industry-standard signals or self-disclosure; the April 2024 page does not itself describe a mandatory creator rule or penalties. [11] OFFICIAL-READ. The two official statements are not fully consistent; the help page (15) is the more current rule-setter, but I could not read it.
- Aug 2026: Instagram requires an "AI-generated profile" label for profiles featuring an AI-generated person, with reach limits for unlabeled ones; creators who only use AI as a tool need not label the profile. [12] OFFICIAL-READ
- Per-post label is set on the share screen (secondary guides call it an "Add AI label" toggle). [SECONDARY]

TikTok
- Requires labeling of AI content containing realistic images, audio or video; encourages (not requires) labeling for other significantly AI-edited content; creators use a toggle producing a "creator labeled as AI-generated" label; content from TikTok AI effects or with C2PA credentials is auto-labeled and the label cannot be removed. [17] OFFICIAL-SNIPPET. Hootsuite and TechCrunch snippets agree. [SECONDARY]
- Nov 2025: TikTok announced testing invisible watermarking. [SECONDARY]

Auto-generated captions: YouTube lists caption creation as not requiring disclosure. [1] OFFICIAL-READ. I found no official Instagram or TikTok statement that caption generation needs a label.

### Topic 2: YouTube metadata practice

- Descriptions: maximum 5,000 characters; only the first few lines show before "more", so lead with a description of the video; use a unique description per video; chapters, playlists and collaborator credits are encouraged; 1-2 main keywords in title and description. [5] OFFICIAL-READ
- Tags: minimal role in discovery; useful mainly for common misspellings; title, thumbnail and description matter more; adding excessive tags to the description violates the spam policy. No tag count or length limit is stated on that page. [6] OFFICIAL-READ
- Misleading metadata: the spam/deceptive policy prohibits titles, thumbnails, descriptions or imagery that maliciously mislead viewers about what the video delivers (e.g. promising a full match, showing a clip), plus scam and off-platform diversion links. Asking viewers to like or subscribe is allowed. Enforcement ranges from removal to strikes; three strikes in 90 days may end a channel. [4] OFFICIAL-READ
- Hashtags: the often-quoted "over 15 hashtags and all are ignored" rule and "first three show above the title" appear only in third-party sources; I did not find it on an official page. Do not hard-code. [SECONDARY]
- Chapters: at least three timestamps, ascending, first at 00:00, each chapter at least 10 seconds; manual chapters override automatic ones. [7] OFFICIAL-READ
- Pinned comment: help page exists (support.google.com/youtube/answer/6000964); only snippet seen, which says pinning a new comment replaces the old one. [SECONDARY/OFFICIAL-SNIPPET]
- Shorts: up to three minutes and square or vertical aspect ratio for classification; a wider ratio such as 16:9 stays long-form; standard channels: applies to uploads on or after 15 Oct 2024. [3] OFFICIAL-READ. Shorts over one minute with any active copyright claim are blocked. [3][9] OFFICIAL-READ. No official pixel ratio or resolution was read; "9:16, 1080x1920" is third-party advice.
- Title length: no official limit read. Do not state one.

### Topic 3: Instagram Reels and TikTok equivalents

- Reels aspect and quality: help page snippet says aspect ratio between 1.91:1 and 9:16, at least 30 fps, at least 720 px. [16] OFFICIAL-SNIPPET
- Reels length: the Reels feature page says you can record and edit up to 20 minutes, reels over 3 minutes will not be recommended to new audiences, while its intro says multi-clip up to 3 minutes (internally inconsistent). [14] OFFICIAL-READ. Creator FAQ: videos 3 minutes or less are recommended to unconnected audiences. [13] OFFICIAL-READ
- Reels cover: choose a frame from the clip or an image from the device; caption entered on the final share screen. [14] OFFICIAL-READ
- Hashtags: Instagram's FAQ gives no number; relevant hashtags help, irrelevant ones can reduce distribution. [13] OFFICIAL-READ. Caption length limit: not read on any official page.
- TikTok length: API docs snippet says all creators can post 3-minute videos, some 5 or 10; the creator portal snippet (old) claimed up to 60 minutes via desktop Studio. Limits vary by account, tool and region. [18] OFFICIAL-SNIPPET
- TikTok caption limit and hashtag cap: only third-party sources (2,200 characters via API; 4,000 in app claimed; hashtag cap conflicting). Not stated here as fact. [38] SECONDARY
- TikTok cover: not confirmed from an official page.

### Topic 4: Rights and credits

- Fair use: four factors (purpose and character, nature of the work, amount and substantiality, market effect); decided case by case; no safe percentage or word count; criticism and comment are listed purposes but do not guarantee fair use. [21][22] OFFICIAL-READ
- Attribution and fair use: the Office's pages do not say credit makes a use fair. Treat credit as courtesy, not protection. In doubt the Office advises getting permission. [22] OFFICIAL-READ
- Creative Commons: credit the title, author, source and license (TASL), linking source and license deed; title optional under 4.0; "Photo: Creative Commons" is a bad credit; note modifications ("cropped from original"); ND licenses do not allow adaptations and background music in a video is often treated as an adaptation; music credit should be in the description (and spoken, in audio-only contexts). [24] OFFICIAL-READ
- YouTube Audio Library: standard-license tracks need no attribution; CC tracks need a credit in the description, with copyable text from Studio; only Audio Library content is known to YouTube as copyright-safe, and YouTube takes no responsibility for "royalty-free" music from elsewhere. [10] OFFICIAL-READ
- Shorts music: Shorts-library tracks lower claim risk (up to 90 seconds of music in a 3-minute Short depending on song); outside music depends on rights-holder agreements; Shorts library tracks cannot be used in long-form (snippet). [3][9] OFFICIAL-READ; [SECONDARY]
- Instagram music: library is for personal, non-commercial use and some business accounts lack it; Meta's Sound Collection is royalty-free for commercial use within Meta products. [20] OFFICIAL-SNIPPET. Sources agree it should not be reused on other platforms. [SECONDARY]
- TikTok music: businesses cannot use the general library for commercial use and are steered to the Commercial Music Library; details of personal accounts and branded posts are conflicting in secondary sources. [19] OFFICIAL-SNIPPET; [SECONDARY]
- AI-generated assets: the Copyright Office (29 Jan 2025) says prompts alone do not make a user the author; human contribution such as arrangement, modification or inclusion in a larger human-made work can support protection; using AI as a tool does not bar protection. [23] OFFICIAL-READ. Consequence: the channel may not own the copyright in a raw AI image or music clip. Whether you may use outputs commercially is set by each tool's terms; I did not research specific tools, so the pipeline should require a human to record the tool, plan tier and date of the terms check.
- Logos, UI, screen recordings: I found no single official page that blesses showing a product's UI or logo in commentary. Fair use is the US framework (above); the trademark side is governed by each company's own brand page. The one vendor page read (OpenAI) forbids implying endorsement or sponsorship, modifying the logo, using it more prominently than your own marks, or putting it on merchandise; it permits naming a model accurately. [27] OFFICIAL-READ for that vendor only. Other vendors will differ.
- Quoting AI outputs: outputs of a tool may be uncopyrightable (see [23]) but the tool's terms may restrict use; no authoritative source read on quoting outputs specifically. Treat as a verify-per-tool item.

### Topic 5: Careful producer pre-upload practice

- FTC: disclose any material connection (payment, free or discounted product, family/employment ties) when viewers would not expect it; clear and conspicuous, near the endorsement; in video, put it in the video itself (audio and visual), not only in the description; "#ad" or "Ad:" at the start generally works, vague tags alone may not; hashtags do not substitute for clear wording; a platform tool does not guarantee compliance; the influencer is responsible, as are brands. [25][26] OFFICIAL-READ
- Affiliate links: disclose the commission relationship near the link; "affiliate link" or "buy now" alone is not adequate; for YouTube reviews disclose both in the video and near description links. [26] OFFICIAL-READ
- YouTube paid promotion: the creator must tick the paid promotion option (under Show more; "Yes, my video includes branded content"), which adds a label at the video start; the creator remains responsible for legal compliance; the page does not mention affiliate links. [8] OFFICIAL-READ
- Final version identification, checksum, scheduling not automated, credits present, claims-match-video, thumbnail honesty: no official platform page prescribes a checksum or version procedure. The metadata policy [4] supports "claims must match the video". The rest is professional practice that I derived, not sourced (marked inference in section 3).

### Topic 6: Multi-agent and LLM-pipeline design

- Anthropic: start with the simplest workable design; evaluator-optimizer works when criteria are clear and feedback measurably helps; parallel "voting" runs several reviewers for confidence; separate evaluators can each score one aspect. [28] OFFICIAL-READ
- Subagent prompts: each needs an objective, output format, tool and source guidance, and clear task boundaries; vague briefs caused duplicated work and gaps; effort should be scaled to the task. [29] OFFICIAL-READ
- Evals: start small (about 20 real queries was enough early), judge outcomes not exact paths, use rubrics and a single structured judge call, and test manually because humans spot failures LLM judges miss. [29] OFFICIAL-READ. Also: grade each dimension with a separate judge, give judges an "Unknown" escape, validate model graders against humans, include cases where a behavior should and should not occur, isolate trials, read transcripts, separate capability from regression evals. [30] OFFICIAL-READ. Make tasks unambiguous: two experts should reach the same verdict. [30] OFFICIAL-READ
- Docs: define success criteria and test empirically before prompt tuning; include edge cases in evals; it is generally best to grade with a different model than the one that produced the output. [32][33] OFFICIAL-READ
- Judge biases: self-preference is rooted in familiarity (lower perplexity) rather than only authorship [34] OFFICIAL-READ (abstract); a study quantifies 12 biases and says biases persist in specific tasks [35] OFFICIAL-READ (abstract). Position and verbosity bias are widely reported; sycophancy is the weakest-supported of the four. [SECONDARY]
- Seeded-defect results (preliminary, snippet only): one study planted 65 defects and a reviewer also rejected 40 of 69 clean controls; a single-prompt LLM reviewer found 11 of 27 injected defects where deterministic gates found all 27; judges found about 62% of 553 seeded faults where a checker found all; a position paper argues generator and reviewer share blind spots without an external spec. [36] SNIPPET ONLY. Direction is consistent: deterministic checks beat LLM review for checkable facts; LLM review is weakest on conceptual defects; always include clean controls to measure false alarms.
- Why a reviewer should not see the producer's reasoning: no Anthropic page read states this directly. It follows from the shared-blind-spot finding and from anchoring: a reviewer who reads the producer's rationale inherits its framing. Mark as design inference. [36][34]
- code.claude.com subagent docs: unreachable [37]. Claims about subagent definition fields are not made here.

## 3. How a careful human decides: IF/THEN rules

### For export-packager (rules marked [I] are inference from sources plus professional practice, not a platform rule)

1. IF any realistic synthetic video, audio or image of a real person or real event appears THEN prepare a "disclosure: YES" note for the human to set in YouTube Studio, the Instagram share screen, and the TikTok toggle. [1][15][17]
2. IF the only AI use is script, outline, title, thumbnail, captions or audio repair THEN note "YouTube disclosure not required" but list the AI uses for the record; do not decide for the human. [1]
3. IF the video contains a synthetic narrator or avatar THEN flag it as "disclosure question for human" on all three platforms rather than guessing. [1][12][I]
4. IF AI-generated music is the main focus THEN disclosure YES on YouTube. [1]
5. IF the output file or any asset carries C2PA metadata THEN warn that platforms may auto-label and the label cannot be removed. [1][17]
6. IF the video is under 3 minutes and square or vertical THEN expect YouTube to classify it as a Short; IF it must stay long-form THEN require a wider ratio and say so. [3]
7. IF a Short is over 1 minute THEN warn that any copyright claim blocks it and require music provenance proof. [3][9]
8. IF description text is written THEN keep within 5,000 characters, make the first lines self-contained, and write no keyword lists. [5][4]
9. IF tags are proposed THEN limit to misspellings and name variants; do not stuff. [6][4]
10. IF chapters are proposed THEN require 00:00 first, at least three, ascending, each at least 10 seconds. [7]
11. IF the title or thumbnail makes a claim ("leaked", "beats", "free") THEN require a timestamp in the video where the claim is shown or remove the claim. [4][I]
12. IF a number such as a platform limit is needed THEN output it as "verify at time of use" with the page URL, unless it was read this session on the official page. [I]
13. IF any music is used THEN require a record of track, source, license and, for CC, a ready TASL credit line in the description. [10][24]
14. IF an image, clip or screenshot of someone else's work is used THEN require source, owner and the basis (own, licensed, CC with license, or fair-use judgment by the human). Do not label anything "safe". [21][22]
15. IF CC material is used THEN reject if the license is ND and the use is an adaptation; otherwise write TASL and note modifications. [24]
16. IF AI-generated images or music are used THEN require the tool name, plan tier and terms-check date from the human; do not assert ownership. [23][I]
17. IF a product logo or UI is shown THEN confirm the framing is commentary, the logo is unaltered, nothing implies endorsement, and the vendor's brand page was checked by the human. [27][I]
18. IF any sponsor, free product, affiliate link or brand tie exists THEN require a spoken and on-screen disclosure in the video, a clear note near the link, and the platform's paid-promotion setting; do not rely on the toggle alone. [8][25][26]
19. IF music comes from a platform library THEN note it may be unavailable for commercial or branded posts and must not be assumed portable across platforms. [20][19][10]
20. IF the final file is chosen THEN record file name, hash, duration and resolution in the package, and require the human to confirm the uploaded file matches. [I]
21. IF the package references an earlier draft THEN stop and ask which version is final; never pick by modification time. [I]
22. IF anything is unverified THEN list it under "open items" rather than filling it in. [I]

### For reviewer-agent design

1. IF a reviewer is created THEN give it the artifact, the rubric and the source facts, not the producer's rationale or self-assessment. [34][I]
2. IF the reviewer is an LLM THEN prefer a different model or at least a fresh context from the producer. [32][34]
3. IF a fact can be checked by code (duration, ratio, character counts, chapter format, file hash, presence of credit line) THEN use a script and keep the LLM for judgment items. [36] SNIPPET ONLY
4. IF judging several dimensions THEN use one judge per dimension with a structured rubric. [30]
5. IF information is missing THEN the reviewer must be allowed to answer "Unknown" and the output must treat Unknown as not passed. [30]
6. IF the reviewer outputs a score THEN require a quoted piece of evidence per finding, to counter verbosity and assertiveness bias. [35][I]
7. IF testing a reviewer THEN plant known defects (a wrong disclosure, a missing credit, a claim not shown in the video, a stale version, an altered logo, a 61-second Short with outside music) and record catch rate. [36]
8. IF testing a reviewer THEN include clean controls and report the false-alarm rate. [30][36]
9. IF a defect set is built THEN make each case unambiguous: two experts would agree; hold some cases back so the prompt is not tuned to them. [30][31]
10. IF the test fails THEN read the transcripts before changing the prompt. [30]
11. IF the reviewer prompt is written THEN state the objective, the output format, the boundaries (what not to review) and the source standards, and explain why each rule exists. [29]
12. IF a reviewer approves THEN do not let the producer see and rebut the verdict before a human does. [I]
13. IF capability tests saturate THEN move them into a regression set and add harder planted defects. [30]

## 4. Facts that go stale quickly: mark "verify at time of use"

- Exact YouTube Studio menu names and label wording ("AI use", "Altered content", "Yes, my video includes branded content"). [1][8]
- Which AI uses require disclosure on each platform (rules are being revised; Instagram added a profile-level rule in Aug 2026). [12]
- Shorts maximum length, ratio rule and classification dates (changed 15 Oct 2024; 8 Dec 2025 for artist channels). [3]
- Instagram Reels length (3 vs 20 minutes recording; 3 minutes recommended) and technical specs. [13][14][16]
- TikTok video length (3, 5, 10, 60 minutes in different sources), caption length and hashtag caps. [18][38]
- YouTube hashtag cap (15 is secondary only) and tag guidance. [38]
- Music library rules on each platform, Shorts music availability and Content ID behavior. [9][19][20]
- Any AI tool's terms for commercial use and ownership of outputs. [23]
- Vendor brand guidelines. [27]
- Copyright Office AI report parts and case law on fair use and AI training. [23]
- FTC guidance (the brochure is from 2019; the Q&A page is the fuller reference). [25][26]
- Instagram label name ("Made with AI" vs "AI info"). [11][15]

## 5. What must stay a human gate

- Setting the AI-disclosure toggle on each platform; the human knows how each asset was made.
- Paid-promotion setting and the legal judgment of whether a connection exists (FTC and platform say the creator is responsible). [8][25]
- Any fair-use call; only a court decides, and the Copyright Office will not advise individuals. [21][22]
- Confirming music and image licenses against current terms.
- Choosing the final file and confirming the uploaded file matches it.
- The act of uploading and scheduling.
- Final approval of title and thumbnail honesty.
- Account-level matters (AI-generated profile label, appeals, strikes).
- Any statement about a real person or company that could be defamatory or misleading.
- Acceptance of platform terms and prompts.

## 6. Open questions and things not confirmed

- Official Instagram and TikTok help pages for AI labels, music and specs could not be fetched; those facts are SNIPPET ONLY. TikTok support, newsroom, developer and creator portal all returned 403.
- Whether a fully synthetic (non-real) narrator or avatar needs a label on YouTube, Instagram or TikTok. No page read addresses it directly.
- Whether Instagram makes labeling mandatory in the same way as YouTube for non-photorealistic content; Meta's 2024 page and the help snippet differ.
- Official YouTube hashtag count rule; title length limit; thumbnail size limits (not read).
- Official TikTok caption length, hashtag cap, cover guidance, and personal-account music limits.
- Official Instagram caption length limit.
- Fair-use status of screen recordings of AI products and quoted AI outputs; terms of specific AI tools; no source on cross-platform music portability beyond secondary snippets.
- No official source for checksum or version-control practice; those rules are inference.
- Anthropic's claude code subagent docs unreachable; no Anthropic page read states "reviewer should not see producer reasoning"; that is design inference from the biases and blind-spot sources.
- The seeded-defect studies are preliminary snippets that I did not open; the numbers are indicative only.
- The pages for a few older URLs (YouTube description page 12948449) were truncated, so title and thumbnail guidance on that page was not seen.
