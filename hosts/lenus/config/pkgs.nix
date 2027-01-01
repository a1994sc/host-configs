{
  pkgs,
  inputs,
  system,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    # keep-sorted start block=yes case=no remove_duplicates=yes
    btrfs-assistant
    devenv
    docker-compose
    duf
    git
    inputs.disko.packages.${system}.default
    inputs.nix-alien.packages.${system}.nix-alien
    pass
    pcmciaUtils
    pcsc-tools
    solaar
    wget
    yubikey-manager
    yubikey-personalization
    yubioath-flutter
    # keep-sorted end
  ];
  programs.nix-ld.enable = true;
}
