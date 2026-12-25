#!/bin/bash

# Calculadora Simples em Bash

echo "=== Calculadora Simples ==="
echo "Escolha uma operação:"
echo "1 - Soma"
echo "2 - Subtração"
echo "3 - Multiplicação"
echo "4 - Divisão"
echo "5 - Sair"

read -p "Digite sua opção (1-5): " opcao

case $opcao in
    1)
        read -p "Digite o primeiro número: " num1
        read -p "Digite o segundo número: " num2
        resultado=$(echo "$num1 + $num2" | bc)
        echo "Resultado: $num1 + $num2 = $resultado"
        ;;
    2)
        read -p "Digite o primeiro número: " num1
        read -p "Digite o segundo número: " num2
        resultado=$(echo "$num1 - $num2" | bc)
        echo "Resultado: $num1 - $num2 = $resultado"
        ;;
    3)
        read -p "Digite o primeiro número: " num1
        read -p "Digite o segundo número: " num2
        resultado=$(echo "$num1 * $num2" | bc)
        echo "Resultado: $num1 * $num2 = $resultado"
        ;;
    4)
        read -p "Digite o primeiro número: " num1
        read -p "Digite o segundo número: " num2
        if [ "$num2" -eq 0 ]; then
            echo "Erro: Divisão por zero!"
        else
            resultado=$(echo "scale=2; $num1 / $num2" | bc)
            echo "Resultado: $num1 / $num2 = $resultado"
        fi
        ;;
    5)
        echo "Saindo..."
        exit 0
        ;;
    *)
        echo "Opção inválida!"
        ;;
esac