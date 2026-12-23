{ config, ... }:
let
  user = config.system.primaryUser;
in
{
  system.activationScripts.postActivation.text = ''
    sudo -u "${user}" /usr/bin/defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 "<dict><key>enabled</key><false/></dict>"
    sudo -u "${user}" /usr/bin/defaults -currentHost write com.apple.Spotlight MenuItemHidden -int 1
    sudo -u "${user}" /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
  '';
}
