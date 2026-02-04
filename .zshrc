#
# START OF CUSTOM SHENANIGANS
#

# Open Podbase code-workspace from anywhere in the computer
PODBASE_CODE_WORKSPACE_LOCATION=~/podbase/develop.code-workspace
alias vscpodbase='vsc $PODBASE_CODE_WORKSPACE_LOCATION'
alias crsrpodbase='cursor $PODBASE_CODE_WORKSPACE_LOCATION'
alias dockerstopall='docker stop $(docker ps -a -q)'
alias dockerremoveall='docker rm $(docker ps -a -q)'
alias magick='convert'

# Save current directory to a file
chpwd() {
  pwd > ~/.last_dir
}

# When starting a new session, cd into the last directory
if [ -f ~/.last_dir ]; then
  cd "$(cat ~/.last_dir)"
fi


# Automatically load node version manager on launch
export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Start the SSH agent if not running, need for docker image building
if [ -z "$SSH_AUTH_SOCK" ]; then
    eval $(ssh-agent -s)
    ssh-add ~/.ssh/id_rsa
fi

# Show Kubernetes context and namespace on the right side of the prompt
KUBE_PS1_SYMBOL_ENABLE=true
KUBE_PS1_CTX_COLOR=blue
KUBE_PS1_NS_COLOR=green
KUBE_PS1_SEPARATOR=''
RPROMPT='$(kube_ps1)'

# Path for krew
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

# Set default kubectl editor
export KUBE_EDITOR="nvim"

# Aliases
alias n='nvim'
alias explore='explorer.exe .'

# Functions
kdelpevicted() {
  local pods_to_delete=$(kubectl get pods | grep Evicted | awk '{print $1}')
  if [ -n "$pods_to_delete" ]; then
    echo $pods_to_delete | xargs kubectl delete pod
  else
    echo "No evicted pods to delete."
  fi
}

kdelperror() {
  local pods_to_delete=$(kubectl get pods | grep Error | awk '{print $1}')
  if [ -n "$pods_to_delete" ]; then
    echo $pods_to_delete | xargs kubectl delete pod
  else
    echo "No evicted pods to delete."
  fi
}

kdelpcontainerstatusunknown() {
  local pods_to_delete=$(kubectl get pods | grep ContainerStatusUnknown | awk '{print $1}')
  if [ -n "$pods_to_delete" ]; then
    echo $pods_to_delete | xargs kubectl delete pod
  else
    echo "No evicted pods to delete."
  fi
}

kdelpoomkilled() {
  local pods_to_delete=$(kubectl get pods | grep OOMKilled | awk '{print $1}')
  if [ -n "$pods_to_delete" ]; then
    echo $pods_to_delete | xargs kubectl delete pod
  else
    echo "No evicted pods to delete."
  fi
}

kdelpcrashloopbackoff() {
  local pods_to_delete=$(kubectl get pods | grep CrashLoopBackOff | awk '{print $1}')
  if [ -n "$pods_to_delete" ]; then
    echo $pods_to_delete | xargs kubectl delete pod
  else
    echo "No evicted pods to delete."
  fi
}

#
# END OF CUSTOM SHENANIGANS
#

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(zsh-autosuggestions zsh-syntax-highlighting kubectl docker vscode kube-ps1)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
