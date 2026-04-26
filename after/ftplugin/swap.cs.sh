#!/usr/bin/env bash

# Caminho base (use "." se for no diretório atual)
BASE_DIR="."
LINK_NAME="$BASE_DIR/cs.lua"
TARGET_MONO="$BASE_DIR/mono.lua"
TARGET_DOTNET="$BASE_DIR/dotnet.lua"

# Verifica o destino atual do link
if [ -L "$LINK_NAME" ]; then
    CURRENT_TARGET=$(readlink "$LINK_NAME")

    if [[ "$CURRENT_TARGET" == *"mono.lua" ]]; then
        ln -sf "$TARGET_DOTNET" "$LINK_NAME"
        echo "🔁 Alternado para dotnet.lua"
    else
        ln -sf "$TARGET_MONO" "$LINK_NAME"
        echo "🔁 Alternado para mono.lua"
    fi
else
    # Se o link não existir, cria apontando para mono.lua
    ln -s "$TARGET_MONO" "$LINK_NAME"
    echo "🔗 Criado cs.lua apontando para mono.lua"
fi
