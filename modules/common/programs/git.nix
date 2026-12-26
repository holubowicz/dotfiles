{
  config,
  pkgs,
  lib,
  ...
}:
let
  signingKey = config.git.signingKey;
in
{
  options.git.signingKey = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = "GPG signing key ID for Git commits on this host.";
  };

  config = {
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
        "git/config".text =
          ''
            [user]
              name = Tymoteusz Hołubowicz
              email = 103210917+holubowicz@users.noreply.github.com
            ${lib.optionalString (signingKey != null) "  signingkey = ${signingKey}\n"}
            [core]
              editor = vim
              pager = delta
          ''
          + lib.optionalString (signingKey != null) ''

            [gpg]
              format = openpgp

            [commit]
              gpgSign = true
          ''
          + ''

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
  };
}
