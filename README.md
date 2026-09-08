# Chocolatey Packages

Chocolatey packages maintained by Sami Ahmed and the Triangles contributors.

## Packages

### [triangles](triangles/)

Chocolatey package for [Cryptographic Triangles](https://cryptographic-triangles.org/) —
a privacy-focused Proof-of-Stake cryptocurrency derived from Bitcoin Core.

| Field | Value |
|---|---|
| Package ID | `triangles` |
| Current version | 6.2.6.7 |
| License | MIT |
| Maintainer | [SamiAhmed7777](https://github.com/SamiAhmed7777) |
| Source repo | [SamiAhmed7777/triangles_v5](https://github.com/SamiAhmed7777/triangles_v5) |

## Modifying

Each package lives in its own subdirectory. To rebuild:

```bash
cd triangles
# Edit triangles.nuspec and tools/*.ps1
cd ..
# From repo root:
cd triangles && zip -r ../triangles.<version>.nupkg . -x "*.git*"
```

Or with the Chocolatey CLI:

```bash
choco pack triangles/
```

## Pushing to community repository

```bash
choco apikey add --key="$CHOCO_API_KEY" --source="https://push.chocolatey.org/"
choco push triangles.<version>.nupkg --source="https://push.chocolatey.org/"
```

See [community.chocolatey.org/account/Packages](https://community.chocolatey.org/account/Packages)
for the moderation queue.

## Conventions

- Every package must include `chocolateyInstall.ps1`, `chocolateyUninstall.ps1`,
  and `chocolateyBeforeModify.ps1`
- `tools/VERIFICATION.txt` and `tools/LICENSE.txt` are required for downloaded
  (non-embedded) software
- `requireLicenseAcceptance=true` for any GPL/AGPL/MIT licensed software
- `packageSourceUrl` MUST point back to the matching directory in this repo
- `iconUrl` should use a CDN (jsdelivr) on top of the source repo's image
