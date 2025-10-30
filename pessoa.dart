class Pessoa {
  String nome;
  int idade;
  String? endereco;

  // Construtor padrão
  Pessoa(this.nome, this.idade, {this.endereco});

  // Construtor nomeado
  Pessoa.comEndereco(this.nome, this.idade, this.endereco);

  // Outro construtor nomeado
  Pessoa.anonima(this.idade) : nome = "Anônimo", endereco = null;

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, endereco: $endereco)';
  }
}