{ pkgs, ... }:

{
  home.packages = with pkgs; [
    btop
    coreutils
    duf
    jq
    ripgrep
    tree
    util-linux
    yq
    gh
    glab
    go
    nixd
    nixfmt
    rustup
    ansible
    clusterctl
    fluxcd
    kubectl
    kubectl-view-secret
    kubie
    kubernetes-helm
    opentofu
    python3Packages.python-openstackclient
    terragrunt
    inetutils
    iproute2mac
    netcat
  ];
}
