{
  pkgs,
  lib,
  ...
}:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.primaryUser = "teus";
  users.users.teus.home = "/Users/teus";

  system.stateVersion = 6;

  system.defaults.dock.persistent-apps = [
    "/Applications/Helium.app"
    "/Applications/Ghostty.app"
    "/Applications/Visual Studio Code.app"
    "/Applications/T3 Code (Beta).app"
    "/Applications/Obsidian.app"
    "/System/Applications/Music.app"
  ];

  homebrew = {
    casks = [
      "karabiner-elements"
    ];
  };

  networking.hostName = "timtam";
  networking.computerName = "timtam";
  networking.localHostName = "timtam";

  time.timeZone = "Europe/Warsaw";

  # Machine-specific Nix packages (in addition to modules/common/packages.nix)
  # environment.systemPackages = with pkgs; [ ];

  # Host-specific Hjem files or user packages
  # hjem.users.teus = {
  #   packages = with pkgs; [ ];
  #   files = { };
  # };
}
