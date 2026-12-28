# https://medium.com/@ravibelwal/mastering-zshrc-on-macos-a-developers-guide-2b2c7e1e058a

# https://scottspence.com/posts/speeding-up-my-zsh-shell
# shuck:disable=C001
DISABLE_AUTO_UPDATE="true"
DISABLE_MAGIC_FUNCTIONS="true"
DISABLE_COMPFIX="true"

# export PROMPT_EOL_MARK=''

zmodload zsh/zprof

# https://www.danielmoch.com/posts/2018/11/zsh-compinit-rtfm/
autoload -Uz compinit
if [ "$(date +'%j')" != "$(stat -f '%Sm' -t '%j' ~/.zcompdump 2>/dev/null)" ]; then
	compinit
else
	compinit -C
fi

path+=('/usr/local/texlive/2025/bin/universal-darwin/')
path+=('/Users/olivier/Library/Python/3.9/bin/')
path+=('/usr/local/bin/')
path+=('/Users/olivier/.cargo/bin/')
path+=('/Users/olivier/.local/bin')

# brew
eval "$(/opt/homebrew/bin/brew shellenv)"

export PATH
export EDITOR="nvim"

# source '/Users/olivier/.zsh/zsh-auto-venv/zsh-auto-venv.zsh'

# starship
SPACESHIP_PROMPT_ORDER=(
	time
	user
	dir
	git
	line_sep
	char
)
eval "$(starship init zsh)"

# zoxide
eval "$(zoxide init zsh)"

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

# direnv
# eval "$(direnv hook zsh)"

bindkey -v

# opam
[[ ! -r '/Users/olivier/.opam/opam-init/init.zsh' ]] || source '/Users/olivier/.opam/opam-init/init.zsh' >/dev/null 2>/dev/null

# devbox
# eval "$(devbox global shellenv --init-hook)"
# ty
# eval "$(ty generate-shell-completion zsh)"

# eza
alias ls='eza'
alias nvim12='NVIM_APPNAME=nvim-12 nvim'
alias nvim13='NVIM_APPNAME=nvim-13 nvim'

# pnpm
# export PNPM_HOME="/Users/olivier/Library/pnpm"
# case ":$PATH:" in
# *":$PNPM_HOME/bin:"*) ;;
# *) export PATH="$PNPM_HOME/bin:$PATH" ;;
# esac

# >>> Magnitude CLI PATH >>>
case "$PATH" in
"$HOME/.magnitude/bin" | "$HOME/.magnitude/bin":*) ;;
*) export PATH="$HOME/.magnitude/bin:$PATH" ;;
esac
# <<< Magnitude CLI PATH <<<

# OpenClaw Completion
[ -f "/Users/olivier/.openclaw/completions/openclaw.zsh" ] && source "/Users/olivier/.openclaw/completions/openclaw.zsh"

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac
eval "$(~/.local/bin/mise activate zsh)"
