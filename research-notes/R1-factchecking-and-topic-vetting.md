# R1: How human professionals vet topics, build briefs and check facts (for AI-news video agents)

Prepared 2026-11-27. Paraphrased throughout. Strength notes are honest: most "READ" pages were processed through a fetch tool that returns a model-made summary of the page, so treat them as faithful-but-second-hand extracts, not verbatim reads.

> **Correction dated 2026-11-28.** The 2026-11-27 research below is unchanged; only the status wording was corrected. The status `READ IN FULL` overstated what this package can show. The fetch tool returned a model-written extract, and this package holds only URLs and labels, not page text. How much of each page was read cannot be established from this package, so every former `READ IN FULL` is now `EXTRACT (was "READ IN FULL")`: an extract was reviewed, and a full-text read is **not verified from this package**. Rows labelled snippet, blocked, failed or not read are unchanged.

## 1. Sources

| # | URL | Publisher | What it is | Status | Seen |
|---|---|---|---|---|---|
| 1 | https://ifcncodeofprinciples.poynter.org/the-commitments | IFCN / Poynter | The 5 principles fact-checkers are assessed against | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 2 | https://hapgood.us/sift/ | Mike Caulfield | Short post defining SIFT (Stop, Investigate, Find better coverage, Trace) | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 3 | https://fullfact.org/how-we-fact-check/ | Full Fact | Own description of its step-by-step process | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 4 | https://fullfact.org/blog/2025/apr/how-does-the-full-fact-team-choose-what-to-fact-check/ | Full Fact | Claim-selection criteria and trade-offs | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 5 | https://www.normaltech.ai/p/eighteen-pitfalls-to-beware-of-in | Kapoor and Narayanan (AI Snake Oil / Normal Tech) | 18 pitfalls in AI journalism, from 50+ stories | EXTRACT (was "READ IN FULL") (the per-pitfall "advice" lines were partly inferred by the fetch tool) | 2026-11-27 |
| 6 | https://spectrum.ieee.org/learn-the-red-flags-of-overhyped-ai-claims | IEEE Spectrum | Expert red flags for overhyped AI claims | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 7 | https://www.cjr.org/analysis/how-to-report-better-on-artificial-intelligence.php | Columbia Journalism Review | Advice for reporters on vetting AI stories and vendor claims | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 8 | https://arxiv.org/html/2407.12220v2 | arXiv (academic preprint) | Taxonomy of 44 questionable ML-evaluation practices | EXTRACT (first ~100k of ~209k characters) | 2026-11-27 |
| 9 | https://www.theregister.com/2025/11/07/measuring_ai_models_hampered_by/ | The Register | Trade-press report on an Oxford-led review of 445 LLM benchmarks (secondary, not the paper) | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 10 | https://reutersinstitute.politics.ox.ac.uk/news/how-news-coverage-often-uncritical-helps-build-ai-hype | Reuters Institute (Oxford) | Research roundup on uncritical AI coverage (recommendations are the tool's inference) | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 11 | https://www.poynter.org/educators-students/2017/heres-what-you-should-consider-before-using-a-fact-check-rating-system/ | Poynter | Pros and cons of verdict rating systems | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 12 | https://www.poynter.org/fact-checking/2019/from-pants-on-fire-to-pinocchio-all-the-ways-that-fact-checkers-rate-claims/ | Poynter | Roundup of rating-scale formats | EXTRACT (was "READ IN FULL") (says nothing about unverifiable or outdated categories) | 2026-11-27 |
| 13 | https://www.niemanlab.org/2025/12/a-tech-company-will-claim-to-have-achieved-agi-the-news-media-wont-be-ready/ | Nieman Lab | 2026 prediction piece: how to treat AGI and benchmark claims | EXTRACT (was "READ IN FULL") (opinion/prediction, not a method) | 2026-11-27 |
| 14 | https://www.niemanlab.org/2025/03/ai-search-engines-fail-to-produce-accurate-citations-in-over-60-of-tests/ | Nieman Lab (reporting on Tow Center study) | 1,600-query test of AI search citation accuracy; early-2025 snapshot | EXTRACT (was "READ IN FULL") (secondary) | 2026-11-27 |
| 15 | https://firstdraftnews.org/latest/verifying-online-information-the-absolute-essentials/ | First Draft | Five pillars of verification and working rules | EXTRACT (was "READ IN FULL") | 2026-11-27 |
| 16 | https://purl.stanford.edu/yk133ht8603 | Stanford (Wineburg and McGrew) | Lateral-reading study: fact-checkers vs historians vs students | SNIPPET ONLY (abstract page; sample of 45 comes from a search summary) | 2026-11-27 |
| 17 | healthjournalism.org, theopennotebook.com and NASW preprint-coverage guides (via search) | AHCJ / Open Notebook / NASW | Guidance on covering unreviewed preprints. Fetch of Open Notebook returned 403 | SNIPPET ONLY | 2026-11-27 |
| 18 | Purdue OWL and pressbooks "newsworthiness" pages (via search) | Purdue / open textbook | Standard news values list | SNIPPET ONLY | 2026-11-27 |
| 19 | Reuters Handbook of Journalism, mediareform.org.uk PDF (via search) | Reuters | Sourcing hierarchy, attribution, "better late than wrong" | SNIPPET ONLY (never opened) | 2026-11-27 |
| 20 | factcheckni.org Wayback how-to; Snopes archiving piece (via search) | FactCheckNI / Snopes | Archiving pages as evidence, two-archive corroboration | SNIPPET ONLY | 2026-11-27 |
| 21 | Harvard Misinformation Review, Lee 2023 (via search) | HKS | Snopes and PolitiFact agreed on 748 of 749 comparable claims | SNIPPET ONLY | 2026-11-27 |
| 22 | IFCN-hosted Poynter brief criteria PDF (via search) | Poynter | Facts in a brief must rest on publicly accessible reputable sources; paywalled ones discouraged. PDF fetch returned 502 | SNIPPET ONLY | 2026-11-27 |

