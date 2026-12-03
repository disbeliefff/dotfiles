{
  username,
  ...
}:

{
  imports = [
    ./packages.nix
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
  };

  programs.home-manager.enable = true;
}
