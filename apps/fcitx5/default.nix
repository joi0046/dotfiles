
{ inputs, pkgs, ... }:

{
  imports = [
    inputs.nix-hazkey.homeModules.hazkey
  ];

  services.hazkey.enable = true;

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";

    fcitx5 = {
      waylandFrontend = true;

      addons = with pkgs; [
        fcitx5-gtk
        fcitx5-mozc
      ];
    };
  };

  home.sessionVariables = {
    XMODIFIERS = "@im=fcitx";
    GTK_IM_MODULE = "fcitx";
    QT_IM_MODULE = "fcitx";
    SDL_IM_MODULE = "fcitx";
    GLFW_IM_MODULE = "ibus";
  };

  xdg = {
    autostart.enable = true;
    desktopEntries.fcitx5 = {
      name = "Fcitx5";
      exec = "${pkgs.fcitx5}/bin/fcitx5 -d";
      terminal = false;
      categories = [ "System" ];
    };

    configFile."autostart/org.fcitx.Fcitx5.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=Fcitx 5
      Hidden=true
    '';
  };
}

