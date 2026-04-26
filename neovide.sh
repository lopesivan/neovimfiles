#!/usr/bin/env bash

echo $$ # Exibe o PID do script

nvim=/home/linuxbrew/.linuxbrew/bin/nvim
neovide=/home/ivan/.cargo/bin/neovide
std_socket=/tmp/neovim.socket
new_socket=/tmp/$(uuidgen).nvim.socket
args=(
	"--nofork"
)

main() {
	socket=$std_socket
	if test -S $std_socket; then
		# Verifica se o arquivo de socket padrão existe
		if lsof $std_socket >/dev/null; then
			# Se /tmp/neovim.socket está sendo usado, crie um novo socket
			socket=$new_socket
		else
			# Se /tmp/neovim.socket não está em uso, remova o socket e
			# use-o para nova instância
			rm $socket
			socket=$std_socket
		fi
	fi

	# Executa o Neovim com o socket configurado
	NDE_APP_CONFIG=/home/ivan/.config/nvim-pde NVIM_APPNAME=nvim-pde NVIM_LISTEN_ADDRESS=${socket} ${neovide} --neovim-bin=${nvim} "$@"
	# NVIM_APPNAME=nvim-pde NVIM_LISTEN_ADDRESS=${socket} ${neovide} ${args[@]} --neovim-bin=${nvim} "$@"
}

clean() {
	# Remove o socket configurado, se ele existir
	test -S $socket && rm $socket
}

#=============================== Main =======================================
trap clean 0 1 2 15
main "$@"
# ----------------------------------------------------------------------------
exit 0
