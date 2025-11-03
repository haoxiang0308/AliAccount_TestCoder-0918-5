# Armazenar Dados em Array VBA e Salvar em Arquivo com Nome Aleatório

Este projeto contém uma macro em VBA (Visual Basic for Applications) que demonstra como:

1. Armazenar dados de uma planilha em um array
2. Salvar esses dados em um novo arquivo Excel com um nome aleatório

## Conteúdo

- `ArmazenarDadosArray.bas`: Arquivo contendo a macro VBA
- `planilha_teste.xlsx`: Arquivo Excel de exemplo (pode ser usado para testes)

## Como Usar

1. Abra o Excel
2. Pressione `ALT + F11` para abrir o Editor do VBA
3. Crie um novo módulo (`Insert > Module`)
4. Copie e cole o código da função `ArmazenarDadosEmArrayESalvar()` do arquivo `ArmazenarDadosArray.bas`
5. Execute a macro pressionando `F5` ou vá em `Run > Run Sub/UserForm`

## Funcionalidades

- Lê todos os dados da planilha ativa
- Armazena os dados em um array bidimensional
- Gera um nome de arquivo aleatório baseado na data/hora e um número aleatório
- Cria um novo arquivo Excel com os dados armazenados no array
- Salva o novo arquivo no mesmo diretório do arquivo original

A macro exibirá uma mensagem de confirmação quando o processo for concluído com sucesso.