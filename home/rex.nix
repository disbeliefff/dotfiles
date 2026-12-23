{ ... }:

{
  xdg.configFile = {
    "rex/init.lua".source = ../dotfiles/rex/init.lua;
    "rex/custom_actions/common.lua".source = ../dotfiles/rex/custom_actions/common.lua;
    "rex/custom_actions/dotfiles.lua".source = ../dotfiles/rex/custom_actions/dotfiles.lua;
    "rex/custom_actions/nix.lua".source = ../dotfiles/rex/custom_actions/nix.lua;
  };
}
