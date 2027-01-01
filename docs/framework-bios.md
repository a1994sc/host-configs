# Framework 13 BIOS

The `lenus` host is a Framework Laptop 13 (AMD Ryzen 7040 series: Ryzen 7 7840U, Radeon 780M).
Most of the tuning lives in Nix (`hosts/lenus/config/framework.nix` and the `framework-13-7040-amd` module from `nixos-hardware`), but a few settings only exist in the BIOS and have to be set by hand.

Press `F2` while the Framework logo is showing to enter the BIOS setup.

## Settings

| Setting                   | Value                | Why                                                    |
| ------------------------- | -------------------- | ------------------------------------------------------ |
| iGPU Memory Configuration | `UMA_Game_Optimized` | Gives the GPU 4 GB of dedicated VRAM instead of 512 MB |
| Enforce Secure Boot       | Disabled             | `lenus` boots with an unsigned `systemd-boot`          |
| Battery Charge Limit      | Optional, e.g. 80%   | Less battery wear when the laptop lives on a dock      |

### iGPU memory

The 780M has no memory of its own; the BIOS carves its VRAM out of system RAM at boot.
On `Auto` it only reserves 512 MB, and games that check for VRAM will lower their settings or refuse to start.
`UMA_Game_Optimized` reserves 4 GB. That RAM is gone for the rest of the system, which is fine on a machine with 32 GB or more.

Nothing in NixOS can change this, it is the one piece of "GPU at full power" that is not in the flake.

To check what the GPU got after a reboot:

```bash
# 536870912 = 512 MB (Auto), 4294967296 = 4 GB (UMA_Game_Optimized)
cat /sys/class/drm/card*/device/mem_info_vram_total
```

### Secure Boot

NixOS does not sign `systemd-boot` or its kernels, so with Secure Boot enforced the laptop will refuse to boot the install.
Turning it back on would need something like [lanzaboote](https://github.com/nix-community/lanzaboote), which this repo does not use.

### Battery charge limit

The limit is stored in the embedded controller, so it survives reinstalls.

## What the BIOS does not cover

The power limits of the CPU and GPU follow the platform profile, which is set from the OS, not the BIOS:

- the Plasma power slider, or `powerprofilesctl set performance`
- `gamemoderun %command%` as a Steam launch option, which switches to `performance` while the game runs
- LACT, for the GPU performance level

## Updating the BIOS

`fwupd` is enabled on `lenus`, so updates come through LVFS:

```bash
fwupdmgr refresh
fwupdmgr update
```

Check the BIOS settings again after an update, since an update can reset them to defaults.
