# Alien Codex Pet v5.2

[简体中文](README.md)

A tiny biomechanical alien companion for ChatGPT / Codex Desktop. This independent fan-made pet package brings the original v5.2 sprite artwork to both macOS and Windows.

<p align="center">
  <img src="previews/animation.gif" width="192" alt="Alien Codex Pet animation preview" />
</p>

## Features

- Original transparent v5.2 artwork with all source animation pixels preserved.
- V2 sprite atlas with nine standard animation state rows, sixteen directional poses, and a neutral frame.
- Native macOS shell and Windows PowerShell installers without additional runtimes.
- Repeatable installation and optional backup of an existing pet before replacement.

[Preview all sprite states](previews/sprite-states.jpg).

## Installation

Download and extract the appropriate ZIP from the [latest release](https://github.com/Athena314159/alien-codex-pet/releases/latest). Use a ChatGPT / Codex desktop client that supports V2 custom pets, with Pets enabled for your account.

**macOS**

```sh
sh ./install-macos.sh
# To replace an existing installation:
sh ./install-macos.sh --replace
```

**Windows (PowerShell)**

```powershell
.\install-windows.ps1
# To replace an existing installation:
.\install-windows.ps1 -Replace
```

If Windows blocks a downloaded script, inspect it first and use a process-scoped invocation if needed.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\install-windows.ps1
```

Open **Settings → Pets**, refresh or restart the desktop client, select **Alien Codex Pet v5.2**, and use Show pet or `/pet`.

## Manual installation

Copy the `alien-codex-pet/` asset directory to your Codex home's `pets/` folder.

| Platform | Default destination |
| --- | --- |
| macOS | `~/.codex/pets/alien-codex-pet/` |
| Windows | `%USERPROFILE%\.codex\pets\alien-codex-pet\` |

Use your configured `CODEX_HOME` if applicable. The folder should contain `pet.json` and `spritesheet.png` directly. A Windows client configured to use WSL may read a different path.

You may also paste this link into a browser address bar to open the desktop installation flow. See the [official install command](https://learn.chatgpt.com/docs/app/commands#pets).

```text
codex://pets/install?name=Alien%20Codex%20Pet%20v5.2&imageUrl=https%3A%2F%2Fraw.githubusercontent.com%2FAthena314159%2Falien-codex-pet%2Fmain%2Falien-codex-pet%2Fspritesheet.png&spriteVersionNumber=2
```

## Update, removal and troubleshooting

An identical installation is skipped. The replacement option backs up the previous directory under `pet-backups/` in Codex home. Select a different pet, exit the app and move the installed folder out of the `pets/` directory to remove the local package. A separately created cloud pet must be managed through the app.

The source V2 pet and its local display were verified on macOS. The packaging targets Windows using its documented native Codex directory; Windows desktop rendering still requires a real Windows test. The PowerShell installer passed a functional test under PowerShell 7.5.4 on macOS, and the repository includes native Windows and macOS installer CI checks.

Cloud migration and synchronization are controlled by the desktop client. If thumbnails repeatedly disappear, check the client's network connection, refresh the picker, and restart the app. The installers operate on the pet asset directory and do not distribute account-specific state or private database changes.

## Sprite atlas

- Format: transparent RGBA PNG
- Size: 1536 × 2288 pixels
- Layout: 8 columns × 11 rows, 192 × 208 pixels per cell
- 73 required animation frames, plus one neutral frame
- Local ID: `alien-codex-pet`

Official references: [Pets](https://learn.chatgpt.com/docs/pets), [desktop commands](https://learn.chatgpt.com/docs/app/commands), [Windows](https://learn.chatgpt.com/docs/windows/windows-app).

## License

[MIT](LICENSE) covers original code, documentation and artwork that the maintainers have the right to license. All third-party character, franchise, and trademark rights remain with their respective holders. This is an independent fan project unaffiliated with OpenAI or the relevant film rights holders.
