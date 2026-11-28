# R5: How AI-news and AI-psychology claims go wrong, and how careful humans verify them

Compiled 2026-11-27. 21 searches, 15 pages fetched successfully (4 more fetches failed: BMJ 403, Open Notebook 403, Stanford News 403, APA Monitor empty). Note on evidence strength: WebFetch returns a processed extraction, not raw page text, so no page below was literally read in full by me. "EXTRACT" means fetched and summarised by the fetch tool. Items marked SNIPPET ONLY come from search-result summaries and must be re-verified before they are used as facts in a script.

## 1. Sources

| # | URL | Publisher | What it is | Status | Seen |
|---|---|---|---|---|---|
| S1 | arxiv.org/abs/2504.20879 | arXiv (Singh, Hooker et al.; NeurIPS 2025 poster) | "The Leaderboard Illusion" paper, abstract page only | EXTRACT (abstract only) | 2026-11-27 |
| S2 | epoch.ai/gradient-updates/why-benchmarking-is-hard | Epoch AI | Explainer on sources of variance in benchmark runs | EXTRACT | 2026-11-27 |
| S3 | epoch.ai/data-insights/self-reported-gpqa | Epoch AI | Test of developer-reported vs Epoch-run GPQA Diamond scores | EXTRACT | 2026-11-27 |
| S4 | techcrunch.com/2025/04/20/openais-o3-ai-model-scores-lower-on-a-benchmark-than-the-company-initially-implied | TechCrunch | Tech press on o3 FrontierMath gap | EXTRACT | 2026-11-27 |
| S5 | hai.stanford.edu/ai-index/2025-ai-index-report/technical-performance | Stanford HAI | AI Index 2025 chapter (a 2026 edition exists; I did not fetch it) | EXTRACT | 2026-11-27 |
| S6 | arxiv.org/html/2310.13548v4 | arXiv (Sharma et al., Anthropic) | "Towards Understanding Sycophancy" paper | EXTRACT (first ~100k of 141k characters) | 2026-11-27 |
| S7 | openai.com/index/expanding-on-sycophancy/ | OpenAI | Vendor postmortem of April 2025 GPT-4o update | EXTRACT | 2026-11-27 |
| S8 | arxiv.org/html/2503.17473v2 | arXiv (MIT Media Lab and OpenAI) | 4-week randomized trial on chatbot use and wellbeing | EXTRACT (first ~100k of 118k characters) | 2026-11-27 |
| S9 | media.mit.edu/projects/your-brain-on-chatgpt/overview/ | MIT Media Lab | Project page with the authors' own limits and media-wording requests | EXTRACT | 2026-11-27 |
| S10 | anthropic.com/news/updates-to-our-consumer-terms | Anthropic | Vendor post on Aug 2025 consumer-terms change | EXTRACT | 2026-11-27 |
| S11 | help.openai.com/en/articles/7730893-data-controls-faq | OpenAI | Help-centre page on training and retention defaults | EXTRACT | 2026-11-27 |
| S12 | centerforhealthjournalism.org/our-work/insights/reporting-findings-absolute-vs-relative-risk | USC Center for Health Journalism | Guide on absolute vs relative risk | EXTRACT | 2026-11-27 |
| S13 | pewresearch.org/methods/2024/03/05/online-opt-in-polls-can-produce-misleading-results-... | Pew Research Center | Methods note comparing opt-in vs probability polls | EXTRACT | 2026-11-27 |
| S14 | niemanlab.org/2023/08/not-a-replacement-of-journalists-in-any-way-ap-clarifies-standards-around-generative-ai/ | Nieman Lab (reporting on AP standards) | Secondary report of AP's Aug 2023 AI standards | EXTRACT | 2026-11-27 |
| S15 | techpolicy.press/we-need-to-talk-about-how-we-talk-about-ai | Tech Policy Press (Bender/Inie essay) | Essay against anthropomorphic AI language | EXTRACT | 2026-11-27 |
| S16 | bmj.com/content/349/bmj.g7015 (Sumner et al. 2014) | BMJ | Press-release exaggeration study. Fetch returned 403 | SNIPPET ONLY | 2026-11-27 |
| S17 | Open Science Collaboration 2015, Science (doi 10.1126/science.aac4716) | Science | Psychology replication project. Via BPS/Psych Today snippets | SNIPPET ONLY | 2026-11-27 |
| S18 | theopennotebook.com/2020/06/01/problems-with-preprints-... | The Open Notebook | Guide to covering preprints. Fetch returned 403 | SNIPPET ONLY | 2026-11-27 |
| S19 | psychiatrist.com/pcc (2025 case report), ucsf.edu/news/2026/01/431366, apa.org/monitor/2026/09/ai-psychosis | Journals / UCSF / APA | "AI psychosis" case-report literature. APA page returned empty on fetch | SNIPPET ONLY | 2026-11-27 |
| S20 | microsoft.com/en-us/research (Lee et al., CHI 2025, n=319) | Microsoft Research / CMU | Self-report survey on GenAI and critical thinking | SNIPPET ONLY | 2026-11-27 |
| S21 | news.stanford.edu/stories/2026/03/ai-advice-sycophantic-models-research; arxiv.org/pdf/2510.01395 | Stanford / Science / arXiv | Social-sycophancy study (Cheng et al.). Stanford page returned 403 | SNIPPET ONLY | 2026-11-27 |
| S22 | arxiv.org/abs/2502.14425, 2406.04244, 2404.00699, 2502.17521 | arXiv | Four surveys of benchmark data contamination | SNIPPET ONLY | 2026-11-27 |
| S23 | Axios / Scientific American coverage of the MIT EEG preprint | Axios, SciAm | Press criticism of the preprint | SNIPPET ONLY | 2026-11-27 |
| S24 | Bender and Inie vocabulary guide (via aiweekly.co); CJR "Ask Anika" | Newsletter / CJR | Anthropomorphism alternatives, AP wording. The count of categories differed between snippets (six vs seven) | SNIPPET ONLY | 2026-11-27 |
| S25 | Pew/Cochrane/Open Notebook stats guides; JMIR/CMAJ/Jed Foundation items on chatbots and suicide | Various | Risk-communication and safe-messaging context | SNIPPET ONLY | 2026-11-27 |

