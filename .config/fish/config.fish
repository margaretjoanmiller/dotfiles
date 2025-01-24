set -Ux DOTNET_CLI_TELEMETRY_OPTOUT 1
set -Ux EDITOR helix

fish_add_path -u ~/.bun/bin
fish_add_path -u ~/.local/share/pnpm
fish_add_path -U ~/.local/bin
fish_add_path -U ~/.elan/bin
fish_add_path -U ~/.cargo/bin
fish_add_path -U ~/go/bin
fish_add_path -U ~/.deno/bin

alias vim="nvim"
alias vi="nvim"

if status is-interactive
    # Commands to run in interactive sessions can go here
    fastfetch
    starship init fish | source
    atuin init fish | source

end

zoxide init fish | source
