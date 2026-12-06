{ ... }:

{
  programs.git = {
    enable = true;

    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;

      credential.helper = "!gh auth git-credential";

      include.path = "~/work/dotfiles/apps/git/gitconfig.local";
    };
  };
}
