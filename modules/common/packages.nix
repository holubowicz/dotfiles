{
  pkgs,
  lib,
  ...
}:
{
  environment.systemPackages =
    (with pkgs; [
      cloc
      eza
      fzf
      jq
      lazygit
      # pgcli
      ripgrep
      rsync
      tig
      typst
      typstyle
      vim
      zoxide
    ])
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      pkgs.vscode
    ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
