def main():
    while True:
        print("\n=== Calculadora Simples ===")
        print("Escolha uma operação:")
        print("1 - Soma")
        print("2 - Subtração")
        print("3 - Multiplicação")
        print("4 - Divisão")
        print("5 - Sair")

        opcao = input("Digite sua opção (1-5): ").strip()

        if opcao == "5":
            print("Saindo...")
            break

        if opcao not in {"1", "2", "3", "4"}:
            print("Opção inválida!")
            continue

        try:
            num1 = float(input("Digite o primeiro número: "))
            num2 = float(input("Digite o segundo número: "))
        except ValueError:
            print("Erro: digite números válidos.")
            continue

        if opcao == "1":
            print(f"Resultado: {num1} + {num2} = {num1 + num2}")
        elif opcao == "2":
            print(f"Resultado: {num1} - {num2} = {num1 - num2}")
        elif opcao == "3":
            print(f"Resultado: {num1} * {num2} = {num1 * num2}")
        elif opcao == "4":
            if num2 == 0:
                print("Erro: Divisão por zero!")
            else:
                print(f"Resultado: {num1} / {num2} = {num1 / num2:.2f}")


if __name__ == "__main__":
    main()