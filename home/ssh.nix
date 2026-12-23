{ config, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = [
      "${config.home.homeDirectory}/.colima/ssh_config"
      "${config.home.homeDirectory}/.ssh/config.local"
    ];

    # macOS 27 ssh can fail with "Undefined error: 0" when
    # Network.framework rejects a LAN connection without a timeout.
    settings."*".ConnectTimeout = 10;
  };
}
