{ pkgs, ... }:
{
  programs.zsh.enable = true;

  hjem.users.teus.files.".zshrc" = {
    text = ''
      export EDITOR="vim"
      export VISUAL="vim"
      export GPG_TTY=$(tty)

      # Homebrew environment on macOS — append after Nix so Nix packages always
      # take priority over any CLI dependencies Homebrew pulls in (e.g. git).
      typeset -U path
      if [[ -x /opt/homebrew/bin/brew ]]; then
        export HOMEBREW_PREFIX="/opt/homebrew"
        export HOMEBREW_CELLAR="/opt/homebrew/Cellar"
        export HOMEBREW_REPOSITORY="/opt/homebrew"
        path=($path /opt/homebrew/bin /opt/homebrew/sbin)
      elif [[ -x /usr/local/bin/brew ]]; then
        export HOMEBREW_PREFIX="/usr/local"
        export HOMEBREW_CELLAR="/usr/local/Cellar"
        export HOMEBREW_REPOSITORY="/usr/local/Homebrew"
        path=($path /usr/local/bin /usr/local/sbin)
      fi

      HISTFILE="$HOME/.zsh_history"
      HISTSIZE=50000
      SAVEHIST=50000
      setopt SHARE_HISTORY
      setopt HIST_IGNORE_DUPS
      setopt HIST_IGNORE_SPACE
      setopt HIST_REDUCE_BLANKS

      autoload -Uz compinit
      compinit -C
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

      command -v starship >/dev/null && eval "$(starship init zsh)"
      command -v zoxide >/dev/null && eval "$(zoxide init --cmd cd zsh)"

      alias ls="eza --icons=auto"
      alias ll="eza -la --icons=auto --git"
      alias la="eza -a --icons=auto"
      alias lt="eza --tree --level=2 --icons=auto"
      alias lg="lazygit"

      if [[ "$(uname)" == "Darwin" ]]; then
        alias rebuild="darwin-rebuild switch --sudo --flake ~/nix-config#$(scutil --get LocalHostName 2>/dev/null || hostname -s)"
      else
        alias rebuild="sudo nixos-rebuild switch --flake ~/nix-config#$(hostname -s)"
      fi
      alias nix-update="nix flake update --flake ~/nix-config"

      source ${pkgs.zsh-autosuggestions}/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
      source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
      source ${pkgs.zsh-history-substring-search}/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

      bindkey '^[[A' history-substring-search-up
      bindkey '^[[B' history-substring-search-down
      [[ -n "$terminfo[kcuu1]" ]] && bindkey "$terminfo[kcuu1]" history-substring-search-up
      [[ -n "$terminfo[kcud1]" ]] && bindkey "$terminfo[kcud1]" history-substring-search-down
    '';
  };
}
