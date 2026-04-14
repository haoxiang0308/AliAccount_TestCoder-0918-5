# Template Generator em Nim para Código Repetitivo
# Este template demonstra como usar macros e templates em Nim
# para gerar código repetitivo de forma eficiente

import strformat, sequtils, times

# Template básico para gerar funções similares
template generateFunctions(funcNames: varargs[string], returnType: typedesc) =
  ## Gera múltiplas funções com padrões similares
  for funcName in funcNames:
    echo &"proc {funcName}(x: int): {returnType} = x * 2"

# Macro para gerar estruturas de dados repetitivas
macro generateRecords(names: varargs[untyped]): untyped =
  ## Gera múltiplos tipos record com padrão similar
  result = newStmtList()
  for i, name in names:
    let typeName = ident($name)
    let recordDef = quote do:
      type `typeName` = object
        id: int
        name: string
        createdAt: DateTime
    result.add(recordDef)

# Template para gerar loops de processamento
template processItems[T](items: seq[T], operation: untyped) =
  ## Aplica uma operação a todos os itens de uma sequência
  for item in items:
    operation

# Exemplo de uso: Gerador de CRUD operations
macro generateCRUD(entityName: untyped): untyped =
  ## Gera operações básicas de CRUD para uma entidade
  let entity = $entityName
  let entityType = ident(entity)
  
  result = newStmtList()
  
  # Generate create procedure
  let createProc = quote do:
    proc create`entityType`(data: string): `entityType` =
      echo &"Creating {`entityType`}: {data}"
      result = `entityType`(id: 0, name: "", createdAt: now())
  
  # Generate read procedure  
  let readProc = quote do:
    proc read`entityType`(id: int): `entityType` =
      echo &"Reading {`entityType`} with id: {id}"
      result = `entityType`(id: id, name: "", createdAt: now())
  
  # Generate update procedure
  let updateProc = quote do:
    proc update`entityType`(id: int, data: string): `entityType` =
      echo &"Updating {`entityType`} {id}: {data}"
      result = `entityType`(id: id, name: data, createdAt: now())
  
  # Generate delete procedure
  let deleteProc = quote do:
    proc delete`entityType`(id: int): bool =
      echo &"Deleting {`entityType`} with id: {id}"
      result = true
  
  result.add(createProc)
  result.add(readProc)
  result.add(updateProc)
  result.add(deleteProc)

# Exemplo de template para geração de testes
template generateTests(testNames: varargs[string]) =
  ## Gera múltiplos testes com padrão similar
  for testName in testNames:
    echo &"test \"{testName}\":"
    echo "  assert true  # Placeholder test"
    echo ""

# Demonstração de uso
when isMainModule:
  echo "# === Exemplo 1: Gerando Records ==="
  generateRecords(User, Product, Order)
  
  echo "\n# === Exemplo 2: Gerando CRUD para User ==="
  # generateCRUD(User)  # Descomentar para gerar código real
  
  echo "\n# === Exemplo 3: Gerando Testes ==="
  generateTests("testAddition", "testSubtraction", "testMultiplication")
  
  echo "\n# === Exemplo 4: Processando Items ==="
  let numbers = @[1, 2, 3, 4, 5]
  processItems(numbers):
    echo &"Processing item: {item}"
  
  echo "\n# Template gerado com sucesso!"
  echo "# Este arquivo pode ser usado como base para gerar código repetitivo"
  echo "# em projetos Nim usando macros e templates."
