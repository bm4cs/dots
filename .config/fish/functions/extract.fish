function extract --description 'Extract common archive formats'
    if test (count $argv) -eq 0
        echo "Usage: extract <path/file_name>.<zip|rar|bz2|gz|tar|tbz2|tgz|Z|7z|xz|tar.bz2|tar.gz|tar.xz>"
        return 1
    end

    set -l file $argv[1]
    if not test -f "$file"
        echo "$file - file does not exist"
        return 1
    end

    switch $file
        case '*.tar.bz2'
            tar xvjf "$file"
        case '*.tar.gz'
            tar xvzf "$file"
        case '*.tar.xz'
            tar xvJf "$file"
        case '*.lzma'
            unlzma "$file"
        case '*.bz2'
            bunzip2 "$file"
        case '*.rar'
            unrar x -ad "$file"
        case '*.gz'
            gunzip "$file"
        case '*.tbz2'
            tar xvjf "$file"
        case '*.tgz'
            tar xvzf "$file"
        case '*.tar'
            tar xvf "$file"
        case '*.zip'
            unzip "$file"
        case '*.Z'
            uncompress "$file"
        case '*.7z'
            7z x "$file"
        case '*.xz'
            unxz "$file"
        case '*.exe'
            cabextract "$file"
        case '*'
            echo "extract: '$file' - unknown archive method"
    end
end
