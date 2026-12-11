{ hostSystem, ... }: {
  imports = [
    ./pacman.nix
    ./packages.nix
    ./docker.nix
    ./bootvine.nix
    ./sddm.nix
  ];

  nixpkgs.hostPlatform = hostSystem;
  system-manager.allowAnyDistro = true;
}
