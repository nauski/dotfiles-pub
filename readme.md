# Readme


## ✅ NixOS System Recovery Using Flakes (Working Procedure)

---

### 💡 Context

- NixOS system was unbootable, stuck in firmware loop
- Flake-based setup located in: `/home/example/.dotfiles`
- System rebuilds failed with missing `/nix/store/...` paths
- Commands like `ls`, `bash`, `rm` were missing or broken
- `nixos-enter` and `chroot` did not work
- Multiple failed attempts were made using other approaches

---

### ✅ Working Recovery Steps

#### 1. Boot into NixOS LiveCD

Use any recent version of the NixOS installation ISO.

---

#### 2. Mount Root and Boot Partitions

Replace the device names with the correct ones for your system:

```bash
sudo mount /dev/nvme0n1p2 /mnt         # root partition
sudo mount /dev/nvme0n1p1 /mnt/boot    # boot/EFI partition

export NIX_CONFIG="experimental-features = nix-command flakes download-buffer-size = 500000000"

sudo nixos-install --flake /mnt/home/example/.dotfiles#nixos
sudo reboot
```

# Log of explosions


3/2025

---

## 🩺 Postmortem: What Caused This Nightmare

The original problem started with this error:

```
error: path '/nix/store/bazvs4gr1zlifqsjkcddm02giidnbgmh-linux-6.13.7-modules-shrunk/lib' is not in the Nix store
```

### 🔍 Diagnosis:

- This meant the current system or kernel pointed to a **garbage-collected or broken store path**.
- Manual attempts to `nix-store --delete` failed because the derivations were still referenced.

### 🔥 Contributing Factors:

1. **Kernel version 6.13.7** was no longer in the store, but still referenced.
2. Changing kernel to `linuxPackages_latest` or `linuxPackages_6_1` caused full rebuilds from source.
3. These rebuilds **failed due to disk space** (especially BTF-related failures), despite having 100s of GBs available. The actual issue was due to Nix temp locations like `.rw-store` or `download-buffer`.
4. Some builds partially succeeded, creating broken `/run/current-system`, which broke basic commands like `ls`, `rm`, `nixos-enter`, etc.
5. Reboot led to an unbootable system showing "Reboot into firmware interface".
6. Attempts to chroot or `nixos-enter` failed due to missing shell binaries and broken permissions.

### ✅ Resolution:

- **Clean LiveCD start** with just the mounted `/` and `/boot`,
- **Proper export of experimental features and increased buffer**,
- Pointing flake to **valid and working commit**,
- And **running nixos-install normally** was enough to repair the system.

---

You're back in business. 🎉



