# for inital config
# install zsh and make it default shell
# install antigen plugin for zsh
# https://github.com/zsh-users/antigen

# antigen config
# ANTIGEN_LOG="~/.antigen.log"

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# plugins 
source ~/antigen.zsh

antigen bundle zsh-users/zsh-completions
antigen bundle Aloxaf/fzf-tab
antigen bundle joshskidmore/zsh-fzf-history-search
antigen bundle momo-lab/zsh-abbrev-alias
antigen bundle MichaelAquilina/zsh-you-should-use

antigen bundle zsh-users/zsh-syntax-highlighting
antigen bundle zsh-users/zsh-autosuggestions
antigen theme spaceship-prompt/spaceship-prompt
antigen bundle zsh-users/zsh-history-substring-search
antigen apply




export PATH="/opt/homebrew/bin:$PATH"
export PATH="/opt/homebrew/sbin:$PATH"
export PATH=$HOME/.local/bin:$PATH
export PATH=$PATH:$HOME/scripts
export PATH=$PATH:$HOME/.docker/bin
export PATH=$PATH:$HOME/.cargo/bin

export PATH=$PATH:/usr/local/bin
export PATH=$PATH:/usr/local/sbin
export PATH=$PATH:/usr/bin
export PATH=$PATH:/bin

# export PATH=$PATH:$HOME/miniconda/bin/
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# zsh tab config
zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# zstyle ':completion:*' menu select
# prompt config
# https://spaceship-prompt.sh/
SPACESHIP_USER_SHOW=false
SPACESHIP_GIT_STATUS_UNTRACKED=
SPACESHIP_GIT_STATUS_MODIFIED="m"


# zsh fzf history
ZSH_FZF_HISTORY_SEARCH_BIND='^r'

alias rm="rm -i"
alias vim="nvim"
# alias vim="lvim"
alias r=". ranger"
alias ls="ls --color"
# alias htop="bashtop"
# alias top="htop"
alias css="cd ~/Documents/ObsidianVaults/Ram/.macbook/snippets/"


## dir and file alias
# alias -g h="~/"
# alias -g d="~/docker/data/"
# alias -g dc="~/docker/dockerCompose/"
# alias -g s="~/storage/public/"


export VISUAL=nvim;
export EDITOR=nvim;
#export VISUAL=lvim;
#export EDITOR=lvim;
# setopt incappendhistory
# setopt APPEND_HISTORY
setopt share_history # share command history data


#calculator
function = () {
	local IFS=' '
	local calc="${*//p/+}"
	calc="${calc//x/*}"
	bc -l <<<"scale=10;$calc"
}

HISTSIZE=8000
SAVEHIST=8000
HISTFILE=~/.zsh_history


# zsh-autosuggestions config
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_USE_ASYNC=true
ZSH_AUTOSUGGEST_MANUAL_REBIND=false


# check bind key using cat -v
bindkey "^[[1;3D" backward-word
bindkey "^[[1;3C" forward-word
bindkey "^A" beginning-of-line
bindkey "^E" end-of-line

# select one word in paths
autoload -U select-word-style
select-word-style bash

# history search
#bindkey '^[[A' history-substring-search-up
#bindkey '^[[B' history-substring-search-down

# bindkey "$terminfo[kcuu1]" history-substring-search-up
# bindkey "$terminfo[kcud1]" history-substring-search-down


# <tab> dont auto complete 
# https://github.com/ajeetdsouza/zoxide
# eval "$(zoxide init --cmd cd zsh)"

# zsh-history-substring-search configuration
bindkey '^[[A' history-substring-search-up # or '\eOA'
bindkey '\eOA' history-substring-search-up # or '\eOA'

bindkey '^[[B' history-substring-search-down # or '\eOB'
bindkey '\eOB' history-substring-search-down # or '\eOB'

HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE=1

#________________________________________________
# plugin code
# sudo will add before the command
sudo-command-line() {
    [[ -z $BUFFER ]] && zle up-history
    if [[ $BUFFER == sudo\ * ]]; then
        LBUFFER="${LBUFFER#sudo }"
    else
        LBUFFER="sudo $LBUFFER"
    fi
}
zle -N sudo-command-line
# Defined shortcut keys: [Esc] [Esc]
bindkey "\e\e\e" sudo-command-line


abbrev-alias -g dok="cd ~/docker/compose/"

#
## abbr 
# abbr import-aliases 
# abbr -g h="~/"
# abbr -g hd="~/docker"
# abbr -g hdd="~/docker/data/"
# abbr -g hdc="~/docker/dockerCompose/"




# ollama 
export OLLAMA_HOST="0.0.0.0"
export OLLAMA_MODELS=~/.ollama/models


# What OS are we running?
# for mac
if [[ $(uname) == "Darwin" ]]; then
    . "/Users/sauravahmed/.deno/env"
    echo "From a macOS environment!"
    # binding ollama to 0.0.0.0
    # launchctl setenv OLLAMA_HOST 0.0.0.0:11434
    HOMEBREW_NO_AUTO_UPDATE=1


# for linux
elif [[ $(uname) == "Linux" ]]; then
    echo "From a Linux environment!"
fi



# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/sauravahmed/.cache/lm-studio/bin"
# End of LM Studio CLI section

