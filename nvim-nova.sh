#!/usr/bin/env bash
set -e # Sai se qualquer comando falhar

PID=$$ # Exibe o PID do script
echo $PID

# if not exist path `/tmp/neovim' then create
_d=/tmp/neovim
test -d $_d || mkdir $_d
#_d=/tmp/neovim
#[ ! -d "$_d" ] && mkdir -p "$_d"

nvim=/home/linuxbrew/.linuxbrew/bin/nvim
std_socket=$_d/neovim.socket
new_socket=$_d/$(uuidgen).nvim.socket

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

echo $PID >${socket}.PID

clean() {
    # Remove o socket configurado, se ele existir
    test -S $socket && rm $socket
    test -e ${socket}.PID && rm ${socket}.PID

    # pid=$(ps aux | awk '/[m]ason.*lua-language-server/ {print $2}')

    # if [ -n "$pid" ]; then
    #     echo "Matando processo $pid"
    #     kill -15 "$pid"
    # else
    #     echo "Nenhum processo encontrado"
    # fi

}

#=============================== Main =======================================
trap clean 0 1 2 15

# Executa o Neovim com o socket configurado
#NDE_APP_CONFIG=/home/ivan/.config/nvim-pde NVIM_APPNAME=nvim-pde NVIM_LISTEN_ADDRESS=${socket} ${nvim} "$@"
NDE_APP_CONFIG=/home/ivan/.config/nvim-nova NVIM_APPNAME=nvim-nova /home/linuxbrew/.linuxbrew/bin/nvim "$@"
# ----------------------------------------------------------------------------

exit 0