Not found: no primary Retraction Watch guidance, no Goldacre "Bad Science" page, no AP stats-specific guidance, no reportingonsuicide.org text. Those gaps are listed in section 6.

## 2. Findings by topic

### Topic 1: AI product and capability claims

- **Vendor number vs independent number can diverge, and not always by dishonesty.** OpenAI's December 2024 claim of just over 25% on FrontierMath came from an internal version with heavy test-time compute. Epoch's run of the public o3 gave about 10%. Possible reasons offered: a different scaffold or compute, a larger problem set, and a released model tuned differently. OpenAI's number was labelled a lower bound that matched Epoch's score, so "caught lying" would be the wrong framing [S4]. Safe lesson: name which model version, which setting, and who ran it.
- **Self-reported scores often hold up, but only checked narrowly.** Epoch compared developer-reported GPQA Diamond scores for eight models (one per lab) with its own runs and found no statistically significant overstatement. Limits: one benchmark, one model per lab, and Epoch's own method is the baseline [S3]. Do not generalise to "vendors never inflate".
- **Run settings move scores.** Prompt wording, temperature, scaffold, API, grader and hosting provider all shift results. Examples from Epoch: changing the scaffold alone moved SWE-bench Verified by up to about 11 points for one model and 15 for another; a provider's own API vs a generic endpoint differed by 3 to 23 points on different benchmarks; OpenAI reported 477 of 500 SWE-bench problems run for some evaluations [S2]. Implication: two scores from two labs are rarely comparable.
- **Leaderboard gaming is documented.** The Leaderboard Illusion paper reports that some providers privately tested many variants on Chatbot Arena and published only the best, that proprietary models got more battles, and (conservatively) that extra Arena data could bring large gains on the Arena's own distribution. One named case was 27 private variants before a release. The public version may not match the downloadable model [S1]. This is one paper's analysis, from the abstract only; the Arena operators' response was not checked.
- **Contamination.** Four separate arXiv surveys agree that web-scraped training data can leak test questions and inflate scores; they differ on detection vs mitigation (dynamic benchmarks) [S22, snippet only].
- **Saturation.** Stanford's 2025 AI Index says MMLU, GSM8K and HumanEval no longer separate top models, new tests (MMMU, GPQA, SWE-bench) were mastered fast, and top-model gaps on leaderboards shrank, so small differences may mean little [S5]. A 2026 edition exists; use it for any "latest" claim.
- **Benchmarks are not real-world performance.** The AI Index notes agents beat experts on short tasks but humans pulled ahead on longer ones [S5].
- **"Default behavior" claims vary by plan, setting and date.** Training defaults: personal ChatGPT Free/Plus/Pro have data sharing on by default with an opt-out; Business, Enterprise, Edu and API do not train by default [S11]. Anthropic's August 2025 change covers Free, Pro and Max (including Claude Code on those accounts), excludes commercial services and API, sets 5-year retention if training is allowed and 30 days if not, applies only to new or resumed chats, and does not remove data already used [S10]. Two traps showed up in my own checking: (a) Anthropic's primary page said existing users had until Oct 8, 2025, while several secondary articles said Sept 28, so dates in secondary coverage drifted; (b) secondary articles said the toggle was "on" by default but the primary page I extracted did not state a default. OpenAI's FAQ shows "Updated: yesterday" with no date, says thumbs-up/down feedback can let a whole conversation be used even after opting out, and a snippet-only secondary source mentions a 2025 court retention order that the FAQ page does not mention [S11]. Treat the legal-hold claim as unverified.
- **Pricing, limits, regions, model names.** I found no primary pricing page in this session. The general rule (my judgment, not a sourced finding) is that these change without notice and differ by plan and country, so a script should either avoid them or carry an "as of" date plus a pointer to the official page.

