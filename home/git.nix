{ config, ... }:

{
  programs.git = {
    enable = true;
    package = null;

    settings = {
      user = {
        name = "disbeliefff";
        email = "sergeycrowler@gmail.com";
        signingKey = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
      };

      init.defaultBranch = "main";

      pull.rebase = true;
      rebase.autoStash = true;

      blame = {
        coloring = "highlightRecent";
        date = "relatively";
      };

      push = {
        autoSetupRemote = true;
        default = "current";
        followTags = true;
      };

      gpg.format = "ssh";
      commit.gpgsign = true;
    };
  };
}
