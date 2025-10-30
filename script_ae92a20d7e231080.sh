#!/bin/bash

# Função para verificar se um número é par
eh_par() {
    local numero=$1
    
    # Verifica se o número é divisível por 2
    if [ $((numero % 2)) -eq 0 ]; then
        return 0  # Verdadeiro (par)
    else
        return 1  # Falso (ímpar)
    fi
}

# Exemplo de uso:
# if eh_par 4; then
#     echo "O número é par"
# else
#     echo "O número é ímpar"
# fi