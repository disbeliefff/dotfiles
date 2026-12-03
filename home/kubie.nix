{ pkgs, ... }:

let
  yamlFormat = pkgs.formats.yaml { };
in
{
  home.file.".kube/kubie.yaml".source = yamlFormat.generate "kubie.yaml" {
    shell = "fish";
    default_editor = "vim";

    configs = {
      include = [
        "~/.kube/configs/*.yml"
        "~/.kube/configs/*.yaml"
      ];
      exclude = [ "~/.kube/kubie.yaml" ];
    };

    prompt = {
      disable = false;
      show_depth = true;
      zsh_use_rps1 = false;
      fish_use_rprompt = false;
      xonsh_use_right_prompt = false;
    };

    behavior = {
      validate_namespaces = true;
      print_context_in_exec = "auto";
      allow_multiple_context_patterns = false;
    };

    hooks = {
      start_ctx = ''
        echo -en "\033]1; `kubie info ctx`|`kubie info ns` \007"
      '';
      stop_ctx = ''
        echo -en "\033]1; $SHELL \007"
      '';
    };

    fzf = {
      mouse = true;
      reverse = false;
      ignore_case = false;
      info_hidden = false;
      height = "50%";
      prompt = "> ";
      color = "dark";
    };
  };
}
