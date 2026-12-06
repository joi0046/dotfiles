{ lib, ... }:

{
  home.activation.setupBootvine =
    lib.hm.dag.entryAfter [ "installPacmanPackages" ] ''
      if /usr/bin/pacman -Q bootvine >/dev/null 2>&1; then
        # 1. systemd サービスの有効化
        for svc in bootvine.service bootvine-shutdown.service; do
          if ! /usr/bin/systemctl is-enabled "$svc" >/dev/null 2>&1; then
            $DRY_RUN_CMD /usr/bin/sudo /usr/bin/systemctl enable "$svc"
          fi
        done

        # 2. mkinitcpio.conf に sd-bootvine が無ければ追記して initramfs を再生成
        if [ -f /etc/mkinitcpio.conf ] && ! /usr/bin/grep -Eq '^HOOKS=.*\bsd-bootvine\b' /etc/mkinitcpio.conf; then
          # systemd フックが使われている場合のみ安全に挿入する
          if /usr/bin/grep -Eq '^HOOKS=.*\bsystemd\b' /etc/mkinitcpio.conf; then
            $DRY_RUN_CMD /usr/bin/sudo /usr/bin/sed -i -E 's/^(HOOKS=\(.*\bsystemd)\b/\1 sd-bootvine/' /etc/mkinitcpio.conf
            $DRY_RUN_CMD /usr/bin/sudo /usr/bin/mkinitcpio -P
          else
            echo "Warning: 'systemd' hook not found in /etc/mkinitcpio.conf; skipping sd-bootvine setup."
          fi
        fi
      fi
    '';
}

