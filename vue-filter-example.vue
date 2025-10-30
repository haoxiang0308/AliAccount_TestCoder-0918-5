<template>
  <div>
    <h1>Exemplo de Filtragem em Vue</h1>
    
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    
    <ul>
      <li v-for="item in filteredItems" :key="item.id">
        {{ item.name }} - {{ item.category }}
      </li>
    </ul>
    
    <button @click="saveToFile">Salvar Lista Filtrada em Arquivo</button>
  </div>
</template>

<script>
export default {
  name: 'VueFilterExample',
  data() {
    return {
      searchTerm: '',
      items: [
        { id: 1, name: 'Produto A', category: 'Eletrônicos' },
        { id: 2, name: 'Produto B', category: 'Roupas' },
        { id: 3, name: 'Produto C', category: 'Eletrônicos' },
        { id: 4, name: 'Produto D', category: 'Livros' },
        { id: 5, name: 'Produto E', category: 'Roupas' },
        { id: 6, name: 'Produto F', category: 'Livros' }
      ]
    }
  },
  computed: {
    // Propriedade computada para filtrar a lista com base no termo de busca
    filteredItems() {
      if (!this.searchTerm) {
        return this.items;
      }
      return this.items.filter(item => 
        item.name.toLowerCase().includes(this.searchTerm.toLowerCase()) ||
        item.category.toLowerCase().includes(this.searchTerm.toLowerCase())
      );
    }
  },
  methods: {
    // Método para salvar a lista filtrada em um arquivo com nome aleatório
    saveToFile() {
      const dataToSave = JSON.stringify(this.filteredItems, null, 2);
      
      // Gerar nome de arquivo aleatório
      const randomFileName = `filtered-items-${Math.floor(Math.random() * 1000000)}.json`;
      
      // Criar blob e link para download
      const blob = new Blob([dataToSave], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const link = document.createElement('a');
      
      link.href = url;
      link.download = randomFileName;
      document.body.appendChild(link);
      link.click();
      
      // Limpar após o download
      document.body.removeChild(link);
      URL.revokeObjectURL(url);
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  margin-bottom: 20px;
  padding: 8px;
  width: 300px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 5px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}

button {
  margin-top: 20px;
  padding: 10px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #359c6d;
}
</style>