{ self, ... }:
{
  nixpkgs.config.allowUnfree = true;
  system.configurationRevision = self.rev or self.dirtyRev or null;

  nix = {
    settings = {
      experimental-features = "nix-command flakes";
    };

    # Automatically deduplicate identical files in the Nix store via hard links
    # optimise.automatic = true;

    # Automatic Nix store garbage collection
    # Note: schedule uses `interval` on nix-darwin (launchd) and `dates` on NixOS (systemd)
    # gc = {
    #   automatic = true;
    #   options = "--delete-older-than 30d";
    # };
  };
}
