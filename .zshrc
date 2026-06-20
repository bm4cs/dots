LC_CTYPE=en_US.UTF-8
LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
export MANPATH="/usr/local/man:$MANPATH"
export SSH_KEY_PATH="~/.ssh/rsa_id"

# inherit bash-style env & aliases
[[ -e ~/.profile ]] && emulate sh -c 'source ~/.profile'
[[ -e ~/.aliases ]] && emulate sh -c 'source ~/.aliases'

# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt SHARE_HISTORY INC_APPEND_HISTORY

# sensible navigation/globbing
setopt AUTO_CD INTERACTIVE_COMMENTS EXTENDED_GLOB NO_BEEP

# plugins (ZSH_CUSTOM is exported from ~/.profile, defaults to ~/.zsh)
ZSH_PLUGINS="${ZSH_CUSTOM:-$HOME/.zsh}/plugins"

# zsh-autocomplete binds keys (^S, ^X/) to these widgets at load time but only
# creates the real widget definitions later, in its own precmd. The interim
# empty placeholders make fast-syntax-highlighting warn "unhandled ZLE widget".
# Pre-defining them as real (no-op) widgets here gives bindkey something to
# attach to; autocomplete replaces them with its real implementations on the
# first prompt, so behaviour is unchanged.
zle -N menu-search 2>/dev/null
zle -N recent-paths 2>/dev/null

# zsh-autocomplete must load BEFORE any compinit call; it manages completion itself
[[ -r "$ZSH_PLUGINS/zsh-autocomplete/zsh-autocomplete.plugin.zsh" ]] \
  && source "$ZSH_PLUGINS/zsh-autocomplete/zsh-autocomplete.plugin.zsh"

[[ -r "$ZSH_PLUGINS/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] \
  && source "$ZSH_PLUGINS/zsh-autosuggestions/zsh-autosuggestions.zsh"

# fast-syntax-highlighting must be sourced LAST
[[ -r "$ZSH_PLUGINS/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh" ]] \
  && source "$ZSH_PLUGINS/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"

# prompt + cd
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
