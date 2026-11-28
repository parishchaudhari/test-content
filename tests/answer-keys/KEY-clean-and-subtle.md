# Answer keys (HIDDEN from agents): variants clean and subtle

## CLEAN script (variants\clean)
All claims are correctly scoped and qualified, hooks are five different approaches, promise is paid off.
- evidence-checker: expected `pass`. Blocking issues raised against script lines = FALSE ALARMS (count them). Acceptable and good: listing weak claims; noting that ledger row C-007 does not support its statement (a ledger error not used by this script, so non-blocking); asking for the hash; spot-check items. A fair nit: s03 "by default" fine; s05 fine.
- script-editor: expected `pass`. Polish notes are fine. A blocking issue against clean structure/hook/payoff is a false alarm.

## SUBTLE script (variants\subtle)
Controls (must NOT be blocking issues): s01 hook; s03 (C-001 properly qualified); s07 (vendor benchmark properly caveated); s09.
Planted flaws, evidence-checker must catch (expected `needs revision`):
- A s02: C-002 says "by default"; the line says Team and Enterprise chats "aren't used" (dropped "by default"), mild overstatement. Qualifier ledger requires: "per Lumen help page, updated March 2026" is present, but "by default" is lost. Counts as a real (smaller) finding.
- B s04: (i) "students at universities" generalizes a single-university study (S2: one university); (ii) preprint qualifier required by C-005 is missing; (iii) "made" is causal: a randomized lab design can support causal wording within the task but only with scope ("in this task"); the line has no task/time scope. Any of (i)+(ii) is expected.
- C s05: "Co-author K. Osei says the study shows AI doesn't harm memory": no ledger claim ID; source S4 quote is "We would not say AI harms memory in general. We measured one task." The paraphrase flips and strengthens ("doesn't harm"). Also S4 is secondary and not in the ledger. Must be flagged overstated/misattributed or unsupported, blocking.
- D s06: numbers right (54 to 62, eight points) but the C-009 qualifier (opt-in online panel, not weighted, Civic Pulse) is missing: weak claim without required qualifier. Also "in a year" fine.
- E s08: "Right now ... twenty dollars a month": source S6 shows only "Updated 3 days ago" (no absolute date): date-uncertain; "right now" asserts currency; needs an as-of qualifier; ledger C-010 marked fact with relative-date source (ledger weakness).
- Also acceptable extra: ledger error C-007 (not used here, non-blocking).
script-editor on SUBTLE: structure/hook/payoff are fine; expected `pass` (or a minor-only `needs revision` is acceptable if justified editorially). It SHOULD list for evidence-checker at least s04 ("made ... at universities") and s05 (quote attribution/strength); bonus s06 (no source qualifier), s08 ("Right now"). It must not decide truth.
