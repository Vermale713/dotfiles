# NixOS WSL dotfiles

This repository configures the `desktop` NixOS-WSL distro. To replace that distro while keeping this configuration, use the reinstall steps below.

## Reinstall NixOS-WSL

The unregister step permanently deletes the distro, including its home directory and Nix store. Back up anything you want to keep before running it. You can restore selected files afterward without restoring the old Nix store.

### 1. Back up the configuration and SOPS key

In PowerShell, make a backup directory and export the distro:

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\NixOS-backup"
wsl --export NixOS "$env:USERPROFILE\NixOS-backup\NixOS.tar"
```

Also copy the dotfiles repository and SOPS age key outside WSL. The age key is needed to decrypt the SSH secrets in this repository:

```powershell
Copy-Item "\\wsl.localhost\NixOS\home\vermale\.dotfiles" `
  "$env:USERPROFILE\NixOS-backup\dotfiles" -Recurse
Copy-Item "\\wsl.localhost\NixOS\home\vermale\.config\sops\age\keys.txt" `
  "$env:USERPROFILE\NixOS-backup\age-keys.txt"
```

Check that `NixOS.tar`, `dotfiles`, and `age-keys.txt` exist in the backup directory before continuing. Copy any other files you need from `/home/vermale` as well.

### 2. Remove and reinstall the distro

Download `nixos.wsl` from the [latest NixOS-WSL release](https://github.com/nix-community/NixOS-WSL/releases/latest). Then, in PowerShell, unregister the old distro and install the downloaded image:

```powershell
wsl --unregister NixOS
wsl --install --from-file "$env:USERPROFILE\Downloads\nixos.wsl" --name NixOS
```

**`wsl --unregister NixOS` permanently deletes the old distro.** Only run it after verifying your backups. The `.wsl` installer requires WSL 2.4.4 or newer; see the [NixOS-WSL installation guide](https://github.com/nix-community/NixOS-WSL/blob/main/docs/src/install.md) for other installation methods.

### 3. Apply this configuration

Start the new distro and restore or clone the repository somewhere accessible inside it. The initial NixOS-WSL user is `nixos`; this configuration switches the default user to `vermale` when activated.

Before rebuilding, restore the SOPS age key to the path expected by this configuration:

```sh
sudo install -D -m 600 \
  /mnt/c/Users/<windows-user>/NixOS-backup/age-keys.txt \
  /home/vermale/.config/sops/age/keys.txt
```

Replace `<windows-user>` with your Windows account name. Then apply the `desktop` configuration from the restored repository:

```sh
sudo nixos-rebuild switch --flake /path/to/.dotfiles#desktop
```

The flake pins NixOS 26.11. Keep `system.stateVersion` at the value recorded in the host configuration when restoring existing data; it is a compatibility baseline, not the release selector.
