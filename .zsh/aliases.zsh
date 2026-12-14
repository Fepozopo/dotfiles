# Add shortcuts for dotfiles bare repo
alias dotfiles="/usr/bin/git --git-dir=$HOME/.dotfiles --work-tree=$HOME"
alias dfs="/usr/bin/git --git-dir=$HOME/.dotfiles --work-tree=$HOME status"
alias dfa="/usr/bin/git --git-dir=$HOME/.dotfiles --work-tree=$HOME add"
alias dfc="/usr/bin/git --git-dir=$HOME/.dotfiles --work-tree=$HOME commit"
alias dfpom="/usr/bin/git --git-dir=$HOME/.dotfiles --work-tree=$HOME push origin main"

# General aliases
alias src="source ~/.zshrc"
alias pgx="pgrep -x"

# Copy AGENTS.md to various locations
function cpagts() {
    cp -v ~/AGTS.md ~/.config/zed/AGENTS.md
    cp -v ~/AGTS.md ~/.pi/agent/APPEND_SYSTEM.md
    cp -v ~/AGTS.md ~/.config/opencode/AGENTS.md
    cp -v ~/AGTS.md ~/.fx/AGENTS.md
}

# Copy globals skills to various locations
function cpas() {
    cp -vr ~/.agents/skills ~/.pi/agents/
    cp -vr ~/.agents/skills ~/.config/opencode/
    cp -vr ~/.agents/skills ~/.fx/
}

# OpenCode aliases
alias oc="opencode"
alias ocm="opencode mini"
alias ocss="opencode service status"
alias ocsu="opencode service start"
alias ocsd="opencode service stop"

# Lazygit and Lazydocker aliases
alias lzg="lazygit"
alias lzd="lazydocker"

# Caffenate aliases
alias caf="caffeinate -i"
alias cafb="caffeinate -i &"
alias cafs="pgrep -x caffeinate"
alias decaf="killall caffeinate"
function cafw() {
    caffeinate -iw "$(pgrep -nx "${1}")" &
}

# Aliases for file operations
alias rm="rm -v"
alias rmr="rm -vr"
alias rmrf="rm -vrf"
alias cp="cp -v"
alias cpr="cp -vr"
alias mv="mv -v"

# Aliases for ls
alias ls="lsd"
alias lsa="lsd -a"
alias lst="lsd --tree"
alias lsta="lsd -a --tree"
alias lsl="lsd -l"
alias lsla="lsd -la"

# Navigation aliases
alias ..="cd .."
alias ...="cd ../.."
alias cddl="cd ~/Downloads"
alias cdcfg="cd ~/.config"
alias cddev="cd ~/Developer"
alias cdg="cd ~/Developer/workspace/github.com/Fepozopo"
alias cdpi="cd ~/.pi"
alias cdz="cd ~/.config/zed"
alias cdoc="cd ~/.config/opencode"
alias cdfx="cd ~/.fx"
function cdtmp() {
    cd "${TMPDIR}"
}

# Alias to make it easier to create/activate/deactivate a Python virtual environment
alias venv-i="python3 -m venv venv"
alias venv-a="source venv/bin/activate"
alias venv-d="deactivate"

# Alias to simplify use of Python UV
function uv-i() {
	uv init
	uv venv
}
alias uv-a="source .venv/bin/activate"
alias uv-d="deactivate"

# Alias for common git commands
function gfs() {
    git fetch
    git status
}
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gb="git branch"
alias gco="git checkout"
alias gp="git push"
alias gpo="git push origin"
alias gpl="git pull"
alias gplo="git pull origin"
alias gl="git log --oneline --graph --decorate"

# Disk usage human readable and summary for the current directory
alias dus="du -hs"
# Disk usage for directories AND files in human readable format with the grand total, sorted by size
function duf() {
    du -ahc "${1}" | sort -h
}
# Disk usage human readable with the grand total, for a specific directory recursively up to a specified depth, sorted by size
function dur() {
    du -hc -d "${1}" "${2}" | sort -h
}

# Create a directory and cd into it
function mkcd() {
    mkdir -p "${1}"
    cd "${1}"
}
# Create a directory and a file within
function mktch() {
	mkdir -p "${1}"
	touch "${1}/${2}"
}

# Move one or more paths to the Downloads folder; pass globs like `folder/*` as arguments.
function mvdl() {
    (( $# )) || return 1
    mv -- "$@" ~/Downloads/
}

# Alias for codebase-memory-mcp
alias cbm="codebase-memory-mcp"
alias cbm-u="codebase-memory-mcp update"

# Shell wraper that provides the ability to change the current working
# directory when exiting Yazi
function yz() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# Shell wraper that provides the ability to change the current working
# directory when exiting superfile
spf() {
    os=$(uname -s)

    # Linux
    if [[ "$os" == "Linux" ]]; then
        export SPF_LAST_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/superfile/lastdir"
    fi

    # macOS
    if [[ "$os" == "Darwin" ]]; then
        export SPF_LAST_DIR="$HOME/Library/Application Support/superfile/lastdir"
    fi

    command spf "$@"

    [ ! -f "$SPF_LAST_DIR" ] || {
        . "$SPF_LAST_DIR"
        rm -f -- "$SPF_LAST_DIR" > /dev/null
    }
}
