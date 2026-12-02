{
  self,
  pkgs,
  username,
  hostname,
  ...
}:

{
  nixpkgs = {
    hostPlatform = "aarch64-darwin";
    config.allowUnfree = true;
  };

  nix = {
    package = pkgs.lix;
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      extra-substituters = [ "https://cache.lix.systems" ];
      extra-trusted-public-keys = [
        "cache.lix.systems:aBnZUw8zA7H35Cz2RyKFVs3H4PlGTLawyY5KRbvJR8o="
      ];
    };
  };

  system = {
    primaryUser = username;
    stateVersion = 6;
    configurationRevision = self.rev or self.dirtyRev or null;
  };

  networking = {
    computerName = "Sergey’s MacBook Air";
    localHostName = hostname;
  };

  programs.fish.enable = true;
  environment.shells = [ pkgs.fish ];

  users.users.${username} = {
    home = "/Users/${username}";
    shell = pkgs.fish;
  };

  security.pam.services.sudo_local.touchIdAuth = true;

  fonts.packages = [
    pkgs.nerd-fonts.jetbrains-mono
  ];

  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      "com.apple.swipescrolldirection" = false;
    };

    dock = {
      autohide = true;
      orientation = "bottom";
      tilesize = 43;
      largesize = 16;
      wvous-br-corner = 14; # Quick Note
      persistent-apps = [
        "/Applications/Firefox.app"
        "/Applications/Ghostty.app"
        "/Applications/Zed.app"
        "/Applications/Bitwarden.app"
        "/Applications/Telegram.app"
        "/Applications/Spotify.app"
      ];
    };

    finder = {
      ShowExternalHardDrivesOnDesktop = true;
      ShowHardDrivesOnDesktop = false;
      ShowRemovableMediaOnDesktop = true;
    };

    trackpad = {
      Clicking = false;
      TrackpadRightClick = true;
      TrackpadThreeFingerDrag = false;
    };
  };
}
