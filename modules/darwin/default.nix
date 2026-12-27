{ ... }:
{
  imports = [
    ./homebrew.nix
    ./raycast.nix
    ./settings.nix
  ];

  nix.linux-builder = {
    enable = true;
  };

  nix.gc.interval = {
    Hour = 12;
    Minute = 0;
  };
}
