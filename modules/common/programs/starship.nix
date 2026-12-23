{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.starship ];

  hjem.users.teus.xdg.config.files."starship.toml".text = ''
    add_newline = false
    format = """$directory$character"""
    palette = "flexoki_dark"
    right_format = """$all"""
    command_timeout = 1000

    [character]
    error_symbol = '[✗](bold red)'
    success_symbol = '[➜](bold green)'
    vimcmd_symbol = "[N] >>>"

    [directory.substitutions]
    '~/tests/starship-custom' = 'work-project'

    [docker_context]
    disabled = true

    [git_branch]
    format = '[$symbol$branch(:$remote_branch)]($style) '

    [package]
    disabled = true

    [aws]
    format = '[$symbol(profile: "$profile" )(\(region: $region\) )]($style)'
    disabled = false
    style = 'bold blue'
    symbol = " "

    [bun]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold yellow'

    [c]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold blue'

    [cpp]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold blue'

    [elixir]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold purple'

    [golang]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold cyan'

    [java]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold red'

    [kotlin]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold magenta'

    [lua]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold blue'

    [nodejs]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold green'

    [php]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold purple'

    [python]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold yellow'

    [rust]
    symbol = '󱘗 '
    format = '[$symbol($version )]($style)'
    style = 'bold red'

    [swift]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold orange'

    [zig]
    symbol = ' '
    format = '[$symbol($version )]($style)'
    style = 'bold yellow'

    [palettes.flexoki_dark]
    bg = "#100F0F"
    bg_2 = "#1C1B1A"
    ui = "#282726"
    ui_2 = "#343331"
    ui_3 = "#403E3C"
    tx_3 = "#575653"
    tx_2 = "#878580"
    tx = "#CECDC3"
    black = "#100F0F"
    white = "#CECDC3"
    red = "#D14D41"
    orange = "#DA702C"
    yellow = "#D0A215"
    green = "#879A39"
    cyan = "#3AA99F"
    blue = "#4385BE"
    purple = "#8B7EC8"
    magenta = "#CE5D97"
  '';
}
