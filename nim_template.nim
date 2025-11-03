# Template for generating repetitive code in Nim
# This template demonstrates how to create multiple similar functions using Nim's macro system

import macros

# Define a template that generates multiple similar functions
template generateFunctions(funcNamePrefix: untyped, count: static[int], returnType: typedesc) =
  # Generate 'count' number of functions with prefix 'funcNamePrefix'
  # Each function will return a value of type 'returnType'
  
  # Use static for loop to generate code at compile time
  for i in 0..<count:
    block:
      let funcName = ident($funcNamePrefix & $i)
      let code = quote do:
        proc `funcName`(): `returnType` =
          result = (`returnType`)(`i`)
      exec(code)

# Example usage of the template
generateFunctions(calc, 5, int)

# This will generate:
# proc calc0(): int = result = 0
# proc calc1(): int = result = 1
# proc calc2(): int = result = 2
# proc calc3(): int = result = 3
# proc calc4(): int = result = 4

# Another template for generating getter/setter pairs
template generateGettersSetters(typeName: untyped, fields: static seq[tuple[name: string, fieldType: string]]) =
  # Generate getter and setter methods for a type
  for field in fields:
    let fieldName = ident(field.name)
    let fieldTypeName = parseExpr(field.fieldType)
    let getterName = ident("get" & capitalizeAscii(field.name))
    let setterName = ident("set" & capitalizeAscii(field.name))
    
    # Generate getter
    let getterCode = quote do:
      proc `getterName`(obj: `typeName`): `fieldTypeName` =
        return obj.`fieldName`
    
    # Generate setter
    let setterCode = quote do:
      proc `setterName`(obj: var `typeName`, value: `fieldTypeName`) =
        obj.`fieldName` = value
    
    exec(getterCode)
    exec(setterCode)

# Example of a type to use with the getter/setter template
type
  Person = object
    name: string
    age: int

# Generate getters and setters for Person type
const personFields = @[("name", "string"), ("age", "int")]
generateGettersSetters(Person, personFields)

# Now you can use:
# var p: Person
# p.setName("Alice")
# echo p.getName()
# p.setAge(30)
# echo p.getAge()

# Template for generating enum with corresponding string conversion
template generateEnumWithStrings(enumName: untyped, values: static seq[string]) =
  # Generate enum and string conversion functions
  var enumCode = newNimNode(nnkEnumTy)
  enumCode.add(newEmptyNode())
  
  for val in values:
    enumCode.add(ident(val))
  
  let finalEnum = quote do:
    type `enumName` = `enumCode`
  
  exec(finalEnum)
  
  # Generate toString function
  let toStringProc = ident("toString" & $enumName)
  let toStringCode = quote do:
    proc `toStringProc`(e: `enumName`): string =
      case e
      `(
        for val in values:
          let valIdent = ident(val)
          result.add newTree(nnkOfBranch, 
            newTree(nnkDotExpr, ident("enumName"), valIdent),
            newLit(val)
          )
      )`
      else: "Unknown"
  
  exec(toStringCode)

# Example usage of enum template
const colors = @["Red", "Green", "Blue"]
generateEnumWithStrings(Color, colors)

# Now you can use:
# var c: Color = Red
# echo toStringColor(c)  # outputs "Red"