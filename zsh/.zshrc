# If you come from bash you might have to change your $PATH.

# Path to your Oh My Zsh installation.

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
ZSH_THEME="robbyrussell"
#ZSH_THEME="agnoster"
# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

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

# stamp shown in the history command output.
# You can set one of the optional three formats:
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.


# Which plugins would you like to load?
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)


# User configuration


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
# For a full list of active aliases, run `alias`.
#
# Example aliases


# pnpm
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export ZSH="$HOME/.oh-my-zsh"
[ -f "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh"




# Navigation rapide
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'                     # retour au répertoire précédent

# Amélioration de ls
alias ls='ls --color=auto'             # couleurs (si supportées)
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias tree='tree -C'                   # arborescence colorée

# Commandes avec confirmation
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'                       # demande confirmation avant suppression
alias ln='ln -i'

# mkdir avec parents
alias mkdir='mkdir -p'

# grep colorisé
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'

# Afficher l'utilisation du disque
alias df='df -h'
alias du='du -h'
alias dud='du -d 1 -h'                  # taille des dossiers du répertoire courant

# Historique
alias h='history'
alias hg='history | grep'               # recherche dans l'historique

# Recharger le shell
alias reload='source ~/.bashrc'         # ou ~/.zshrc selon le shell

# Faciliter les permissions
alias mx='chmod +x'                      # rendre exécutable

# Processus
alias psa='ps auxf'
alias psg='ps aux | grep -v grep | grep -i'  # cherche un processus

# Sortie de session
alias c='clear'
alias q='exit'



alias g='git'
alias gs='git status'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit -v'
alias gcmsg='git commit -m'
alias gco='git checkout'
alias gb='git branch'
alias gd='git diff'
alias gl='git log --oneline --graph --all'
alias gp='git push'
alias gpl='git pull'
alias gst='git status -sb'
alias grm='git rm'
alias grb='git rebase'
alias grh='git reset HEAD'


# Commandes de base
alias d='docker'
alias dc='docker compose'                # Docker Compose V2 (plugin)
alias d-c='docker-compose'                # ancienne version standalone

# Gestion des conteneurs
alias dps='docker ps'                     # conteneurs actifs
alias dpsa='docker ps -a'                  # tous les conteneurs
alias dst='docker start'
alias dsto='docker stop'
alias drest='docker restart'
alias drm='docker rm'                      # supprimer un conteneur
alias drmi='docker rmi'                    # supprimer une image

# Logs et exec
alias dlogs='docker logs -f'                # suivre les logs d'un conteneur
alias dex='docker exec -it'                 # exécuter une commande interactive

# Images
alias dim='docker images'
alias dimg='docker images | grep'           # filtrer les images
alias dbuild='docker build -t'              # construire une image

# Nettoyage
alias dprune='docker system prune -f'       # supprimer conteneurs/volumes/images inutilisés
alias dpruneall='docker system prune -a -f' # nettoyage complet (attention)

# Docker Compose (sous-commandes fréquentes)
alias dcu='docker compose up -d'            # démarrer en arrière-plan
alias dcd='docker compose down'             # arrêter et supprimer les conteneurs
alias dcl='docker compose logs -f'          # logs de tous les services
alias dce='docker compose exec'             # exec dans un service
alias dcr='docker compose run --rm'         # lancer une commande ponctuelle
