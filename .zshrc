# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="agnosterzak"

plugins=( 
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh


# Display Pokemon-colorscripts
# Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts#on-other-distros-and-macos
#pokemon-colorscripts --no-title -s -r #without fastfetch
#pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -

# fastfetch. Will be disabled if above colorscript was chosen to install
fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc

# Set-up icons for files/directories in terminal using lsd
alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'

# Go variables and path
export GOROOT=/usr/local/go
export GOPATH=$HOME/go
export PATH=$PATH:$GOROOT/bin:$GOPATH/bin:$PATH

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - bash)"

# Restart your shell for the changes to take effect.

# Load pyenv-virtualenv automatically by adding
# the following to ~/.bashrc:

eval "$(pyenv virtualenv-init -)"


# Created by `pipx` on 2026-02-14 18:30:55
export PATH="$PATH:/home/kali/.local/bin"

# --- Strix AI Local Configuration ---
# Tell Strix to use the Ollama provider and your specific model
#export STRIX_LLM="ollama/qwen-hacked:latest"

# Point Strix to your local Ollama instance
#export LLM_API_BASE="http://localhost:11434/v1"

# Placeholder key (required by the tool, but ignored by Ollama)
#export LLM_API_KEY="local-dev"
# ------------------------------------

# --- Strix AI Configuration (Zhipu AI / GLM) ---

# 1. Zhipu AI (BigModel) API Endpoint
export LLM_API_BASE="https://open.bigmodel.cn/api/paas/v4/"

# 2. Your Specific Zhipu Key
export LLM_API_KEY="babd817e24434ccabd3c7d55e1973c0f.4qvwtxgLzgZIEP7W3Z_DJIOg"

# 3. Model: GLM-4 (Powerful) or GLM-4-Flash (Fast/Free tier)
# We use the 'openai/' prefix so Strix knows how to talk to it.
export STRIX_LLM="openai/glm-4"

alias cai="~/cai_env/bin/cai"
export PATH=$PATH:$HOME/go/bin
export PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH=$(which google-chrome)

# Claude Code + OpenRouter
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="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"
export ANTHROPIC_API_KEY=""
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
export ANTHROPIC_MODEL="stepfun/step-3.5-flash"
