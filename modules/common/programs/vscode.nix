{ config, pkgs, ... }:
let
  user = "teus";
  homeDir = config.hjem.users.${user}.directory;
  vscodeConfigDir = "${homeDir}/nix-config/vscode";
  targetDir =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "Library/Application Support/Code/User"
    else
      ".config/Code/User";
in
{
  hjem.users.${user}.files = {
    "${targetDir}/settings.json".source = "${vscodeConfigDir}/settings.json";
    "${targetDir}/keybindings.json".source = "${vscodeConfigDir}/keybindings.json";
  };

  system.activationScripts.postActivation.text = ''
    sudo -H -u ${user} sh -c '
      PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
      command -v code >/dev/null && code --list-extensions > "${vscodeConfigDir}/extensions.txt" || true
    '
  '';
}
