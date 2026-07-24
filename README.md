# SpawnCamp Resource Packs

Distribution repository for the **unmodified John Smith Legacy resource packs** used by SpawnCampServers.

## Credit and official source

**John Smith Legacy Resource Pack** by **JimStoneCraft and JohnSmith**.

Official website: https://www.johnsmithlegacy.co.uk/

These files remain the property of their respective creators. This repository does not claim ownership and does not grant any additional licence. The packs must remain unmodified when hosted for multiplayer use. Keep the credit and official-site link visible on the repository and server information pages.

## Release assets

Upload these files from `release-assets/` to a GitHub Release:

- `John Smith Legacy 26.2 v4.zip` — Java pack
- `John Smith Legacy Bedrock 26.30.mcpack` — Bedrock pack

The `release-assets/` directory is deliberately excluded by `.gitignore`. This keeps the large binary files out of Git history while allowing them to be attached to a GitHub Release.

## Quick setup with GitHub CLI

Open PowerShell or Terminal inside this folder and run:

```bash
git init
git add .
git commit -m "Initial SpawnCamp resource-pack repository"
git branch -M main
gh repo create SpawnCamp-Resource-Packs --public --source=. --remote=origin --push
```

Then publish the resource-pack files as a release:

### Windows PowerShell

```powershell
./publish-release.ps1
```

### Linux/macOS

```bash
chmod +x publish-release.sh
./publish-release.sh
```

The scripts create the release tag `resource-packs-2026-07` and upload both original files.

## Java server setup in AMP

After publishing the release, enter the Java resource-pack URL using this format:

```text
https://github.com/YOUR-GITHUB-USERNAME/SpawnCamp-Resource-Packs/releases/latest/download/John%20Smith%20Legacy%2026.2%20v4.zip
```

AMP settings:

```text
Require Resource Pack: OFF while testing
Resource Pack URL:     the direct GitHub Release URL above
Resource Pack Hash:    834755c2c42f16252793b863fd9d13a071cb4e13
```

Suggested prompt:

```json
{"text":"This server uses the John Smith Legacy Resource Pack.","color":"gold"}
```

The Java pack is labelled for Minecraft **26.2**, while the current SpawnCamp Paper server may still be on **26.1.2**. Keep the pack optional until compatibility has been tested or the server is updated to a matching stable release.

## Bedrock setup through Geyser

The Bedrock file does not need a public URL for normal Geyser use. Upload the original file directly to:

```text
/plugins/Geyser-Spigot/packs/John Smith Legacy Bedrock 26.30.mcpack
```

Restart the Minecraft server after uploading it. Geyser will offer the pack to connecting Bedrock players.

## Checksums

```text
Java SHA-1:   834755c2c42f16252793b863fd9d13a071cb4e13
Bedrock SHA-1: c31de2967feb3eba735559829ec5f642fe708a43
```
