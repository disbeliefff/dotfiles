{
  username,
  config,
  ...
}:

{
  imports = [
    ./packages.nix
    ./aerospace.nix
    ./fish.nix
    ./git.nix
    ./kubie.nix
    ./ghostty.nix
    ./rex.nix
    ./zed.nix
    ./omp.nix
    ./rectangle.nix
    ./secrets.nix
    ./ssh.nix
    ./zen.nix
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

    # Homebrew's docker CLI does not search /opt/homebrew/lib/docker/cli-plugins;
    # link the buildx/compose plugins into the per-user plugin dir.
    file = {
      ".docker/cli-plugins/docker-buildx".source =
        config.lib.file.mkOutOfStoreSymlink "/opt/homebrew/lib/docker/cli-plugins/docker-buildx";
      ".docker/cli-plugins/docker-compose".source =
        config.lib.file.mkOutOfStoreSymlink "/opt/homebrew/lib/docker/cli-plugins/docker-compose";
    };
  };

  programs.home-manager.enable = true;
}
