function n --description 'cd on quit for nnn'
    # block nesting of nnn in subshells
    if set -q NNNLVL; and test "$NNNLVL" -ge 1
        echo "nnn is already running"
        return
    end

    set -x NNN_TMPFILE $HOME/.config/nnn/.lastd

    nnn $argv

    if test -f "$NNN_TMPFILE"
        source "$NNN_TMPFILE"
        rm -f "$NNN_TMPFILE"
    end
end
