# Macro em Crystal para gerar métodos dinamicamente
macro define_methods(*names)
  {% for name in names %}
    def {{name.id}}
      puts "Método {{name.id}} foi chamado!"
    end
  {% end %}
end

# Usando o macro para definir múltiplos métodos
define_methods hello, world, crystal, macro

# Classe para demonstrar o uso do macro
class Example
  define_methods test1, test2, test3
end

# Exemplo de uso
hello
world
example = Example.new
example.test1
example.test2