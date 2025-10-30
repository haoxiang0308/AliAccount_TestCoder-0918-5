# Macro para gerar métodos dinamicamente
module MethodGenerator
  macro define_methods(*names)
    {% for name in names %}
      def {{name.id}}
        puts "Método {{name.id}} foi chamado!"
        return "{{name.id}} executado"
      end
    {% endfor %}
  end
end

class ExampleClass
  include MethodGenerator
  
  # Usando o macro para definir vários métodos
  define_methods(hello, world, crystal, programming, awesome)
end

# Exemplo de uso
obj = ExampleClass.new
obj.hello
obj.world
obj.crystal
obj.programming
obj.awesome