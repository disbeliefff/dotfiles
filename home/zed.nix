{ ... }:

{
  programs.zed-editor = {
    enable = true;
    package = null;
    mutableUserSettings = false;
    extensions = [ "nix" ];

    userSettings = {
      cli_default_open_behavior = "existing_window";
      autosave = "on_focus_change";
      ui_font_family = "JetBrainsMono Nerd Font Mono";
      ui_font_size = 12;
      buffer_font_family = "JetBrainsMono Nerd Font Mono";
      buffer_font_size = 13;
      icon_theme = "Zed (Default)";

      theme = {
        mode = "dark";
        light = "Rosé Pine Dawn";
        dark = "Rosé Pine";
      };

      outline_panel.dock = "left";
      collaboration_panel.dock = "left";
      git_panel.dock = "left";

      agent = {
        dock = "right";
        favorite_models = [ ];
        model_parameters = [ ];
      };

      tab_bar.show = false;
      toolbar.quick_actions = false;

      title_bar = {
        show_onboarding_banner = false;
        show_project_items = false;
        show_branch_name = true;
        show_user_menu = false;
        show_user_picture = false;
        show_sign_in = false;
      };

      project_panel = {
        dock = "left";
        default_width = 350;
        hide_root = true;
        auto_fold_dirs = false;
        sticky_scroll = false;
        scrollbar.show = "never";
      };

      file_types = {
        Helm = [
          "**/templates/**/*.yaml"
          "**/templates/**/*.yml"
          "**/values*.yaml"
          "**/Chart.yaml"
        ];
        "Go Text Template" = [ "**/*.tmpl" ];
        Jinja2 = [ "**/*.j2" ];
      };

      languages.YAML.enable_language_server = false;

      lsp = {
        yaml-language-server.settings.yaml = {
          schemaStore.enable = false;
          validate = false;
        };
        typescript-language-server.initialization_options.typescript = {
          tsdk = "node_modules/typescript/lib";
        };
      };
    };
  };
}
