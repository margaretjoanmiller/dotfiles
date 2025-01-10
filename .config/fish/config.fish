set -Ux DOTNET_CLI_TELEMETRY_OPTOUT 1

fish_add_path -U ~/.bun/bin
fish_add_path -U ~/.local/bin
fish_add_path -U ~/.elan/bin
fish_add_path -U ~/.cargo/bin
fish_add_path -U ~/go/bin

if status is-interactive
    # Commands to run in interactive sessions can go here
    fastfetch
    starship init fish | source
    atuin init fish | source

end

zoxide init fish | source
