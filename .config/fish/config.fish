set -Ux DOTNET_CLI_TELEMETRY_OPTOUT 1
set -xg EDITOR nvim

set -Ux MANPAGER "sh -c 'sed -u -e \"s/\\x1B\[[0-9;]*m//g; s/.\\x08//g\" | bat -p -lman'"

set -Ux PNPM_HOME ~/.local/share/pnpm

set -Ux DOTNET_ROOT ~/.dotnet

fish_add_path -U ~/.bun/bin
fish_add_path -U ~/.local/share/pnpm
fish_add_path -U ~/.local/bin
fish_add_path -U ~/.elan/bin
fish_add_path -U ~/.cargo/bin
fish_add_path -U ~/go/bin
fish_add_path -U ~/.deno/bin
fish_add_path -U ~/bin
fish_add_path -U ~/opt/istio/bin
fish_add_path -U ~/.dotnet
fish_add_path -U ~/.dotnet/tools
fish_add_path -U ~/.config/emacs/bin
fish_add_path -U ~/uxn/uxn-src/bin

alias vim="nvim"
alias vi="nvim"
alias kubectl="kubecolor"
alias rm="trash"
alias ls="eza --icons -l"
alias cat="bat -P --style=plain"
alias sudo="doas"

if status is-interactive
    # Commands to run in interactive sessions can go here
    # set -x GPG_TTY (tty)
    # set -x SSH_AUTH_SOCK (gpgconf --list-dirs agent-ssh-socket)
    # gpgconf --launch gpg-agent

    fastfetch
    starship init fish | source
    atuin init fish | source

end

zoxide init fish | source