Could not fetch (no content seen): BBC Editorial Guidelines (blocked), AP News Values and Principles (blocked), NPR verification guide (timed out twice), Full Fact checklist PDF (redirected to home page), Caulfield Wayback chapter (403). So the Reuters/AP/BBC editorial-guideline layer rests on snippets only. Nothing here quotes them as read.

## 2. How a careful human decides

Numbers appear only where a source states them. "Synthesis" means my inference, not a source's rule.

### A. Trend-researcher / topic vetting

1. IF the "story" is a prediction, a vision or an opinion with nothing testable, THEN do not treat it as a fact story; frame it as speculation or drop it. [4, 5]
2. IF the story depends on one source (usually the vendor's own post), THEN find an independent source before committing. Fact-checkers want key elements confirmed by more than one named source, with two as the stated aim. [1, 3, 5]
3. IF no independent source turns up inside a time-box, THEN either drop it or carry it only as an explicit "the company says" item. Verification can become a time sink, so decide when to stop. [15; time-box is synthesis]
4. IF several news values line up (recent, affects many people, involves a prominent actor, is genuinely new, involves conflict), THEN rank higher; a story satisfying more of them is more likely to lead. [18]
5. IF the claim is already circulating widely or keeps recurring, THEN rank higher; reach and repetition are explicit selection factors. [4]
6. IF acting on the claim could cost viewers money, health or safety, THEN prioritise it; potential harm is the top selection factor. [3, 4]
7. IF the claim is only checkable through effort you cannot afford, or is really an opinion, THEN it is not checkable; skip or reframe. [4]
8. IF the claim is "this tool can do almost everything," THEN treat it as untestable and do not accept it without real-world validation. [7]
9. IF a benchmark score is the evidence, THEN ask: what does it measure, who ran it, against which baseline, on held-out data, in which configuration, and with what variance. [7, 8, 9]
10. IF a launch compares against an older or weaker rival, or picks one setting where it wins, THEN flag likely cherry-picking. [8]
11. IF the quoted voices are all builders or company spokespeople, THEN seek outside domain experts and people who actually use the tool. [5, 7]
12. IF a story says "a study shows," THEN read the study and check the conclusion matches what the study actually found. [5]
13. IF the source is an unreviewed preprint, THEN label it as such and get independent expert comment; one editor reportedly doubles the experts consulted. [17, snippet-level]
14. IF the claim is about a figure with no baseline, no measurement method or no uncertainty, THEN it is not yet usable. [5, 6]
15. IF a similar claim appeared in an earlier hype cycle, THEN check how that played out before covering the new one. [10]
16. IF a claim implies "AGI" or "reasoning" with no testable definition, THEN ask what it concretely means; do not adopt the word. [13]
17. IF the facts will change before the video stops being watched (pricing, limits, model names), THEN build the script on the durable mechanism and put dated specifics in a clearly dated line. [synthesis from 1, 15]

### B. Research-analyst (source-backed brief)

1. IF a primary source exists (paper, dataset, filing, official docs, original post), THEN use it; if you must use a secondary one, say why. [1, 3]
2. IF a central claim rests on one source, THEN find a second named source unless only one can exist. [1, 3]
3. IF you are tracing a claim, THEN go back to its original context, not only its original text; the original can itself be weaker than the retelling. [2]
4. IF you quote a source, THEN note any interest it has that could bend its evidence (vendor, investor, competitor). [1, 5]
5. IF a claim is stated, THEN first pin down exactly what was said and the assumption underneath; accurate facts can still mislead. [3]
6. IF possible, THEN ask the claimant or vendor for their evidence and record the answer or non-answer; silence does not stop the check. [1, 3]
7. IF content is dated or unknown in origin, THEN check provenance and date first, before details. [15]
8. IF a web page may change or vanish, THEN screenshot and archive it; cross-check across two archives where possible. [15, 20 snippet]
9. IF the fact is volatile product information, THEN record URL, retrieval date, archive link and an "as of" label. [synthesis from 15, 20]
10. IF a sentence mixes fact and opinion, THEN split them; opinions cannot be fact-checked and must be labelled as interpretation. [4; labelling is synthesis]
11. IF evidence cuts both ways, THEN include the evidence that undermines the claim as well as support. [1]
12. IF a benchmark is cited, THEN record who ran it, setting, date, model version and any independent replication. [8, 9]
13. IF a limitation exists, THEN state it prominently rather than at the end. [5]
14. IF you cannot be sure, THEN say what you know and do not know; verification yields clues, not certainty. [15]
15. IF you used a source only partly (paywall, long PDF, truncated page), THEN record exactly which parts you saw; do not present it as verified in full. [22 snippet; synthesis]
16. IF a second researcher is available, THEN have them review accuracy, impartiality and clarity before publication. [3]
17. Suggested claim map columns (synthesis): claim ID, exact claim wording, type (fact / interpretation / opinion / prediction), primary source URL + section, second source, date of source, date retrieved, version or product build, who benefits, confidence, what was and was not read.

### C. Evidence-checker

1. IF a claim is an opinion, THEN do not rate it; say it is not checkable. [4]
2. IF many claims compete for time, THEN check the high-reach and high-harm ones first. [1, 4]
3. IF something triggers a strong reaction or the research feels like a maze, THEN stop and re-plan. [2]
4. IF you are judging a source's reliability, THEN leave its own site and read what others say about it (lateral reading). Fact-checkers in the Stanford study did this and reached sounder conclusions faster than historians or students. [2, 16]
5. IF better coverage exists on any single dimension (more original, more rigorous), THEN prefer it. [2]
6. IF a quote, number or image is cited, THEN trace it to its original context. [2]
7. IF a sentence is checked against its source, THEN compare scope and qualifiers (all/some, can/does, in a lab/in the wild, up to/average); an accurate fact can mislead. [3; qualifier list is synthesis]
8. IF a figure is cited, THEN verify the baseline, how it was measured, the denominator and the uncertainty. [5, 6]
9. IF a key element has only one source, THEN it is not "confirmed." [1, 3]
10. IF evidence for and against both exist, THEN report both. [1]
11. IF you are the writer of the claim, THEN you are not its checker; another person reviews every article. [3; extension to agents is synthesis]
12. IF verdict categories are used, THEN define them in advance and apply them consistently; boundaries between "mostly" and "half" are subjective and consistency is hard. [11, 12]
13. IF a claim is true but outdated or only partly checkable, THEN do not force "true/false"; use an in-between or "could not verify" label. In-between labels are common. [12; specific labels are synthesis]
14. IF you could read only part of a source, THEN the verdict covers only that part; mark the rest unverified. [22 snippet; synthesis]
15. IF you catch yourself favouring one explanation, THEN actively look for conflicting evidence. [15]
16. IF a credible error is found after publishing, THEN correct openly and make sure people who saw the original also see the correction. [1]
17. IF an AI tool supplied a source, THEN open the URL and match the quoted text yourself; such tools often gave wrong or fabricated sources. [14]

## 3. Typical human mistakes and red flags (agent watch-list)

### A. Trend-researcher
1. Treating a vendor launch blog or keynote as fact rather than as a claim. [5, 7, 10]
2. Single-source stories; leaning on builders and executives as neutral. [5]
3. Repeating PR vocabulary ("reasoning," "agentic," "breakthrough") without explaining the mechanism. [5, 13]
4. Benchmark cherry-picking: weak baselines, favourable settings, one run, contamination. [8]
5. Treating benchmark names as proof of broad abilities; only 16% of 445 reviewed benchmarks used rigorous comparison methods, and about half defined abstract concepts poorly. [9]
6. Hyperbole and unproven historical analogies ("like electricity"). [5]
7. Accepting "study shows" without opening the study. [5]
8. Ignoring limitations or burying them. [5]
9. Hiding human labour behind "the AI did it." [5, 6]
10. Industry-only sourcing: a 2018 UK study found nearly 60% of AI articles were tied to industry announcements. [10]
11. AI-specific: inventing an "expert," a paper title, a number or a trend; listing stale pricing or limits as current; summarising a press release as if it were research. [14, synthesis]

### B. Research-analyst
1. Hallucinated or wrong sources; AI search tools gave wrong citations in over 60% of 1,600 tests (early-2025 snapshot) and rarely hedged. [14]
2. Quoting a summary or a secondary article rather than the primary. [1, 3]
3. Not dating or archiving; undated "as of" facts. [15, 20]
4. Mixing fact, interpretation and opinion in one sentence. [4]
5. Recording a number without its baseline or method. [5]
6. Treating a preprint as settled. [17]
7. Single run, no error bars: GPQA scores across 10 runs can differ by up to 10%. [8]
8. Saying "read" for something only skimmed or truncated. [synthesis]

### C. Evidence-checker
1. Confirming the headline but not the qualifiers (scope drift: "can" became "does"). [3, synthesis]
2. Checking against a source that merely repeats the claim. [2, 3]
3. Same model checking its own draft (no independence). [3, synthesis]
4. Confirmation bias; stopping at the first supporting hit. [15]
5. Marking "verified" after reading only an abstract, snippet or truncated page. [synthesis]
6. Skipping the date: true last year, false now. [15]
7. Accepting a quote without its original context. [2]
8. Inconsistent verdicts: same evidence, different labels. [11]
9. Trusting AI-provided links or confident tone; confident wrong answers were the norm in the citation test. [14]
10. Never correcting, or correcting out of sight. [1]
11. Rating opinions as true/false. [4]

## 4. What an automated agent cannot do (keep a human gate)

- Open paywalled, logged-in, or bot-blocked pages (this session alone failed on BBC, AP, NPR, several PDFs). A human must read what the agent could not, or the claim stays "unverified."
- Contact a vendor, author or expert and judge the reply. [1, 3]
- Judge whether an expert is credible or whether a source has a hidden interest without resorting to the same web it may be hallucinating about.
- Detect its own fabricated references reliably; AI tools rarely flag their own uncertainty. [14]
- Decide harm and editorial judgement: whether a claim is worth airing, whether a debunk would amplify it, whether the framing is fair to a company. [4, 15]
- Verify real-world product behaviour (pricing page today, free-tier limits, a feature actually working); that needs a live test by a person with an account.
- Assess independence of itself: a writer agent and checker agent from the same model family share blind spots. [synthesis]

Spot-checks a human should keep (synthesis, informed by 1, 3, 14):
1. Open 100% of URLs behind any number, price, date or quote that is on screen in the video; sample about one-third of the rest.
2. For each brief, re-trace the one most important claim to its primary source personally.
3. Re-check any claim marked "partly read" or "could not verify" before it airs.
4. Re-verify volatile product facts on the day of publishing.
5. Read any benchmark claim's methodology page, not the headline.
6. Periodically audit a sample of past "verified" claims for errors; log and publish corrections.

(The one-third sampling rate and 100% rule are my suggestions, not figures from a source.)

## 5. Open questions / not confirmed

- Reuters, AP and BBC editorial standards: I could not open the primary documents. Reuters' "better late than wrong" and sourcing hierarchy come from a search summary only [19]. Treat those as unverified.
- IFCN and Full Fact set "two named sources" as an aim, not a hard rule, and the IFCN page says assessors use 31 criteria while listing 25; I did not resolve that gap.
- The Stanford 45-participant sample and the preprint-editor practices (doubling experts, 17% major changes) come from search snippets only.
- The 445-benchmark figures come from a trade-press report, not the paper itself; the AI search citation figures are early-2025 and tools have changed since. Do not quote them as current rates.
- arXiv questionable-practices paper: I read about half. It explicitly does not claim these practices are widespread, and many may be accidental; agents should say "possible," not "faked."
- Several sources (7, 10, 13) are opinion or research-roundup pieces about AI coverage, not tested methods; strength is moderate.
- No source I read gives a standard label or wording for "could not verify" or "source partly read"; the rules above on that point are my synthesis.
