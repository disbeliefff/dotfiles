{
  username,
  ...
}:

{
  imports = [
    ./packages.nix
    ./aerospace.nix
    ./fish.nix
    ./kubie.nix
    ./ghostty.nix
    ./zed.nix
    ./omp.nix
    ./rectangle.nix
    ./secrets.nix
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
