# sources\ convention

Copy this folder's idea into each video: `reels\<video-id>\sources\`.

Why: `WebFetch` returns a processed extract, not verbatim text, so most claims cannot rise above `weakly supported`. If you save the full text of a key page or PDF yourself, `evidence-checker` can read it with `Read` and mark claims `supported` when the text confirms them.

How:
1. Open the key source page or PDF yourself in your browser.
2. Save its text as a plain text or Markdown file, for example `reels\<video-id>\sources\openai-data-controls-2026-01-01.txt`. First lines of the file: the title, publisher, exact URL, the date the page shows, and the date you saved it.
3. Name the files in your brief to `research-analyst` and `evidence-checker` ("full texts are in `reels\<video-id>\sources\`").

Rules:
- Agents never download or save these files. You supply them.
- A saved copy is the text you saw on that date; say so in the first lines.
- Copyrighted pages are saved for your own checking only; do not republish them.
- Files here are inputs. Agents read them and do not edit them.
