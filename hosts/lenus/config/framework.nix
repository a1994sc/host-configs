# Framework 13 (Ryzen 7 7840U / Radeon 780M / MT7922).
# Base tuning (amd_pstate=active, PSR hang workaround, fprintd, fwupd, fstrim,
# power-profiles-daemon) comes from nixos-hardware's framework-13-7040-amd.
_: {
  # keep-sorted start block=yes case=no
  hardware.enableRedistributableFirmware = true; # amdgpu, MT7922 and CPU microcode blobs
  hardware.framework.laptop13.audioEnhancement.enable = true; # speaker EQ
  # `gamemoderun %command%` switches the platform profile to performance for
  # the life of the game, which lifts the APU (CPU + GPU) power limits.
  programs.gamemode = {
    enable = true;
    settings.general.desiredprof = "performance";
  };
  # GUI/daemon exposing the GPU performance level and power profile.
  services.lact.enable = true;
  zramSwap.enable = true; # no swap device on this host
  # keep-sorted end
}
