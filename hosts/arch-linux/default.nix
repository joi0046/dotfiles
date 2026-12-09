{ lib, ... }:

let
  packages = import ./packages.nix;
  packageArgs = lib.escapeShellArgs packages;
in
{

  imports = [
    #./nix-gc.nix
    ./docker.nix
    ./sddm/sddm.nix
  ];

  home.activation.installPacmanPackages =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      export PATH="/usr/bin:/bin:$PATH"

      missing=()

      for package in ${packageArgs}; do
        if ! /usr/bin/pacman -Q "$package" >/dev/null 2>&1; then
          missing+=("$package")
        fi
      done

      if [ "''${#missing[@]}" -gt 0 ]; then
        $DRY_RUN_CMD /usr/bin/sudo /usr/bin/pacman -S --needed --noconfirm "''${missing[@]}"
      fi
    '';
}
