{ pkgs, ... }:

{
  home.packages = [ pkgs.swayosd ];

  systemd.user.services.swayosd = {
    Unit = {
      Description = "SwayOSD Server";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${pkgs.swayosd}/bin/swayosd-server";
      Restart = "on-failure";
      RestartSec = 2;
    };

    Install.WantedBy = [ "graphical-session.target" ];
  };
}
