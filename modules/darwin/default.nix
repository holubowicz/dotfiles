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

  nix.gc.interval = {
    Hour = 12;
    Minute = 0;
  };
}
