# Footage manifest: <video-id>

Created by the USER at the moment they copy files from the originals into `footage\working\`. No agent creates it. A hash an agent computes from the working copies is not proof of integrity; only a hash taken at copy time is.

Never put the originals' location in agent briefs. Agents must not look for it.

| filename | size (bytes) | SHA256 | date copied |
|---|---|---|---|
| | | | |

How to fill it (PowerShell, run by the user on the file you just copied):

```powershell
Get-FileHash -Algorithm SHA256 "<PROJECT_ROOT>\reels\<video-id>\footage\working\<filename>"
(Get-Item "<PROJECT_ROOT>\reels\<video-id>\footage\working\<filename>").Length
```

After copying, make the working copies read-only if you wish (File Properties, Read-only), and keep this manifest outside `footage\working\`.
