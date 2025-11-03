// Arquivo Thrift com definição de serviço RPC
namespace java com.exemplo.servico
namespace cpp exemplo.servico
namespace py exemplo.servico

// Definição de tipos
struct Usuario {
  1: i32 id,
  2: string nome,
  3: string email
}

struct MensagemResposta {
  1: bool sucesso,
  2: string mensagem,
  3: optional string dados
}

// Exceção personalizada
exception ErroServico {
  1: i32 codigo,
  2: string descricao
}

// Definição do serviço
service ServicoExemplo {
  // Métodos básicos
  bool ping(),
  
  // Operações matemáticas
  i32 soma(1: i32 a, 2: i32 b),
  i32 subtrai(1: i32 a, 2: i32 b),
  i32 multiplica(1: i32 a, 2: i32 b),
  i32 divide(1: i32 a, 2: i32 b) throws (1: ErroServico erro),
  
  // Operações com usuários
  list<Usuario> listaUsuarios(),
  Usuario obtemUsuario(1: i32 id) throws (1: ErroServico erro),
  MensagemResposta criaUsuario(1: Usuario usuario) throws (1: ErroServico erro),
  MensagemResposta atualizaUsuario(1: Usuario usuario) throws (1: ErroServico erro),
  bool removeUsuario(1: i32 id) throws (1: ErroServico erro),
  
  // Operações de string
  string ecoaMensagem(1: string mensagem),
  i32 calculaTamanho(1: string texto)
}