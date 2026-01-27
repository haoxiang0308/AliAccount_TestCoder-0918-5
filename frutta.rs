use std::env;
use std::fs::File;
use std::io::{self, Write};
use rand::Rng;

// Definindo um enum para representar diferentes tipos de frutas
enum Fruta {
    Apple,
    Banana,
    Orange,
}

// Função que usa match para lidar com os valores do enum
fn processa_fruta(f: Fruta) -> &'static str {
    match f {
        Fruta::Apple => "Esta é uma maçã",
        Fruta::Banana => "Esta é uma banana",
        Fruta::Orange => "Esta é uma laranja",
    }
}

// Função para gerar um nome de arquivo aleatório
fn gera_nome_arquivo() -> String {
    let mut rng = rand::thread_rng();
    format!("fruta_{}.txt", rng.gen_range(1000..9999))
}

fn main() -> io::Result<()> {
    // Criando instâncias do enum
    let fruta1 = Fruta::Apple;
    let fruta2 = Fruta::Banana;
    let fruta3 = Fruta::Orange;

    // Processando cada fruta usando match
    let resultado1 = processa_fruta(fruta1);
    let resultado2 = processa_fruta(fruta2);
    let resultado3 = processa_fruta(fruta3);

    // Gerando nome de arquivo aleatório
    let nome_arquivo = gera_nome_arquivo();

    println!("Salvando resultados em: {}", nome_arquivo);

    // Abrindo o arquivo para escrita
    let mut arquivo = File::create(&nome_arquivo)?;

    // Escrevendo os resultados no arquivo
    writeln!(arquivo, "{}", resultado1)?;
    writeln!(arquivo, "{}", resultado2)?;
    writeln!(arquivo, "{}", resultado3)?;

    println!("Arquivo '{}' criado com sucesso!", nome_arquivo);

    Ok(())
}