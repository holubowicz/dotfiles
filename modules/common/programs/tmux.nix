{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.tmux ];

  hjem.users.teus.xdg.config.files."tmux/tmux.conf".text = ''
    # set -g prefix C-s
    set -g mouse on

    # bind-key h select-pane -L
    # bind-key j select-pane -D
    # bind-key k select-pane -U
    # bind-key l select-pane -R

    set -g @plugin 'tmux-plugins/tpm'
    set -g @plugin 'kepano/flexoki'

    source-file ~/.tmux/plugins/flexoki/tmux/flexoki-dark.tmuxtheme

    # Keep this line at the very bottom of tmux.conf
    run '~/.tmux/plugins/tpm/tpm'
  '';
}
