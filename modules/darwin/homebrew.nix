{ config, pkgs, ... }:
{
  # Point Homebrew at Nix's git so it doesn't bootstrap/reinstall its own `git`
  # formula on every rebuild when Xcode Command Line Tools aren't installed,
  # and opt out of Homebrew analytics.
  environment.etc."homebrew/brew.env".text = ''
    HOMEBREW_GIT_PATH=${pkgs.git}/bin/git
    HOMEBREW_NO_ANALYTICS=1
  '';

  environment.variables.HOMEBREW_NO_ANALYTICS = "1";

  nix-homebrew = {
    enable = true;
    enableRosetta = true;
    user = config.system.primaryUser;
    mutableTaps = true;
    autoMigrate = true;
  };

  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap";
    };

    taps = [
      "darrylmorley/whatcable"
      "jurplel/tap"
    ];

    brews = [
      "mole"
    ];

    casks = [
      "darrylmorley/whatcable/whatcable"
      "jurplel/tap/instant-space-switcher"
      "ghostty"
      "helium-browser"
      "iina"
      "localsend"
      "naps2"
      "obsidian"
      "orbstack"
      "raycast"
      "t3-code"
      "utm"
      "visual-studio-code"
      "vorssaint"
    ];

    # Mac App Store apps (uncomment after adding "mas" to brews and signing in)
    # masApps = {
    #   # "Xcode" = 497799835;
    # };
  };
}
