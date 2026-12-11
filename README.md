# dotfiles
my nix dotfiles

## 適用

ユーザー設定（Home Manager）とシステム設定（system-manager）は別コマンドで適用する。システム側を先に当てる。

    sys-switch   # system-manager: pacman パッケージ, docker, bootvine, sddm
    hms          # Home Manager

- `sys-switch` = `nix run 'github:numtide/system-manager' -- switch --sudo --flake ~/work/dotfiles`
- `hms` = `nh home switch`