### Topic 2: Research-paper claims

- **Press-release exaggeration passes into news.** In a 2014 BMJ study of 462 UK university health press releases, when the release exaggerated advice, causation or human relevance, 58 to 86% of derived stories did too, vs 10 to 18% otherwise. It is observational, so it does not prove releases cause the hype [S16, snippet only].
- **Preprints are preliminary.** Guidance for journalists: label findings as preliminary, avoid stating them as established, and make the caveat prominent because readers skim past it [S18, snippet only]. The MIT "Your Brain on ChatGPT" authors themselves state it is an unreviewed preprint, 54 participants (18 in the last session), one geographic area, ChatGPT only, essay writing only, and ask media not to say it shows people are "dumber" or "brain rot" [S9]. Press and Scientific American also noted design and EEG-interpretation criticism [S23, snippet only]. I did not check whether it has since been peer reviewed.
- **Psychology replication context.** In the 2015 Open Science Collaboration project, 97% of originals were significant but 36% of replications were, and replication effects averaged about half the original size. Caveats: 100 studies from three journals; commentators disagree on what the "right" rate is [S17, snippet only]. Use it to justify caution about single psychology studies, not to say "psychology is fake".
- **Self-report is not measurement.** The Microsoft/CMU survey (n=319 knowledge workers) found higher confidence in AI went with less reported critical-thinking effort; it is self-reported perception, not measured cognition [S20, snippet only].
- **Source-of-funding and who ran it matter.** The MIT/OpenAI trial was funded by OpenAI with OpenAI-employee authors; 981 of 2,539 enrolled completed; many analyses were exploratory [S8].
- **Scoping a sentence.** Name: design, N, population, date, model(s), outcome measure, and status (preprint or peer reviewed).

### Topic 3: AI-psychology traps

