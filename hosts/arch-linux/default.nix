{ inputs, lib, ... }:

let
  packages = import ./packages.nix;
  packageArgs = lib.escapeShellArgs packages;
in
{
  imports = [
    # ./nix-gc.nix
    ./docker.nix
    ./sddm/sddm.nix
    ./bootvine.nix
  ];

  # Arch Linux 上で Nix 製の GUI アプリ（Zed など）の GPU ドライバを解決する
  targets.genericLinux = {
    enable = true;
    nixGL = {
      packages = inputs.nixgl.packages;
      defaultWrapper = "mesa";
    };
  };

  home.activation.installPacmanPackages =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      export PATH="/usr/bin:/bin:$PATH"

      # Verify that Pacman's local database is accessible.
      if ! /usr/bin/pacman -Q >/dev/null 2>&1; then
        echo "Error: Pacman local database is unavailable."
        exit 1
      fi

      missing=()

      # Detect packages that are not installed.
      for package in ${packageArgs}; do
        if ! /usr/bin/pacman -Q "$package" >/dev/null 2>&1; then
          missing+=("$package")
        fi
      done

      # Install only missing packages.
      if [ "''${#missing[@]}" -gt 0 ]; then
        echo "Installing missing packages: ''${missing[*]}"

        $DRY_RUN_CMD /usr/bin/sudo /usr/bin/pacman \
          -S --needed --noconfirm "''${missing[@]}" || {
            echo "Error: Pacman package installation failed."
            exit 1
          }
      else
        echo "All declared Pacman packages are installed."
      fi
    '';
}

