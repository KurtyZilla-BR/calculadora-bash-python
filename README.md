# Calculadora Simples (Bash & Python)

Repositório com uma calculadora de console contendo soma, subtração, multiplicação e divisão.

## Como executar o arquivo `.sh`

1. Garanta que o utilitário `bc` esteja instalado (em sistemas baseados em Debian/Ubuntu):

   ```bash
   sudo apt-get update && sudo apt-get install -y bc
   ```

2. Dê permissão de execução ao script e rode-o:

   ```bash
   chmod +x calculadora.sh
   ./calculadora.sh
   ```

## Como funciona o código em Python (`calculadora.py`)

- A função `main()` mantém o menu em execução contínua com um laço `while True:`, permitindo fazer várias operações seguidas.
- As opções `1` a `4` executam soma, subtração, multiplicação e divisão; a opção `5` encerra o ciclo com `break`.
- Há validação de opção inválida (`continue`), tratamento de entradas não numéricas (`try/except ValueError`) e bloqueio de divisão por zero.
- O bloco `if __name__ == "__main__": main()` garante que a calculadora só inicia quando o arquivo é executado diretamente.
