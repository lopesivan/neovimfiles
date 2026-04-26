#!/usr/bin/env bash

nvim=/home/linuxbrew/.linuxbrew/bin/nvim
std_socket=/tmp/neovim.socket
new_socket=/tmp/$(uuidgen).nvim.socket

main() {
	socket=$std_socket
	if test -S $std_socket; then
		# Verifica se o arquivo de socket padrão existe
		if lsof $std_socket >/dev/null; then
			for f in ${@}; do
				NDE_APP_CONFIG=/home/ivan/.config/nvim-pde NVIM_APPNAME=nvim-pde ${nvim} --server ${socket} --remote $PWD/$f
			done
		fi
	else
		NDE_APP_CONFIG=/home/ivan/.config/nvim-pde NVIM_APPNAME=nvim-pde NVIM_LISTEN_ADDRESS=${socket} ${nvim} $@
	fi
}

clean() {
	# if exist path `sock' then remove.
	#_s=sock
	#test -S $_s && rm $_s
	echo $pid
}

#=================================== main ====================================
trap clean 0 1 2 15
main $@
# ----------------------------------------------------------------------------
exit 0
