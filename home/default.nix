{
  pkgs,
  username,
  ...
}:

{
  imports = [
    ./fish.nix
    ./ghostty.nix
    ./zed.nix
  ];

  home = {
    inherit username;
    homeDirectory = "/Users/${username}";
    stateVersion = "26.11";

    sessionPath = [
      "$HOME/kubectl-plugins"
      "$HOME/.cargo/bin"
      "$HOME/go/bin"
    ];

    packages = with pkgs; [
      ansible
      btop
      clusterctl
      coreutils
      duf
      fluxcd
      gh
      glab
      go
      inetutils
      iproute2mac
      jq
      kubectl
      kubie
      kubernetes-helm
      netcat
      opentofu
      python3Packages.python-openstackclient
      ripgrep
      rustup
      terragrunt
      tree
      util-linux
      yq
    ];
  };

  programs.home-manager.enable = true;
}
