if status is-interactive
    # no fortune-cookie greeting
    set -g fish_greeting
end

# --- environment -----------------------------------------------------------

set -gx LANG en_US.UTF-8
set -gx EDITOR nvim
set -gx VISUAL $EDITOR
set -gx BROWSER firefox

set -gx GOPATH $HOME/go
set -gx GOBIN $GOPATH/bin
set -gx NODE_OPTIONS --max-old-space-size=4096
set -gx HF_HOME $HOME/.cache/huggingface

# --- path --------------------------------------------------------------
# fish_add_path silently skips entries that don't exist, so it's safe to
# list paths that are only present on some machines.

fish_add_path -g $HOME/bin
fish_add_path -g $HOME/.local/bin
fish_add_path -g $HOME/.cargo/bin
fish_add_path -g $HOME/.yarn/bin
fish_add_path -g $HOME/.pulumi/bin
fish_add_path -g $HOME/.local/share/nvm/v24.19.0/bin
fish_add_path -g $GOBIN
fish_add_path -g /usr/local/go/bin
fish_add_path -g /snap/bin
fish_add_path -g /opt/homebrew/opt/libpq/bin
fish_add_path --path --append "/Applications/Beyond Compare.app/Contents/MacOS"

# --- aliases -----------------------------------------------------------

alias ls "ls -h --color=auto"
alias ll "ls -lah"
alias grep "grep --color=auto"
alias diff "diff --color=auto"
alias vim nvim
alias vimdiff "nvim -d"
alias e nvim
alias v nvim
alias g git
alias ka killall
alias dots "git --git-dir=$HOME/.dots --work-tree=$HOME"
alias local-ai "source $HOME/.venvs/local-ai/bin/activate.fish"

if command -q nnn
    alias N "sudo -E nnn -dH"
end

# Linuxbrew, only where it's installed
if test -x /home/linuxbrew/.linuxbrew/bin/brew
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"
end

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/home/bms/Downloads/google-cloud-cli/google-cloud-sdk/path.fish.inc' ]; . '/home/bms/Downloads/google-cloud-cli/google-cloud-sdk/path.fish.inc'; end

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/bms/.lmstudio/bin

# system summary for each new interactive shell (kept last so PATH is set up)
if status is-interactive; and command -q fastfetch
    fastfetch
end

