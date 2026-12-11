{...}:

{
  programs.zsh.shellAliases = {
    ".." = "cd ..";
    c = "clear";

    nf = "fastfetch";
    pf = "fastfetch";
    ff = "fastfetch";

    gs = "git status";
    ga = "git add";
    gc = "git commit -m";
    gp = "git push";
    gpl = "git pull";

    hms = "nh home switch";
    hmb = "nh home build";
    sys-switch = "nix run 'github:numtide/system-manager' -- switch --sudo --flake ~/work/dotfiles";
  };
}
