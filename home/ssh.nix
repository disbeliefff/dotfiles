{ config, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = [
      "${config.home.homeDirectory}/.colima/ssh_config"
      "${config.home.homeDirectory}/.ssh/config.local"
    ];
  };
}
