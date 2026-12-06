{ ... }:

{
  services.ssh-agent.enable = true;

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*" = {
      AddKeysToAgent = "yes";
    };
  };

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
