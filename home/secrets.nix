{
  config,
  inputs,
  pkgs,
  ...
}:

{
  imports = [ inputs.sops-nix.homeManagerModules.sops ];

  home.packages = [
    pkgs.age
    pkgs.sops
  ];

  sops = {
    defaultSopsFile = ../secrets/omp.yaml;
    # Private identity stays outside the repository and Nix store; back it up separately.
    age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    secrets.gemini-api-key = { };
  };
}
