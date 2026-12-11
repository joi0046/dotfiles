# hosts/arch-linux/system/pacman.nix
{...}: {
  environment.etc."pacman.conf" = {
    replaceExisting = true;
    text = ''
      #
      # /etc/pacman.conf
      # Managed by system-manager
      #

      [options]
      HoldPkg           = pacman glibc
      Architecture      = auto

      # Misc options
      Color
      ILoveCandy
      CheckSpace
      VerbosePkgLists
      ParallelDownloads = 5
      DownloadUser      = alpm

      # Signature checking
      SigLevel          = Required DatabaseOptional
      LocalFileSigLevel = Optional

      #
      # REPOSITORIES
      #
      [core]
      Include = /etc/pacman.d/mirrorlist

      [extra]
      Include = /etc/pacman.d/mirrorlist

      #[multilib]
      #Include = /etc/pacman.d/mirrorlist

      # Custom repositories
      Include = /etc/pacman.d/artcraft.conf
    '';
  };
}
