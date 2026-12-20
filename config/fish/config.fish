if status is-interactive
    if test (uname) = Darwin
        eval (/opt/homebrew/bin/brew shellenv)
    end
    atuin init --disable-up-arrow fish | source
end

# Make neovim my default text editor
set -gx EDITOR nvim

# Make neivom the man pager
set -gx MANPAGER 'nvim +Man!'

# set default fish key bindings to vi mode
set -g fish_key_bindings fish_vi_key_bindings

# Rust
# source "$HOME/.cargo/env.fish"

if not contains "$HOME/.cargo/bin" $PATH
    # Prepending path in case a system-installed rustc needs to be overridden
    set -x PATH "$HOME/.cargo/bin" $PATH
end

# Go
set -gx GOPATH "$HOME/go"
fish_add_path "$GOPATH/bin"
fish_add_path /usr/local/go/bin


alias tf="terraform"

abbr -a tc "sesh connect (sesh list -t | fzf)"

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# setup starship
starship init fish | source

# setup zoxide
zoxide init --cmd cd fish | source

switch (uname -s)
    case Darwin
        set -gx XDG_CONFIG_HOME "$HOME/.config"

        # Configure 1password ssh agent for macOS
        set -gx SSH_AUTH_SOCK ~/Library/Group\ Containers/2BUA8C4S2C.com.1password/t/agent.sock
    case Linux
        set -gx SSH_AUTH_SOCK "$HOME/.1password/agent.sock"
end

fish_add_path "$HOME/.local/bin"

# mise-en-place
mise activate fish | source
