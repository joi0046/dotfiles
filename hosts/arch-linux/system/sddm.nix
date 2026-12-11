{ lib, pkgs, username, ... }:
let
  sddmConf = pkgs.writeText "sddm-theme.conf" ''
    [Theme]
    Current=silent

    [General]
    DisplayServer=wayland
    GreeterEnvironment=QT_WAYLAND_SHELL_INTEGRATION=layer-shell
  '';

  customBg = ../../../assets/wallpapers/wallpaper.jpg;
  customThemeConf = ./sddm-custom.conf;
in
{
  environment.etc."sddm.conf.d/theme.conf" = {
    source = sddmConf;
    replaceExisting = true;
  };

  systemd.services.sddm-theme-setup = {
    enable = true;
    description = "Install SDDM silent theme assets";
    wantedBy = [ "system-manager.target" ];
    after = [ "install-pacman-packages.service" ];
    serviceConfig.Type = "oneshot";
    script = ''
      set -eu
      export PATH="/usr/bin:/bin:$PATH"

      if ! /usr/bin/pacman -Q sddm-silent-theme >/dev/null 2>&1; then
        if command -v yay >/dev/null 2>&1; then
          /usr/bin/runuser -u ${lib.escapeShellArg username} -- yay -S --needed --noconfirm sddm-silent-theme
        elif command -v paru >/dev/null 2>&1; then
          /usr/bin/runuser -u ${lib.escapeShellArg username} -- paru -S --needed --noconfirm sddm-silent-theme
        else
          echo "sddm-silent-theme is not installed and no AUR helper was found."
          exit 1
        fi
      fi

      THEME_DIR="/usr/share/sddm/themes/silent"
      if [ -d "$THEME_DIR" ]; then
        /usr/bin/install -m 644 ${customBg} "$THEME_DIR/backgrounds/bg.jpg"
        /usr/bin/install -m 644 ${customThemeConf} "$THEME_DIR/configs/custom.conf"
        /usr/bin/sed -i 's|^ConfigFile=.*|ConfigFile=configs/custom.conf|' "$THEME_DIR/metadata.desktop"
      fi
    '';
  };
}
