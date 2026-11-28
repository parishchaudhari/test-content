# settings\NOTES.md

`settings.example.json` is an EXAMPLE to merge, with the user's approval, into the project's `.claude/settings.json` (shared) or `.claude/settings.local.json` (personal). Never replace an existing settings file; merge the entries into its `permissions` block and keep backups. The JSON file carries no comments (to keep it valid); this file labels every rule.

## Read this first
- Permission rules are **tool-level safeguards**. They govern calls to Claude's file tools (Read, Edit, Write). A shell (`Bash` or `PowerShell`) can reach files that those rules deny, for example `ffmpeg`, `Copy-Item` or a transcription tool writing output, unless a sandbox confines the shell. As of the docs snippets checked when this bundle was built, **sandboxing is not supported on native Windows** (it runs on macOS, Linux and WSL2); on native Windows treat shell access as unconfined.
- So the folder boundaries are protected by three layers, none complete: (1) the agents' own written rules, (2) these deny rules for the file tools, (3) the user watching shell commands and approving them. Do not allow broad shell rules (for example a blanket allow for the shell) for the footage stages.
- A subagent's `tools` field lists tools, not folders.

## Verification status
The docs pages could not be fetched when this bundle was built (connection errors; the site was blocked by organisation policy in the build environment). The facts below come from search-result snippets of code.claude.com, not from reading the pages. Treat every rule as an example to verify against the docs for the installed Claude Code version, then **test it** (INSTALL.md step 11). The installing Claude should re-check the permissions page if it can reach it.

Snippet-confirmed (verify): the `permissions` object has `allow`, `ask` and `deny` arrays; rules are `Tool` or `Tool(specifier)`; deny is evaluated first, then ask, then allow, first match wins; `WebFetch(domain:example.com)` exists; for `Read`/`Edit` rules a relative pattern such as `secrets/**` is documented; a `Read` deny also blocks `Edit` and `Write` on matching paths.

Not confirmed (verify before relying on): the meaning of `//path`, `~/path`, `/path` and `./path` prefixes; how an absolute Windows path with a drive letter and a space is written; whether `Edit` rules cover `Write` (hence both are listed); whether `Read` deny rules apply to shell subprocesses (assume they do not); bare `WebSearch` allow syntax.

## Each rule, labelled

| Rule | Intent | Status |
|---|---|---|
| allow `WebSearch` | let `trend-researcher`, `research-analyst`, `evidence-checker` search without a prompt each time | EXAMPLE, verify bare-tool allow syntax |
| allow `WebFetch` | let the same agents fetch pages. A bare allow may not widen any sandbox network allowlist. Alternative: one `WebFetch(domain:...)` rule per trusted domain if you prefer narrower access | EXAMPLE, verify; consider domain-scoped rules |
| deny `Edit(reels/**/footage/working/**)` | no edits to working copies | EXAMPLE, verify pattern depth and relative-path base |
| deny `Write(reels/**/footage/working/**)` | no writes to working copies (the `Write` tool silently overwrites) | EXAMPLE, verify |
| deny `Read(//d/Footage Originals/**)` | no reading of the originals location, which also blocks Edit/Write there per the snippet | EXAMPLE, absolute-path form unconfirmed |
| deny `Edit(//d/Footage Originals/**)` | belt and braces | EXAMPLE, unconfirmed form |
| deny `Write(//d/Footage Originals/**)` | belt and braces | EXAMPLE, unconfirmed form |

Why no `Read` deny on `footage/working/`: the analysts need to read working copies.

If the `//d/...` form does not match, try the documented absolute-path form from the permissions page for Windows (candidates to check there: `//D/Footage Originals/**`, `//d/Footage Originals/**`, `D:/Footage Originals/**`). The test in INSTALL.md step 11 decides.

If the project's real originals location differs from the example, use the real one (ask the user; never search for it).

## Not included, on purpose
- No `Bash`/`PowerShell` allow rules: FFmpeg, hashing and transcription commands should prompt the user the first time (they write files). If the user later wants to allow specific commands, use the documented form for the installed version (the snippets showed a space-wildcard form such as `Bash(npm run *)`; the colon form is unconfirmed; PowerShell rule syntax is unconfirmed).
- No `permissionMode`, `model`, `hooks` or sandbox keys.
- No rule to deny `Read` of `.env` or secrets: add the project's own if wanted.

## Sandbox (optional, not usable on native Windows)
Snippet-level facts, verify: `sandbox.enabled` (default off), `sandbox.failIfUnavailable`, `sandbox.filesystem.allowWrite` / `denyWrite` (denyWrite wins). A Windows user would need WSL2 to use it. This bundle does not include sandbox settings.
