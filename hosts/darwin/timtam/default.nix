{ pkgs, lib, ... }:
let
  hostName = "timtam";
  user = "teus";
in
{
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 6;

  networking.hostName = hostName;
  networking.computerName = hostName;
  networking.localHostName = hostName;

  system.primaryUser = user;
  users.users.${user}.home = "/Users/${user}";

  time.timeZone = "Europe/Warsaw";

  git.signingKey = "2AA686349A4053BAC2583F7EE773DB6044F88238";

  homebrew = {
    casks = [
      "karabiner-elements"
      "steam"
    ];
  };

  # Machine-specific Nix packages (in addition to modules/common/packages.nix)
  # environment.systemPackages = with pkgs; [ ];

  # Host-specific Hjem files or user packages
  # hjem.users.${user} = {
  #   packages = with pkgs; [ ];
  #   files = { };
  # };

  system.defaults = {
    dock.persistent-apps = [
      "/Applications/Helium.app"
      "/Applications/Ghostty.app"
      "/Applications/Visual Studio Code.app"
      "/Applications/T3 Code (Beta).app"
      "/Applications/Obsidian.app"
      "/System/Applications/Music.app"
      "/Applications/UTM.app"
    ];

    NSGlobalDomain = {
      AppleICUForce24HourTime = false;
      AppleMetricUnits = 1;
      AppleTemperatureUnit = "Celsius";
    };

    CustomUserPreferences = {
      NSGlobalDomain = {
        AppleICUForce12HourTime = true;
        AppleLocale = "en_US@rg=plzzzz";
      };

      "com.apple.HIToolbox" = {
        AppleCurrentKeyboardLayoutInputSourceID = "com.apple.keylayout.PolishPro";
        AppleEnabledInputSources = [
          {
            InputSourceKind = "Keyboard Layout";
            "KeyboardLayout ID" = 30788;
            "KeyboardLayout Name" = "Polish Pro";
          }
          {
            "Bundle ID" = "com.apple.CharacterPaletteIM";
            InputSourceKind = "Non Keyboard Input Method";
          }
        ];
        AppleSelectedInputSources = [
          {
            InputSourceKind = "Keyboard Layout";
            "KeyboardLayout ID" = 30788;
            "KeyboardLayout Name" = "Polish Pro";
          }
        ];
      };
    };
  };
}
