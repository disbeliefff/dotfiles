{ username, ... }:

{
  nix-homebrew = {
    enable = true;
    enableRosetta = false;
    user = username;
    autoMigrate = true;
  };

  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none";
    };

    casks = [
      "bitwarden"
      "cmux"
      "firefox"
      "gcloud-cli"
      "ghostty"
      "openlogi"
      "orbstack"
      "rectangle"
      "spotify"
      # "steam"
      "tailscale-app"
      "telegram"
      "winbox"
      "zed"
    ];
  };
}
