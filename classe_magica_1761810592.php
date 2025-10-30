<?php

class ClasseMagica
{
    private $propriedades = [];
    
    // Método mágico __set
    public function __set($nome, $valor)
    {
        echo "Definindo propriedade '$nome' com valor '$valor'\n";
        $this->propriedades[$nome] = $valor;
    }
    
    // Método mágico __get
    public function &__get($nome)
    {
        if (array_key_exists($nome, $this->propriedades)) {
            echo "Acessando propriedade '$nome' com valor '{$this->propriedades[$nome]}'\n";
            return $this->propriedades[$nome];
        } else {
            echo "A propriedade '$nome' não existe\n";
            $null = null;
            return $null;
        }
    }
    
    // Método mágico __isset
    public function __isset($nome)
    {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }
    
    // Método mágico __unset
    public function __unset($nome)
    {
        echo "Removendo propriedade '$nome'\n";
        unset($this->propriedades[$nome]);
    }
    
    // Método mágico __call
    public function __call($metodo, $argumentos)
    {
        echo "Método '$metodo' chamado com argumentos: " . implode(', ', $argumentos) . "\n";
    }
    
    // Método mágico __toString
    public function __toString()
    {
        $props = [];
        foreach ($this->propriedades as $nome => $valor) {
            $props[] = "$nome: $valor";
        }
        return "ClasseMagica: [" . implode(', ', $props) . "]";
    }
    
    // Método mágico __construct
    public function __construct($dados = [])
    {
        echo "Instanciando ClasseMagica\n";
        foreach ($dados as $nome => $valor) {
            $this->propriedades[$nome] = $valor;
        }
    }
    
    // Método mágico __destruct
    public function __destruct()
    {
        echo "Destruindo instância de ClasseMagica\n";
    }
    
    // Método mágico __sleep
    public function __sleep()
    {
        echo "Preparando para serializar o objeto\n";
        return array_keys($this->propriedades);
    }
    
    // Método mágico __wakeup
    public function __wakeup()
    {
        echo "Restaurando objeto após desserialização\n";
    }
    
    // Método mágico __clone
    public function __clone()
    {
        echo "Clonando instância de ClasseMagica\n";
        $this->propriedades = $this->propriedades;
    }
}

// Exemplo de uso
$objeto = new ClasseMagica(['nome' => 'Exemplo', 'idade' => 30]);
$objeto->nova_propriedade = 'Novo valor';
echo $objeto->nome . "\n";
echo $objeto->nova_propriedade . "\n";
$objeto->metodoInexistente('arg1', 'arg2');
var_dump(isset($objeto->nome));
unset($objeto->idade);
echo $objeto . "\n";

// Testando serialização
$serializado = serialize($objeto);
$novoObjeto = unserialize($serializado);

// Testando clonagem
$clone = clone $objeto;