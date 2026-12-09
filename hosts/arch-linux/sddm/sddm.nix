{ lib, pkgs, ... }:

let
  sddmConf = pkgs.writeText "sddm-theme.conf" ''
    [Theme]
    Current=silent

    [General]
    DisplayServer=wayland
    GreeterEnvironment=QT_WAYLAND_SHELL_INTEGRATION=layer-shell
  '';

  customBg = ../../../assets/wallpapers/wallpaper.jpg;
  customThemeConf = ./custom.conf;
in
{
  home.activation.setupSilentSDDM =
    lib.hm.dag.entryAfter [ "installPacmanPackages" ] ''
      export PATH="/usr/bin:/bin:$PATH"

      # 1. AURから sddm-silent-theme をインストール
      if ! /usr/bin/pacman -Q sddm-silent-theme >/dev/null 2>&1; then
        if command -v yay >/dev/null 2>&1; then
          $DRY_RUN_CMD yay -S --needed --noconfirm sddm-silent-theme
        elif command -v paru >/dev/null 2>&1; then
          $DRY_RUN_CMD paru -S --needed --noconfirm sddm-silent-theme
        fi
      fi

      # 2. /etc/sddm.conf.d/theme.conf の作成・更新
      if [ ! -f /etc/sddm.conf.d/theme.conf ] || ! cmp -s "${sddmConf}" /etc/sddm.conf.d/theme.conf; then
        $DRY_RUN_CMD /usr/bin/sudo /usr/bin/mkdir -p /etc/sddm.conf.d
        $DRY_RUN_CMD /usr/bin/sudo /usr/bin/install -m 644 "${sddmConf}" /etc/sddm.conf.d/theme.conf
      fi

      # 3. カスタム背景（.jpg）と設定ファイルの配置
      THEME_DIR="/usr/share/sddm/themes/silent"
      if [ -d "$THEME_DIR" ]; then
        $DRY_RUN_CMD /usr/bin/sudo /usr/bin/install -m 644 "${customBg}" "$THEME_DIR/backgrounds/bg.jpg"
        $DRY_RUN_CMD /usr/bin/sudo /usr/bin/install -m 644 "${customThemeConf}" "$THEME_DIR/configs/custom.conf"
        $DRY_RUN_CMD /usr/bin/sudo /usr/bin/sed -i 's|^ConfigFile=.*|ConfigFile=configs/custom.conf|' "$THEME_DIR/metadata.desktop"
      fi
    '';
}
