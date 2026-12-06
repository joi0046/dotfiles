{ ... }:

{

  programs.git = {
    enable = true;
    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = true;

      include.path = "~/work/dotfile/apps/git/gitconfig.local"; #gitのconfig file読み取り
    };
  };
}
