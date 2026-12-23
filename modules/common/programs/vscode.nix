{
  config,
  pkgs,
  ...
}:
let
  homeDir = config.hjem.users.teus.directory;
  vscodeConfigDir = "${homeDir}/nix-config/vscode";
  targetDir =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "Library/Application Support/Code/User"
    else
      ".config/Code/User";
in
{
  hjem.users.teus.files = {
    "${targetDir}/settings.json".source = "${vscodeConfigDir}/settings.json";
    "${targetDir}/keybindings.json".source = "${vscodeConfigDir}/keybindings.json";
  };
}
