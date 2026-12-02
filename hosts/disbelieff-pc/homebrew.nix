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
      autoUpdate = true;
      cleanup = "zap";
    };

    taps = [
      "can1357/tap"
    ];

    brews = [
      "can1357/tap/omp"
    ];

    casks = [
      "bitwarden"
      "firefox"
      "gcloud-cli"
      "ghostty"
      "openlogi"
      "orbstack"
      "rectangle"
      "spotify"
      "steam"
      "tailscale-app"
      "telegram"
      "winbox"
      "zed"
    ];
  };
}
