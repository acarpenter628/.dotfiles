
alias gitlog='git log --format="%C(green)%cd %C(yellow)%h %C(red)%an %C(cyan)%d %C(white)%p%n%C(bold)%s%n%b" --first-parent'
alias gittree='git log --oneline --graph --color --all --decorate'
alias gitk-all='gitk --all --date-order --author="`git config user.name`" `git reflog show --format=%H`'

# enable color support of ls and also add handy aliases
    alias ls='gls --color=always --group-directories-first -h' # human readable
    #alias dir='dir --color=always'
    #alias vdir='vdir --color=always'

    alias grep='grep --color=always -i'
    alias fgrep='fgrep --color=always -i'
    alias egrep='egrep --color=always -i'

# handy ls variants, these all include the above settings
alias ll='ls -alF' # ABC TODO list what these are
alias la='ls -A'
alias lt='ls -lt'
alias llt='ls -alFt'
alias lT='ls -lt --time-style=long-iso' # ABC TODO should this be reverse sorting instead of year format?  Does it do year automatically if they're not all the same year?
alias llT='ls -alFt --time-style=long-iso'

alias lint='ox dev lint -d --fix && ox dev lint --fix'
alias vranger='"ranger"'
alias ranger='. ranger'
alias grepls='ls | grep'
alias grepll='ll | grep'
alias lsgrep='ls | grep'
alias llgrep='ll | grep'
alias psgrep='ps -elF | grep'
alias less='less -r'
alias gs='git status'
alias gd='git diff'
alias vimode='set -o vi'
# alias novimode='set +o vi'  # nope, this breaks something, if you turn on vimode, you've got it on until you close that window
# apparently set editing-mode vi in inputrc will make this work in anything that uses readline - like ipython
# can also do set show-mode-in-prompt in inputrc
# Is that better than ctrl+X ctrl+E?  Probably, because then I can tab complete
# https://stackoverflow.com/questions/7888387/the-way-to-distinguish-command-mode-and-insert-mode-in-bashs-vi-command-line-ed/42107711#42107711
alias gpp='g++'
alias wem='w3m'
alias dl='yt-dlp '
alias ydl='yt-dlp '
alias clear='clear -x'
alias resource='source ~/.bashrc'
alias sudoedit='sudo -e'
alias untar='tar -xzvf'
alias fd='fdfind'
alias sshfs='sshfs -o kernel_cache,allow_other,auto_cache,reconnect,no_readahead'
alias anakin='pkill -P'

# pushd . if there are no arguments passed in
pushd() {
    if [ $# -eq 0 ]; then
        # This runs ONLY if there are zero arguments
        command pushd .
    else
        # This runs if arguments are present, passing them along
        command pushd "$@"
    fi
}
