#!/bin/bash

# Matar o processo do LSP
pid=$(ps aux | awk '/[m]ason.*lua-language-server/ {print $2}')
if [ -n "$pid" ]; then
    echo "Matando processo $pid"
    kill -15 "$pid"
else
    echo "Nenhum processo encontrado para lua-language-server"
fi

# Remover arquivos de socket se existirem
for file in /tmp/neovim/*.nvim.socket /tmp/neovim/*.nvim.socket.PID; do
    if [ -e "$file" ]; then
        echo "Removendo: $file"
        rm -f "$file"
    fi
done

# Pega todos os PIDs que tenham "nvim" no comando, exceto este próprio script
pids=$(ps aux | awk '/[n]vim/ {print $2}')

if [ -n "$pids" ]; then
    echo "Matando processos do Neovim:"
    echo "$pids"
    kill -15 $pids
else
    echo "Nenhum processo do Neovim encontrado."
fi

exit 0
