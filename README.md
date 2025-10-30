# Exemplos de Propriedade Computada em Vue para Filtrar Lista e Salvar em Arquivo

Este repositório contém exemplos de como usar propriedades computadas em Vue.js para filtrar uma lista e salvar os resultados em um arquivo com nome aleatório.

## Arquivos

### 1. `vue-filter-component.js`
- Contém um componente Vue com uma propriedade computada para filtrar uma lista de itens
- Inclui uma função para salvar os itens filtrados em um arquivo JSON com nome aleatório
- O nome do arquivo é gerado combinando timestamp e uma string aleatória

### 2. `ExampleComponent.vue`
- Componente Vue completo com template, script e estilos
- Interface de usuário com campo de filtro e botão para salvar
- Demonstra o uso prático da propriedade computada e da função de salvamento

### 3. `vue-filter-save-example.js`
- Versão estendida com múltiplas opções para gerar nomes de arquivos aleatórios
- Suporte para salvar em diferentes formatos (JSON, CSV, TXT)
- Diferentes formatos de nomes de arquivos: timestamp, UUID-like, legível

## Funcionalidades

- **Propriedade Computada**: A propriedade `filteredItems` filtra a lista com base no valor de um campo de filtro
- **Geração de Nome Aleatório**: Funções para criar nomes de arquivo únicos usando diferentes estratégias
- **Exportação de Dados**: Capacidade de salvar os itens filtrados em formato JSON, CSV ou TXT
- **Filtro Flexível**: O filtro considera tanto o nome quanto a categoria dos itens

## Uso

Os componentes podem ser usados em qualquer aplicação Vue 3. A propriedade computada `filteredItems` se atualiza automaticamente quando o filtro ou a lista original mudam, graças ao sistema de reatividade do Vue.

A função `saveFilteredItemsToFile` ou `saveFilteredItemsInFormat` pode ser chamada para baixar os dados filtrados como um arquivo com nome aleatório.