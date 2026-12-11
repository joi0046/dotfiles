{ lib, ... }:
let
  packages = [
    "discord"
    "bootvine"
    "docker"
    "docker-compose"
  ];
  packageArgs = lib.escapeShellArgs packages;
in
{
  systemd.services.install-pacman-packages = {
    enable = true;
    description = "Install declared pacman packages";
    wantedBy = [ "system-manager.target" ];
    serviceConfig.Type = "oneshot";
    script = ''
      set -eu
      export PATH="/usr/bin:/bin:$PATH"

      if ! /usr/bin/pacman -Q >/dev/null 2>&1; then
        echo "Error: Pacman local database is unavailable."
        exit 1
      fi

      missing=()
      for package in ${packageArgs}; do
        if ! /usr/bin/pacman -Q "$package" >/dev/null 2>&1; then
          missing+=("$package")
        fi
      done

      if [ "''${#missing[@]}" -gt 0 ]; then
        echo "Installing missing packages: ''${missing[*]}"
        /usr/bin/pacman -S --needed --noconfirm "''${missing[@]}"
      else
        echo "All declared Pacman packages are installed."
      fi
    '';
  };
}
