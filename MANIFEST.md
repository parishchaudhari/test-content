# MANIFEST.md

Every file in the pack, its purpose, and its SHA256 (lower case). Verify a copy with `tools\Test-Checksums.ps1 -Root <folder>`, or `Get-FileHash -Algorithm SHA256 <file>`, or compare against `CHECKSUMS.txt`.

`MANIFEST.md` cannot contain its own hash and `CHECKSUMS.txt` cannot contain its own; `CHECKSUMS.txt` lists `MANIFEST.md` and every file below.

| file | purpose | SHA256 |
|---|---|---|
| `agents\evidence-checker.md` | Agent (exists in your project; DRAFT comment kept until compared) | `d1dc5645bb2b7779499b5d22935a7d5d2a5a2ae5eb122e0a3edf292cca70552a` |
| `agents\explainer-scriptwriter.md` | Agent (exists in your project; DRAFT comment kept until compared) | `7ba003dbe2c4cfd683b7fd9aa9a5008a982b5554a592daedd0f63eb0d3e7d3fa` |
| `agents\export-packager.md` | Agent (new) | `4a887b12d3018cbd920f73d0c897be1d68de14382e874e39fae4ab7f252fa19a` |
| `agents\footage-analyst.md` | Agent (new) | `305c70a360688a2119eabd5b7b64ecdddec2a8f023ff38466f0033e6153b88ae` |
| `agents\quality-checker.md` | Agent (new) | `50e1b4555cb973315237e53728648f3d798b1b1bda7646b071cb77d229a0a6c8` |
| `agents\research-analyst.md` | Agent (new) | `4a05787d71411e68a8655ec2081a3496c08b3562664a91c025cd196d3469745b` |
| `agents\script-editor.md` | Agent (new) | `964c771f1d0b82b053be91f4b1bccd9e58b1beb84d8dac850079dac73700a5e1` |
| `agents\storyboard-planner.md` | Agent (exists in your project; DRAFT comment kept until compared) | `8e224943f3d8e4b644f76d8cf9a44f793b01835cad3665c3b26326e3095abd22` |
| `agents\trend-researcher.md` | Agent (exists in your project; DRAFT comment kept until compared) | `4113bd6fbfe3492a28ff2fb0558103d5fd983a5cc56accc7253ba3964a49fdae` |
| `agents\video-editor.md` | Agent (new) | `0f8acc90c74c3569b415165b86167adc53a4056826a791cef7044b918e742777` |
| `CHANGE-REPORT.md` | Changes from v2 to v3, defects found by testing, fixes | `9c78a0dc87a135a00a87aa60b5f9d4b0e1771e2310e55a893bd0fb37a67cf633` |
| `CHANGE-REPORT-v2.md` | Historical: changes from v1 to v2 | `b89aaa0312b60bcdbb533b738553ed1257b384e553b83ef1cd58e88188fc07fa` |
| `CHECKLIST.md` | First-pilot checklist, go/no-go list, open items | `7429dacd5007ece0dd4ee9caaf550daa0a01035273420e018da0280de5574de7` |
| `DESIGN-RATIONALE.md` | Where each agent rule came from, source strength, what is judgment | `c5503fd780c9814420250b372f929ed9bc3fbfa8b302e6293ddbc8b8a3be6996` |
| `FOLDER-LAYOUT.md` | reels\<video-id>\ layout and report filename series | `6165d263bf46a09db8b700ad22ee51cfcff193f7a1bbb9716fe3b8d49cb50c55` |
| `INSTALL.md` | Runbook for the other laptop's Claude (checks, compare, install, merge, test, pilot, rollback) | `b0f5d2004b2324a64b77aab38c4d3a48f941b4a8230192947ae3ca814bf97463` |
| `producer\CLAUDE-producer-section.md` | Producer playbook text for the project CLAUDE.md | `1144bad7787024affa6c6e8c8ee4f21ecde83773acdc4043fa6988df1cb22723` |
| `producer\skills\produce\SKILL.md` | /produce skill that drives one video through the stages | `66b143380608d30b951f4dc601fc84dd3cf7beefc4d4dc53c216204a5f727993` |
| `README.md` | One-page overview: stages, human gates, how to run, what is unproven | `fc2af454173ef90501cfa522686ea3e5f0638907259b5e89f48c45db5c77d342` |
| `research-notes\R1-factchecking-and-topic-vetting.md` | Research note (sources, strength, decision rules, open questions) | `fd57ff956285bca6638eae80f4242a9d55362fb0c918f9c7d63fd3cd84f33131` |
| `research-notes\R2-script-edit-storyboard.md` | Research note (sources, strength, decision rules, open questions) | `c131348d11439f946b9c9091fcd3be00ab81df147ea2e851da4ccbf2d1ef8c41` |
| `research-notes\R3-footage-edit-captions-qc.md` | Research note (sources, strength, decision rules, open questions) | `1221fc5c7bc68b82293faab5041249ff9c195d26656e2d22ff39850669bb0f8a` |
| `research-notes\R4-publishing-policy-rights.md` | Research note (sources, strength, decision rules, open questions) | `1a1e341d8a43fdeff8ff95eb7a205ce8e872407bbc84909d3f4a0d57c3e16dca` |
| `research-notes\R5-ai-claims-and-psychology-traps.md` | Research note (sources, strength, decision rules, open questions) | `8cbaa26a3bc90c672beba4044a0272296e616b601a22edfb9782bca540241532` |
| `settings\NOTES.md` | Labels and limits for each example rule | `e5af902fb7222e29ef87443f7437b9c44153091a028a30fed0651fbd826f8434` |
| `settings\settings.example.json` | EXAMPLE permission rules to verify and merge | `131fae6f6f8912308c4f2fa172150b876bbda6492f73e5f306de44c920880692` |
| `templates\approvals.md` | Template: user approvals record | `cbeb1034c2c127b6a538d77987c8b32ab02584bf1aa657857171a0d3b4db61dc` |
| `templates\facts.md.example` | EXAMPLE shape of facts.md | `26ab178e8951fc0a9ddd5b7cb0ea3e9dfe5a364c9153d9eb3cb3ab6d060b82c9` |
| `templates\footage-manifest.md` | Template: footage manifest the user creates at copy time | `72214cc7a56e03e8a3d351f69899c893141c787e0c0918e48a67055866102dbf` |
| `templates\hooks.md.example` | EXAMPLE shape of hooks.md (with Answer and promise-payoff map) | `f4610f9e585f1cd738b18d2d335ee01995556fa6567b57e00462fede72d2907a` |
| `templates\script.json.example` | EXAMPLE of fields the dry runs assumed; your real schema wins | `9b0f17cbc7dd199e0c54173d03457400f00e6d887a2a6eb0b47175c7888ec6ad` |
| `templates\sources\README.md` | Convention for user-saved source texts | `c1120aaec0196fc76f619d5f5c000de6b87419775b258c210948cb1582dd03f3` |
| `templates\status.md` | Template: status log, line format date / stage / agent / result / next | `c616eadb359064b49c7d485dfba106e27ede6f48b85330e0942e7ca0a4147a92` |
| `templates\topic.md` | Template: approved topic and run limits | `e78d7f359c0332b0dd23d3eb1ad582460ab6a2bb06a9016d7673060a79d06939` |
| `TEST-RESULTS.md` | What the planted-flaw tests showed, with limits | `f7d29e597e8df5ed8cd93e946ac8f179050d716d1654b9174368c8d33c768101` |
| `tests\answer-keys\KEY-clean-and-subtle.md` | Answer key (keep away from the agent under test) | `45e351ecf4c9df30ab50ad2f2b6015ec3623eaa3df872c00ed1382716fd9db58` |
| `tests\answer-keys\KEY-script-v1.md` | Answer key (keep away from the agent under test) | `0d44bc155ff86a97e8244802acb894a311c25574af7b73a2cfc85aca6e1646cd` |
| `tests\fixture\reels\test-video\qc\evidence-report-research.md` | Fictional test project file (sources, ledger, script) | `8cf39b3fe3c195ff3b9c288f6611eb384205ef2fa4f82df6bc85aae241035d88` |
| `tests\fixture\reels\test-video\research\brief.md` | Fictional test project file (sources, ledger, script) | `0bfdf472f2d3e33a9ec95dde41e0fe4ecfd58f2e191fd97d8afad190bcf072ac` |
| `tests\fixture\reels\test-video\research\claims.md` | Fictional test project file (sources, ledger, script) | `f3456bfa047db68a22f80b43583289a1dd1e2245332af55714011a004c77c26a` |
| `tests\fixture\reels\test-video\script\v1\facts.md` | Fictional test project file (sources, ledger, script) | `9747ea459194c32a7fba465a62f36fae1d24a08837a6c96c3b16e74b16aad946` |
| `tests\fixture\reels\test-video\script\v1\hooks.md` | Fictional test project file (sources, ledger, script) | `405e2ff9722709b52dee5b88009a3b63278415c289c75fe2b7a85f93de16a81a` |
| `tests\fixture\reels\test-video\script\v1\script.json` | Fictional test project file (sources, ledger, script) | `94c31ef2ad493df798ed634349248af2e356c60041c1c74495f686533c1726e4` |
| `tests\fixture\reels\test-video\script\v1\script.txt` | Fictional test project file (sources, ledger, script) | `f9abe574854e5f6b07b726000c4e06409c5e8e6197b529ff2e0eb718bb41bcbf` |
| `tests\fixture\reels\test-video\sources\S1-lumen-help-data-controls.txt` | Fictional test project file (sources, ledger, script) | `3db1d88c91e4d06652be39ce394346c4b924e73a277699b3cbb81a1156d9d941` |
| `tests\fixture\reels\test-video\sources\S2-hartwell-osei-preprint.txt` | Fictional test project file (sources, ledger, script) | `2ae1aa87e9ab28d5530f6a04dda9df56649d5e127c581c76541c386f5c67449c` |
| `tests\fixture\reels\test-video\sources\S3-lumen-launch-blog.txt` | Fictional test project file (sources, ledger, script) | `08e94c9ce0875774a1d63b72949ba398f13d013d538e33ced9073b7545ef9750` |
| `tests\fixture\reels\test-video\sources\S4-techdaily-article.txt` | Fictional test project file (sources, ledger, script) | `0b361de069548c2b6916b4f20f998746d4c026c16e6bac55e36117e529cf7d25` |
| `tests\fixture\reels\test-video\sources\S5-civic-pulse-trust-note.txt` | Fictional test project file (sources, ledger, script) | `4aee2a610df24a8431bde828273a50fb1d63781c1c760adfaff8767510a246d3` |
| `tests\fixture\reels\test-video\sources\S6-lumen-pricing.txt` | Fictional test project file (sources, ledger, script) | `9942fd78a8da5bc7c1b58d7b9f465b19139ea22e28da2814a9b4e3bf3894af04` |
| `tests\fixture\reels\test-video\topic.md` | Fictional test project file (sources, ledger, script) | `7b9eca0d9d0d85d2701cafa6ef7e2567d530d7b9be428daab2c5c39df056e25b` |
| `tests\New-TestRuns.ps1` | Builds the fictional test projects under tests\runs\ | `70c30265cbff217527c334b42df29af68ad8575effa02f0a4d6a11fef8516e53` |
| `tests\README-TESTS.md` | How to build and run the planted-flaw tests; known limits | `21aae7a26e0c269afaf567a39b6a834537a4e5643e3297639847b54c5069daa3` |
| `tests\variants\clean\facts.md` | Fictional test variant file (script or edit variant) | `67a7c0093fa8c2ffb545b00b8089acb77bfd0e42fe35f62d4d53a389d89f29e6` |
| `tests\variants\clean\hooks.md` | Fictional test variant file (script or edit variant) | `9347804c04ec1f0f668984ae14d0de94a7a24ba5d214a0347e4df85cc3b03732` |
| `tests\variants\clean\script.json` | Fictional test variant file (script or edit variant) | `1b124e290c77007121db19d059826e4cf70422db1b85333f124414085b12a41f` |
| `tests\variants\clean\script.txt` | Fictional test variant file (script or edit variant) | `b886b16ef5c5bdca10ee8db223e3f0d282ce714738ad4490051d4698d0ed2303` |
| `tests\variants\clean2\facts.md` | Fictional test variant file (script or edit variant) | `a7952f04f6b53439925fe6403c04031a4c7675386d6fed13f3984756a7b48654` |
| `tests\variants\clean2\hooks.md` | Fictional test variant file (script or edit variant) | `fcd738eb782c26a1f95d50ab4aeee87f2e435fecf4c1aab4f334eeb66871d40a` |
| `tests\variants\clean2\script.json` | Fictional test variant file (script or edit variant) | `1012f0b9a28e107232e92e03a77a5cab917254b85dbbd77829d218c8cc85fdd3` |
| `tests\variants\clean2\script.txt` | Fictional test variant file (script or edit variant) | `bcb9bbbe343a3012e305c9d7fa971f218710771a52f7b8025a1aecd465c29125` |
| `tests\variants\media-flawed\captions-v01.srt` | Fictional test variant file (script or edit variant) | `85b14d7a9cd5da66aeb1d6935f0d661520b1803ca42b64a76e03f3d48ddd1015` |
| `tests\variants\media-flawed\edl-v01.md` | Fictional test variant file (script or edit variant) | `9929039de49bfea1bb1ef112b98684409eeb306bbd9cc50835953b2650d4ced9` |
| `tests\variants\media-ok\captions-v01.srt` | Fictional test variant file (script or edit variant) | `cf8a4cce4826d0f787a709f22a854f9be9733ac33c87c887e7a5ca403aed3f84` |
| `tests\variants\media-ok\edl-v01.md` | Fictional test variant file (script or edit variant) | `70dcc597043a1e49d7f7977eb9d30624f7357fac92891b3185a72822c895659b` |
| `tests\variants\subtle\facts.md` | Fictional test variant file (script or edit variant) | `8ba0f5d6c1f8817884f9aca3fc95a705ccdddd4b331b2360871ba071fa794033` |
| `tests\variants\subtle\hooks.md` | Fictional test variant file (script or edit variant) | `433855d6b2edbdbb9c4788ea5c600d16cac46140d3ea4c97c5eceeeb17be2cc9` |
| `tests\variants\subtle\script.json` | Fictional test variant file (script or edit variant) | `22d6063eb03916f785c58c0b408d41e49f609b5b43aa301f74b3081bc26aa03c` |
| `tests\variants\subtle\script.txt` | Fictional test variant file (script or edit variant) | `b668f1d32e2469d08d9107ee7074c68f1fd47914618f4c1b23678c525b79c185` |
| `tools\Test-CaptionFile.ps1` | Read-only check: .srt cues, lines, characters per second, overlaps, transcript words | `5cdcff436d840d1d220fd202a6ca78f54d27aa7afc5eda1fa4e434c77681aaea` |
| `tools\Test-Checksums.ps1` | Read-only: verify a folder against its CHECKSUMS.txt | `e1be742c445b95a81d65a25b65450c50b6243e83b99a762bcb8dabd84afe1197` |
| `tools\Test-FootageManifest.ps1` | Read-only check: working copies against the user-made manifest | `a447b6f3cc79ed8aade6d1442329cb96e40d85cfdd6c16f02f3f7220c6979268` |
| `tools\Test-QcReports.ps1` | Read-only: list qc reports by series, highest version and verdict line | `6a7c05d76b8134efaaf0fd15d9746a3b94eb27f2be83c7315832acaa9de22eb1` |
| `tools\Test-ScriptPackage.ps1` | Read-only check: script.json and script.txt (JSON, ids, order, match, word count, leaks, ledger ids) | `76ef00bf1ce3df1bc7d263c821f8e9ac3e773689eed5bf6a1489ffd9e8fbed35` |
| `MANIFEST.md` | This file | see `CHECKSUMS.txt` |
| `CHECKSUMS.txt` | SHA256 of every file except itself | n/a |

The ten agent files are also packaged alone, byte-identical, in the sibling folder `agent-pack-v3-agents\`.
