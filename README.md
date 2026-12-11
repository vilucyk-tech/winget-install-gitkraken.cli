# winget-install-gitkraken.cli

Installs [GitKraken CLI](https://github.com/gitkraken/gk-cli) (`gk`) on Windows (winget) and Linux (deb/rpm/archive).

## Windows (winget)

```powershell
winget install --id GitKraken.cli --exact
```

Or via the script:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
Unblock-File .\install.ps1
.\install.ps1
# optional pin:
.\install.ps1 -Version 3.1.0
```

## Linux

```bash
chmod +x install-gk.sh
./install-gk.sh                 # latest release
./install-gk.sh --dry-run       # show chosen asset, no install
./install-gk.sh --version v3.1.0
```

Detection uses `lsb_release` with `/etc/os-release` fallback (`.deb` / `.rpm` / archive).

## After installation

```bash
gk version
gk auth login
```

## CI

Push/PR runs ShellCheck on `install-gk.sh` and dry-run matrix (Ubuntu, Debian, Fedora, Arch) against a fixture release.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `winget` is not recognized | Install/update "App Installer" from Microsoft Store |
| `gk` not found after install | Open a new terminal |
| Script blocked by execution policy | `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then `Unblock-File .\install.ps1` |
| Linux: unknown distro | Script falls back to the archive asset under `$GK_PREFIX` (default `/usr/local/bin`) |

## See also

- [`chr/`](chr/README.md) — MikroTik RouterOS CHR virtual router in Hyper-V (`chr\New-ChrVm.ps1`).
