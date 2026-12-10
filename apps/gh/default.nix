{...}: {
  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "ssh";
    };
  };

  programs.zsh.initContent = ''
    if [ -f "$HOME/work/dotfiles/apps/gh/gh.local" ]; then
      source "$HOME/work/dotfiles/apps/gh/gh.local"
    fi
  '';
}
