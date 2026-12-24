{ self, ... }:
{
  nixpkgs.config.allowUnfree = true;
  system.configurationRevision = self.rev or self.dirtyRev or null;

  nix = {
    settings = {
      experimental-features = "nix-command flakes";
    };

    gc = {
      automatic = true;
      options = "--delete-older-than 14d";
    };
  };
}
