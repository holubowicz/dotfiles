{
  pkgs,
  lib,
  ...
}:
{
  environment.systemPackages = lib.optionals pkgs.stdenv.hostPlatform.isLinux [
    pkgs.ghostty
  ];

  hjem.users.teus.xdg.config.files."ghostty/config".text = ''
    theme = Flexoki Dark

    #background-opacity = 0.85
    #background-blur-radius = 40

    font-family = JetBrainsMono Nerd Font
    font-size = 16
    font-feature = -liga

    cursor-style = block
    cursor-style-blink = false
    shell-integration-features = no-cursor

    window-decoration = true
    window-padding-x = 10
    window-padding-y = 10
    window-padding-balance = true
    window-padding-color = extend

    auto-update = check

    keybind = super+r=reload_config
    keybind = super+i=inspector:toggle
  '';
}
