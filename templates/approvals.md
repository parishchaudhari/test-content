# Approvals: <video-id>

Every approval comes from the user, in their own words, and names the exact file and version. The Producer records it here and as a line in `status.md`. Never record an approval the user did not give.

| date | approval | exact file and version | hash (required for script, storyboard, transcript and render) | user's words / notes |
|---|---|---|---|---|
| | topic chosen | topics\<date>-candidates-vN.md, candidate # | | |
| | script approved | script\vN\ | | |
| | storyboard approved | storyboard\ | | |
| | transcript approved | analysis\transcript-approved.txt | | |
| | render approved (after user watched all of it) | edit\renders\<name>-review-vNN.<ext> | | |
| | export approved | export\ | | |
| | uploaded by user | (platform, date; recorded by the user) | | |

Hash lines (required for every file a gate reads; paste them into the reviewer's brief and record them here):

```powershell
Get-FileHash -Algorithm SHA256 "<PROJECT_ROOT>\reels\<video-id>\script\vN\script.json", "<PROJECT_ROOT>\reels\<video-id>\script\vN\script.txt", "<PROJECT_ROOT>\reels\<video-id>\script\vN\facts.md", "<PROJECT_ROOT>\reels\<video-id>\script\vN\hooks.md"
```
