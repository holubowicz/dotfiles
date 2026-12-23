{ ... }:
{
  hjem.clobberByDefault = false;

  hjem.users.teus = {
    enable = true;

    # Extra user-only packages or standalone files (uncomment as needed)
    # packages = with pkgs; [ ];
    files = {
      ".hushlogin".text = "";
    };
  };
}
