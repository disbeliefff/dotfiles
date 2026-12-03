{ ... }:

{
  programs.ghostty = {
    enable = true;
    package = null;
    enableFishIntegration = false;

    settings = {
      theme = "Rose Pine";
      font-family = "JetBrainsMono Nerd Font Mono";
      font-size = 14;
      copy-on-select = true;
      shell-integration = "fish";
      shell-integration-features = "sudo, title, ssh-env";
    };
  };
}
