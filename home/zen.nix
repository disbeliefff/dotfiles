{ config, pkgs, ... }:

let
  # Zen has no UI setting for chrome font/icon size; userChrome.css is the hook.
  userChrome = pkgs.writeText "zen-userChrome.css" ''
    /* Installed by home-manager: home/zen.nix. */

    /* Sidebar tab labels (macOS default: 1.25rem = 20px). */
    :root {
      --zen-tabs-macos-font-size: 12px !important;
    }

    /* Tab favicons (Firefox default: 16px). */
    #tabbrowser-tabs .tab-icon-image {
      width: 12px !important;
      height: 12px !important;
    }

    /* Zen essentials icons (default: 14px). */
    #zen-essentials .tab-icon-image {
      width: 12px !important;
      height: 12px !important;
    }

    /* Workspace title. */
    .zen-current-workspace-indicator-name {
      font-size: 12px !important;
    }

    /* Settings window: 12px everywhere. */
    :root {
      --zen-settings-font-size-title: 12px !important;
      --zen-settings-font-size-heading: 12px !important;
      --zen-settings-font-size-body: 12px !important;
      --zen-settings-font-size-small: 12px !important;
      --zen-settings-win-font-size-title: 12px !important;
      --zen-settings-win-font-size-heading: 12px !important;
    }
  '';

  userJs = pkgs.writeText "zen-user.js" ''
    user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
  '';
in
{
  # Zen profiles are created at runtime, so home.file cannot target them:
  # push the stylesheet into every existing profile on activation.
  home.activation.zenUserChrome = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    zen_profiles="$HOME/Library/Application Support/zen/Profiles"
    if [ -d "$zen_profiles" ]; then
      for profile in "$zen_profiles"/*/; do
        mkdir -p "$profile/chrome"
        ln -sfn ${userChrome} "$profile/chrome/userChrome.css"
        ln -sfn ${userJs} "$profile/user.js"
      done
    fi
  '';
}
