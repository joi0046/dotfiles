# hosts/arch-linux/system.nix
{...}: {
  imports = [
    ./pacman.nix
  ];

  nixpkgs.hostPlatform = "x86_64-linux";
  system-manager.allowAnyDistro = true;
}
