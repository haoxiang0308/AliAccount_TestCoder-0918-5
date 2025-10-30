/**
 * Classe selada que representa diferentes estados possíveis
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    
    // Classe selada pode conter subclasses
    data class Dados(val conteudo: String) : Estado()
    data class Falha(val mensagem: String) : Estado()
}

// Exemplo de uso
fun main() {
    val estado: Estado = Estado.Sucesso
    
    when (estado) {
        is Estado.Carregando -> println("Carregando...")
        is Estado.Sucesso -> println("Operação bem-sucedida!")
        is Estado.Erro -> println("Ocorreu um erro!")
        is Estado.Dados -> println("Dados recebidos: ${estado.conteudo}")
        is Estado.Falha -> println("Falha: ${estado.mensagem}")
    }
}