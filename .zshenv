#
# ~/.zshenv — ambiente do zsh
# Só coisas de ambiente aqui; aliases e plugins ficam no ~/.zshrc.
#

# opencode (preservado do ~/.bashrc antigo)
export PATH="$HOME/.opencode/bin:$PATH"

# Editor e pagers
export EDITOR="micro"
export VISUAL="micro"
export SUDO_EDITOR="micro"
export PAGER="less"
export MANPAGER="less"
export LESS="-R"

# Tema do bat para combinar com o terminal
export BAT_THEME="Catppuccin Mocha"

# Konsole já anuncia truecolor; garante o suporte em outros terminais também
if [[ -z ${COLORTERM:-} ]]; then
  export COLORTERM="truecolor"
fi

# Starship
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
. "$HOME/.cargo/env"
