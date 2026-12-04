{ ... }:

{
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      "com.apple.swipescrolldirection" = false;
    };

    # Avoid competing with AeroSpace's window management.
    WindowManager = {
      GloballyEnabled = false;
      EnableTilingByEdgeDrag = false;
      EnableTopTilingByEdgeDrag = false;
      EnableTilingOptionAccelerator = false;
    };

    dock = {
      autohide = true;
      orientation = "bottom";
      tilesize = 43;
      largesize = 16;
      wvous-br-corner = 14; # Quick Note
      mru-spaces = false;
      expose-group-apps = true;
      persistent-apps = [
        "/Applications/Firefox.app"
        "/Applications/Ghostty.app"
        "/Applications/cmux.app"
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
