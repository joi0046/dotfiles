
{ lib, ... }:

{
  home.activation.setupBootvine =
    lib.hm.dag.entryAfter [ "installPacmanPackages" ] ''
      if ! /usr/bin/pacman -Q bootvine >/dev/null 2>&1; then
        echo "Bootvine is not installed. Skipping setup."
        exit 0
      fi

      # Enable boot and shutdown services.
      for svc in bootvine.service bootvine-shutdown.service; do
        if ! /usr/bin/systemctl is-enabled "$svc" >/dev/null 2>&1; then
          $DRY_RUN_CMD /usr/bin/sudo /usr/bin/systemctl enable "$svc" || {
            echo "Error: Failed to enable $svc"
            exit 1
          }
        fi
      done
    '';
}
