# Read by login shells, including sh/dash, so keep this POSIX.
# Bash ignores this file if ~/.bash_profile or ~/.bash_login exists.

if [ -d "$HOME/bin" ]; then
    PATH="$HOME/bin:$PATH"
fi

if [ -d "$HOME/.local/bin" ]; then
    PATH="$HOME/.local/bin:$PATH"
fi

# Added by rustup at install time; puts ~/.cargo/bin on the PATH.
if [ -f "$HOME/.cargo/env" ]; then
    . "$HOME/.cargo/env"
fi

export EDITOR=nvim
export VISUAL=nvim

# Login shells don't read ~/.bashrc on their own. Sourced last so it sees the
# environment set above.
if [ -n "$BASH_VERSION" ] && [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi
