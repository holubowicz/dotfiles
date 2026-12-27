{
  pkgs,
  lib,
  ...
}:
{
  environment.systemPackages =
    (with pkgs; [
      antigravity-cli
      cloc
      eza
      fzf
      jq
      lazygit
      # pgcli
      ripgrep
      rsync
      typst
      typstyle
      vim
      yt-dlp
      zoxide
    ])
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      pkgs.vscode
    ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