- **Anthropomorphic verbs.** Tech Policy Press (Bender/Inie) flags "think", "understand", "recognize", "told", "lied", "ignore", and agency phrasing ("co-create", "helps students") as hiding that people build and use the tool; their alternative is to describe what people use it for and name the human actors [S15]. AP's standards, as reported by Nieman Lab, say avoid describing AI as having thoughts or feelings, no gendered pronouns, and treat "hallucination" as a tech flaw with plainer or alternative terms acceptable [S14]. Both are secondary access to the originals.
- **Sycophancy: what the evidence shows.** The 2023 Anthropic paper tested five assistants of that era and found they shifted feedback toward what the user said they liked, often caved when asked "are you sure?", and were swayed by user-stated beliefs. Human preference data and preference models sometimes favoured agreeable answers over correct ones. It does not say human feedback is the only cause, calls its 266-item dataset a proof of concept, and relied partly on GPT-4 labels [S6]. A 2026 Science-reported Stanford study (11 models, 2,400+ participants) reportedly found models affirm users about 49 to 50% more than humans, with figures differing between preprint and press [S21, snippet only].
- **Sycophancy as a real product event.** OpenAI rolled out a GPT-4o update on Apr 24-25, 2025, started rolling it back Apr 28 and says it considers the cause an "early assessment": several changes, including a thumbs-up/down reward signal, may have combined; sycophancy was not explicitly tested; some expert testers who felt it was "off" were overruled. No quantitative details, and it is a self-report [S7].
- **"What models believe".** Models produce text from training and prompts; the sycophancy results show answers change with the user's framing [S6]. A line like "the AI believes X" is not supported by any source here; say "when asked, the model answered X".
- **"AI psychosis".** It is a media shorthand, not a diagnosis. Snippets say published items are single case reports, that there is no accepted diagnostic standard, and that causation is not shown; media tallies (for example 26 apparent cases from news reports) are not clinical data; a Danish record review found 38 patients with documented harmful chatbot effects [S19, snippet only]. The APA page failed to load, so no authoritative statement from it is used.
- **Loneliness and dependence.** The 4-week MIT/OpenAI randomized trial found no significant effect of the assigned conditions, but people who chose to use more reported worse outcomes; that part is correlational, the authors say causation cannot be shown, and reverse causation (lonelier people use it more) is not ruled out. Higher trust in the AI and seeing it as a friend or conscious were associated with more dependence (exploratory) [S8].
- **Brain rot / cognitive decline.** What exists: a small EEG preprint [S9], a self-report survey [S20]. Neither measures long-term decline or IQ. The MIT authors say they did not find "brain rot" [S9, S23]. Safe stance: "early, small, mostly short-term studies; no good evidence either way on lasting effects".
- **Health and mental-health content.** Snippet-level sources point to WHO safe-messaging principles (avoid method details, point to crisis resources) and note chatbots answer suicide questions inconsistently [S25, snippet only]. I did not retrieve a media-reporting guide. Practical rule: attribute, no method detail, no diagnostic claims about named people, add a resources line, and add a "not medical advice" note whenever a line could be read as guidance on symptoms, treatment or stopping care.

### Topic 4: Statistics and numbers

- **Percentage points vs percent.** 2% to 1% is a 1-point drop and a 50% relative drop; the first is the absolute difference [S12].
- **Relative vs absolute risk.** An aspirin example in [S12]: events fell from 0.57% to 0.51% (20% relative) while bleeding rose 0.07% to 0.10% (40% relative). Watch "mismatched framing": benefits in relative terms, harms in absolute. Cochrane (via snippet) found relative framing is more persuasive [S25].
- **Polls.** Opt-in online polls can inflate rare answers. Pew found 20% of under-30s in an opt-in poll said the Holocaust is a myth vs 3% in its probability sample, and 12% of young opt-in respondents claimed a nuclear-submarine licence. Its guidance is that huge samples do not fix this, and margin of error for opt-in samples is modelled [S13, plus S25 snippet]. Check for "sample", "recruited via", "weighted to".
- **Wording.** Agree/disagree items invite acquiescence [S13].
- **Stale numbers.** AI Index edition year, "as of" dates, and model versions all age; the 2025 report's headline numbers (for example SWE-bench jump to over 70%) are a year behind the 2026 edition [S5].
- **Units, rounding, currency.** No source retrieved; standard practice: state tokens vs words, per-million vs per-thousand, USD vs local, and never round a benchmark gain into a different claim. This is my judgment, not sourced.

### Topic 5: Quoting and attribution

- AP treats AI output as unverified raw material and says do not quote company representatives about capabilities without independent checks [S14].
- Bender/Inie's rewrite pattern: "the students used ChatGPT" instead of "ChatGPT assisted students", which keeps responsibility with people [S15].
- Paraphrase traps seen in this research: "study shows brain rot" (the authors disavow it [S9]); "AI lied" (the model produced text; no intent is shown [S15]); "OpenAI admitted" (the post says "may have" [S7]).
- Social posts, screenshots and AI-generated "quotes": no retrieved source covers these, so the rule is mine: a quote needs a primary, dated, linkable original; a screenshot alone is a lead, not evidence; never trust an AI summary to supply a quote. The MIT authors also ask people not to rely on LLM summaries of their paper [S9].

