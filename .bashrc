#!/bin/bash
set -o vi #vi mode
stty -ixon #disable ctrl-s and ctrl-q.
shopt -s autocd #allows you to cd into directory merely by typing the directory name
HISTSIZE= HISTFILESIZE= #infinite history
export PS1="\[$(tput bold)\]\[$(tput setaf 1)\][\[$(tput setaf 3)\]\u\[$(tput setaf 2)\]@\[$(tput setaf 4)\]\h \[$(tput setaf 5)\]\W\[$(tput setaf 1)\]]\[$(tput setaf 7)\]\\$ \[$(tput sgr0)\]" #pretty prompt
[ -f $HOME/.aliases ] && source $HOME/.aliases #essential aliases
source ~/.profile
export PATH="$HOME/.local/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
. "$HOME/.cargo/env"

. "$HOME/.local/bin/env"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/bms/.lmstudio/bin"
# End of LM Studio CLI section

