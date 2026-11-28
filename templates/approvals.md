# Approvals: <video-id>

Every approval comes from the user, in their own words, and names the exact file and version. The Producer records it here and as a line in `status.md`. Never record an approval the user did not give.

| date | approval | exact file and version | hash (if taken) | user's words / notes |
|---|---|---|---|---|
| | topic chosen | topics\<date>-candidates-vN.md, candidate # | | |
| | script approved | script\vN\ | | |
| | storyboard approved | storyboard\ | | |
| | transcript approved | analysis\transcript-approved.txt | | |
| | render approved (after user watched all of it) | edit\renders\<name>-review-vNN.<ext> | | |
| | export approved | export\ | | |
| | uploaded by user | (platform, date; recorded by the user) | | |

Hash line for a script version (PowerShell), if you want a pass tied to file contents:

```powershell
Get-FileHash -Algorithm SHA256 "<PROJECT_ROOT>\reels\<video-id>\script\vN\script.json", "<PROJECT_ROOT>\reels\<video-id>\script\vN\script.txt"
```