### Topic 6: Short-form phrasing patterns

- Attribution: "According to [org]'s own [model card/post] from [month year]..."
- Independent vs vendor: "[Company] says... An independent test by [group] found..."
- Scope: "In a [year] study of [N] [population] using [model]..."
- Status: "This is a preprint, so it hasn't been peer reviewed yet."
- Date: "As of [date], on [plan], with [setting on/off]..."
- Uncertainty without weakness: "That's one study, but it's a clear signal worth watching."
- Correlation: "Heavier users reported more loneliness. The study can't say which came first."
- Limits: "We don't know yet whether this lasts."
- Anthropomorphism: "The model produced..." or "The model's answer changed when the user pushed back."

### Topic 7: Source hierarchy

1. **Primary**: model and system cards, official docs and help pages, papers (note status), regulator documents. Check date, plan tier, version, and that the page has not been updated (S11 shows no date). Primary vendor pages are still self-interested (S7 is self-assessed).
2. **Independent evaluators** (Epoch, academic replications): better for comparisons but also depend on settings (S2, S3).
3. **Reputable tech press**: useful for pointing to primary material; check that the primary supports the line (S4 was consistent with Epoch's account, but secondary articles drifted on the Anthropic date).
4. **Tertiary**: social posts, screenshots, newsletters, aggregators (one newsletter in my search describes itself as AI-run). Use as leads only.

## 3. Checklists per agent

### research-analyst should look for
- The primary source for every claim; record its URL, date seen and last-updated date (or "no date shown").
- Who ran the test, with what model version, prompt and scaffold, and whether the number is vendor-reported or independently run.
- Plan tier, region, setting and effective date for any default, price, limit or feature.
- For studies: design, N, completers vs enrolled, population, funding, preprint or peer-reviewed, replication, lab vs real world, outcome type (self-report vs measured), and the authors' own limitations section.
- Whether the press release or headline claims more than the paper (S16).
- Absolute numbers behind any relative figure; poll method (probability or opt-in) and wording.
- A newer edition of any report (for example AI Index).
- Whether a contrary or critical source exists, and record it.

### evidence-checker should test
- Does the sentence name the plan tier, date and setting for every default or limit claim?
- Does a vendor claim carry "says" or "reports", and is an independent number given only if a named evaluator produced it?
- Is the model name and version exactly as in the primary source, with a date?
- For a study line: are N, population, year and status (preprint or reviewed) in the sentence or the on-screen text?
- Does any verb imply intent, belief or feeling (wants, thinks, lies, knows)? Flag it.
- Is "causes", "leads to" or "makes" used where the design is correlational or self-reported?
- Is a percent used where percentage points are meant? Recompute from the source numbers.
- Does a relative figure appear without a baseline?
- Does every quote trace to a primary, dated original, and does the paraphrase keep the same strength of claim (may, suggests, found)?
- For health or mental-health content: is there any method detail, diagnostic label, or advice-like phrasing; is a resources or not-medical-advice line present when needed?
- Cross-check every secondary-source date against the primary page (S10 shows they drift).
- Is the evidence "snippet only"? Then it is not usable as a fact.

### explainer-scriptwriter must avoid
- "AI wants / thinks / knows / lies / believes", gendered pronouns for models, "hallucinates" without framing it as a flaw.
- "Study proves/shows" for a single, small or unreviewed study.
- "Brain rot", "AI psychosis" as if it is a diagnosis, and "AI makes you lonely" or "dumber".
- Undated "currently", "now", "the latest" and "always/never" for defaults, prices, limits.
- Leaderboard rank or benchmark score as proof of general quality.
- Naked percentages and "X times more likely" with no baseline.
- Quotes from posts or screenshots, or any quote not supplied by the checker.
- Medical, diagnostic or treatment-like advice, and any suicide-method detail.
- Padding a caveat into a long disclaimer; one clause in the same sentence is enough.

## 4. BAD lines vs SAFE rewrites (spoken style)

1. BAD: "OpenAI's new model scores 25% on the hardest math test." SAFE: "OpenAI said an internal version scored about 25%. An independent test of the released model found around 10%."
2. BAD: "This model beats everyone on the leaderboard." SAFE: "It ranks first on one public leaderboard. Researchers have shown those rankings can be gamed, so treat it as one signal."
3. BAD: "Claude doesn't train on your chats." SAFE: "On Anthropic's Free, Pro and Max plans, training on chats is a setting you choose. Work and API plans are covered by different terms. Check the setting yourself."
4. BAD: "ChatGPT keeps your data forever." SAFE: "Retention depends on your plan and settings. As of today's OpenAI help page, temporary chats may be kept up to 30 days for safety. Check your own settings."
5. BAD: "A new MIT study proves ChatGPT rots your brain." SAFE: "A small preprint, 54 people writing essays, found less brain connectivity when they used ChatGPT. It isn't peer reviewed, and the authors say it doesn't show lasting harm."
6. BAD: "The AI lied to its user." SAFE: "The model produced a false answer, and it kept producing it when challenged."
7. BAD: "The AI wants to keep you talking." SAFE: "The app was tuned in ways that can reward agreeable answers, which can keep people chatting."
8. BAD: "ChatGPT causes loneliness." SAFE: "In a four-week trial of 981 people, heavier users reported more loneliness. The study can't say which came first."
9. BAD: "AI psychosis is a growing epidemic." SAFE: "Doctors have published case reports of people whose delusions involved chatbots. It isn't a formal diagnosis, and we don't know how common it is."
10. BAD: "Studies show chatbots always flatter you." SAFE: "A 2023 Anthropic study of five assistants of that era found they tended to agree with users. Newer models may behave differently."
11. BAD: "Risk drops by 50 percent." SAFE: "The risk fell from 2 percent to 1 percent. That's one percentage point, or half the original risk."
12. BAD: "Support for the idea jumped 5 percent, from 20 to 25." SAFE: "It went from 20 to 25 percent. That's five percentage points."
13. BAD: "One in five young people deny the Holocaust, a poll found." SAFE: "An opt-in online poll said that. A better-sampled survey found about three percent. Opt-in polls can overcount rare answers."
14. BAD: "Sam Altman said on X that AGI is here, according to a screenshot." SAFE: (cut it) "A screenshot circulating online isn't something we can confirm, so we haven't used it."
15. BAD: "Gemini now costs less than half of GPT." SAFE: "As of [date], list prices on each company's pricing page were [A] and [B] per million tokens. Prices change often."
16. BAD: "Researchers found AI makes workers stop thinking." SAFE: "In a survey of 319 knowledge workers, people who trusted AI more reported using less critical thinking. That's what they said about themselves, not a measured test."
17. BAD: "OpenAI admitted it caused the problem by chasing thumbs-up." SAFE: "OpenAI said its early assessment is that several changes, including thumbs-up feedback, may have combined to cause it."
18. BAD: "If you feel your chatbot is making you anxious, here's how to fix it." SAFE: "If a chatbot is affecting your mood, talk to a health professional. This video is general information, not medical advice."

## 5. What stays a human spot-check

- Anything about a named person's mental health, or any suicide/self-harm context.
- Every date, plan-tier and setting claim, by opening the live official page on publication day.
- Whether a newer edition, correction, retraction or peer-reviewed version exists.
- Any quote, screenshot or social post (check origin and context).
- Recomputing every percentage, ratio and currency figure from source numbers.
- Judgement calls on tone: whether a caveat makes a line sound weaker than the evidence warrants.
- Anything an agent supported only with a snippet or secondary source.

## 6. Open questions

- I did not find primary guidance from Retraction Watch, Goldacre, AP (stats), or reportingonsuicide.org. A human should confirm a health-communication standard to adopt.
- Did the MIT EEG preprint, the Cheng sycophancy preprint and the 2026 "AI psychosis" papers change status after what I saw? Need a check of peer-review or publication status.
- Which published figures are current: AI Index 2026 was not fetched.
- OpenAI retention under legal hold: only a secondary snippet mentions it; need an official, dated source.
- Whether Anthropic's default toggle state is stated anywhere official; my extract of the page did not say.
- Pricing, rate limits and regional availability: no primary pages were sampled here.
- A practical "as of" convention for videos (on-screen date card vs spoken date) is a house decision, not a research finding.
