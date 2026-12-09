# AX-ZSH: Alex' Modular ZSH Configuration
# colormake.zshrc: Setup colormake(1)

# Is a system-wide ZSH command-not-found handler available?
if [[ -r /etc/zsh_command_not_found ]]; then
	source /etc/zsh_command_not_found
	return
fi

# Is Homebrew available?
if (( $+commands[brew] )); then
	# "brew" command available.
	local handler="$(brew --repository 2>/dev/null)/Library/Homebrew/command-not-found/handler.sh"
	if [[ -r "$handler" ]]; then
		source "$handler"
		return
	fi
fi

# No command-not-found handler found!
return 1
