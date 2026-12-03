{
  username,
  hostname,
  ...
}:

{
  imports = [
    ../modules/darwin/system.nix
    ../modules/darwin/macos.nix
    ../modules/darwin/homebrew.nix
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 6;

  networking = {
    computerName = hostname;
    localHostName = hostname;
  };

  users.users.${username}.home = "/Users/${username}";
}
