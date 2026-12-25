{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  modelsFile = (pkgs.formats.yaml { }).generate "omp-models.yml" {
    providers = {
      google.apiKey = "!${pkgs.coreutils}/bin/cat ${lib.escapeShellArg config.sops.secrets.gemini-api-key.path}";
      opencode-go.apiKey = "!${pkgs.coreutils}/bin/cat ${lib.escapeShellArg config.sops.secrets.opencode-api-key.path}";
    };
  };
in

{
  imports = [ inputs.omp.homeManagerModules.default ];

  programs.omp = {
    enable = true;
    package = pkgs.omp;

    settings = {
      modelRoles = {
        smol = "openai-codex/gpt-6.1-sol";
        default = "opencode-go/deepseek-v4.1-flash:high";
        slow = "google/gemini-4-hydrogen";
      };
      cycleOrder = [
        "default"
        "slow"
      ];

      setupVersion = 3;
      theme.dark = "dark-rose-pine";
      bash.enabled = true;

      statusLine = {
        preset = "ascii";
        separator = "powerline-thin";
        contextLine = "embedded";
        sessionAccent = true;
        transparent = false;
        compactThinkingLevel = false;
        showHookStatus = true;
      };

      images.autoResize = true;
      hideThinkingBlock = true;
      dev.autoqaConsent = "granted";

      codexResets = {
        autoRedeem5h = "yes";
        autoRedeemWeekly = "yes";
      };
    };
  };

  home.activation.ompModels = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "$HOME/.omp/agent"
    run install -m 600 ${modelsFile} "$HOME/.omp/agent/models.yml"
  '';

  home.activation.ompCmuxHooks = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -x /Applications/cmux.app/Contents/Resources/bin/cmux ]; then
      export PATH=${lib.makeBinPath [ config.programs.omp.package ]}:$PATH
      run /Applications/cmux.app/Contents/Resources/bin/cmux hooks setup omp --yes
    fi
  '';
}
