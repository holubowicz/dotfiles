{ ... }:
{
  imports = [
    ./homebrew.nix
    ./raycast.nix
    ./settings.nix
  ];

  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true;
  };

  nix.linux-builder = {
    enable = true;
  };

  # macOS launchd schedule for nix.gc (if nix.gc.automatic = true in modules/common/nix.nix)
  # nix.gc.interval = {
  #   Weekday = 0; # Sunday
  #   Hour = 2;
  #   Minute = 0;
  # };
}
