<template>
  <div class="filtro-container">
    <h3>Filtrar e Salvar Lista</h3>
    <input 
      v-model="filtro" 
      placeholder="Digite para filtrar..." 
      class="filtro-input"
    />
    <ul class="lista-itens">
      <li v-for="item in listaFiltrada" :key="item.id" class="item">
        {{ item.nome }} - {{ item.categoria }}
      </li>
    </ul>
    <button @click="salvarListaFiltrada" class="botao-salvar">
      Salvar Lista Filtrada (Nome Aleatório)
    </button>
  </div>
</template>

<script>
export default {
  name: 'ComponenteFiltro',
  data() {
    return {
      filtro: '',
      itens: [
        { id: 1, nome: 'Teclado', categoria: 'Eletrônicos', preco: 150.00 },
        { id: 2, nome: 'Camiseta', categoria: 'Vestuário', preco: 45.00 },
        { id: 3, nome: 'Mouse', categoria: 'Eletrônicos', preco: 80.00 },
        { id: 4, nome: 'Livro', categoria: 'Educação', preco: 35.00 },
        { id: 5, nome: 'Calça', categoria: 'Vestuário', preco: 120.00 },
        { id: 6, nome: 'Tablet', categoria: 'Eletrônicos', preco: 800.00 }
      ]
    }
  },
  computed: {
    // Propriedade computada que filtra a lista com base no termo de busca
    listaFiltrada() {
      if (!this.filtro) {
        return this.itens;
      }
      
      return this.itens.filter(item => 
        item.nome.toLowerCase().includes(this.filtro.toLowerCase()) ||
        item.categoria.toLowerCase().includes(this.filtro.toLowerCase())
      );
    }
  },
  methods: {
    // Função para gerar nome de arquivo aleatório
    gerarNomeArquivoAleatorio(extensao = 'json') {
      const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
      let nome = '';
      for (let i = 0; i < 12; i++) {
        nome += caracteres.charAt(Math.floor(Math.random() * caracteres.length));
      }
      return `${nome}.${extensao}`;
    },
    
    // Método para salvar a lista filtrada em um arquivo com nome aleatório
    salvarListaFiltrada() {
      const dadosParaSalvar = this.listaFiltrada;
      const nomeArquivo = this.gerarNomeArquivoAleatorio('json');
      
      const dadosJson = JSON.stringify(dadosParaSalvar, null, 2);
      const blob = new Blob([dadosJson], { type: 'application/json' });
      
      const url = URL.createObjectURL(blob);
      const link = document.createElement('a');
      link.href = url;
      link.download = nomeArquivo;
      
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
      
      URL.revokeObjectURL(url);
      
      console.log(`Lista filtrada salva em: ${nomeArquivo}`);
    }
  }
}
</script>

<style scoped>
.filtro-container {
  padding: 20px;
  max-width: 500px;
  margin: 0 auto;
  border: 1px solid #ddd;
  border-radius: 8px;
  background-color: #f9f9f9;
}

.filtro-input {
  width: 100%;
  padding: 10px;
  margin-bottom: 15px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.lista-itens {
  list-style-type: none;
  padding: 0;
  margin: 0;
}

.item {
  padding: 8px;
  margin: 5px 0;
  background-color: white;
  border: 1px solid #eee;
  border-radius: 4px;
}

.botao-salvar {
  margin-top: 15px;
  padding: 10px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.botao-salvar:hover {
  background-color: #359c6d;
}
</style>