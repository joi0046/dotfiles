{ ... }:

{
  programs.git = {
    enable = true;
    signing = {
      format = "ssh";
      signByDefault = true;
    };

    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;

      credential.helper = "!gh auth git-credential";

      include.path = "~/work/dotfiles/apps/git/gitconfig.local";
    };
  };
}
