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

    brews = [
      "colima"
      "docker"
      "docker-buildx"
      "docker-compose"
      "docker-credential-helper"
    ];

    casks = [
      "bitwarden"
      # "cmux"
      "firefox"
      "gcloud-cli"
      "ghostty"
      "openlogi"
      "rectangle"
      "spotify"
      # "steam"
      "tailscale-app"
      "telegram"
      "winbox"
      "zen"
      "zed"
      "rex-app"
    ];

    # masApps = {
    #   Xcode = 497799835;
    # };
  };
}
