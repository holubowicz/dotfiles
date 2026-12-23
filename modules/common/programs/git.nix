{
  pkgs,
  lib,
  ...
}:
{
  environment.systemPackages =
    (with pkgs; [
      delta
      git
      gnupg
    ])
    ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
      pkgs.pinentry_mac
    ];

  hjem.users.teus = {
    files = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      ".gnupg/gpg-agent.conf".text = ''
        pinentry-program ${pkgs.pinentry_mac}/bin/pinentry-mac
      '';
    };

    xdg.config.files = {
      "git/config".text = ''
        [user]
          name = Tymoteusz Hołubowicz
          email = 103210917+holubowicz@users.noreply.github.com
          signingkey = 2AA686349A4053BAC2583F7EE773DB6044F88238

        [core]
          editor = vim
          pager = delta

        [gpg]
          format = openpgp

        [commit]
          gpgSign = true

        [interactive]
          diffFilter = delta --color-only

        [delta]
          navigate = true
          dark = true
          line-numbers = true

        [merge]
          conflictStyle = zdiff3
      '';

      "git/ignore".text = ''
        .DS_Store
        .AppleDouble
        .LSOverride
        Thumbs.db
      '';
    };
  };
}
