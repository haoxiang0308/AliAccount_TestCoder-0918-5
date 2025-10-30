<template>
  <div class="filter-component">
    <h2>Filtro de Lista</h2>
    
    <div class="controls">
      <input 
        v-model="searchTerm" 
        type="text" 
        placeholder="Filtrar itens..." 
        class="search-input"
      />
      
      <button @click="saveFilteredData" class="save-button">
        Salvar Dados Filtrados
      </button>
    </div>
    
    <ul class="item-list">
      <li v-for="item in filteredList" :key="item.id" class="item">
        {{ item.name }} - {{ item.category }}
      </li>
    </ul>
    
    <div class="stats">
      <p>Total de itens: {{ items.length }}</p>
      <p>Itens filtrados: {{ filteredList.length }}</p>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FilteredListComponent',
  data() {
    return {
      searchTerm: '',
      items: [
        { id: 1, name: 'Produto A', category: 'Eletrônicos' },
        { id: 2, name: 'Produto B', category: 'Roupas' },
        { id: 3, name: 'Produto C', category: 'Eletrônicos' },
        { id: 4, name: 'Produto D', category: 'Livros' },
        { id: 5, name: 'Produto E', category: 'Roupas' },
        { id: 6, name: 'Produto F', category: 'Eletrônicos' },
        { id: 7, name: 'Produto G', category: 'Casa' },
        { id: 8, name: 'Produto H', category: 'Livros' }
      ]
    }
  },
  computed: {
    filteredList() {
      // Propriedade computada para filtrar a lista com base no termo de busca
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
    // Função para gerar um nome de arquivo aleatório
    generateRandomFileName(extension = 'json') {
      const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
      let result = '';
      for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
      }
      return `${result}.${extension}`;
    },
    
    // Método para salvar os dados filtrados em um arquivo com nome aleatório
    saveFilteredData() {
      const dataToSave = this.filteredList;
      const fileName = this.generateRandomFileName('json');
      
      // Converter os dados para JSON
      const jsonData = JSON.stringify(dataToSave, null, 2);
      
      // Criar um blob com os dados
      const blob = new Blob([jsonData], { type: 'application/json' });
      
      // Criar um link temporário para download
      const url = URL.createObjectURL(blob);
      const link = document.createElement('a');
      link.href = url;
      link.download = fileName;
      
      // Simular clique para download
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
      
      // Limpar o objeto URL
      URL.revokeObjectURL(url);
      
      console.log(`Dados filtrados salvos em: ${fileName}`);
    }
  }
}
</script>

<style scoped>
.filter-component {
  padding: 20px;
  max-width: 600px;
  margin: 0 auto;
  font-family: Arial, sans-serif;
}

.controls {
  margin-bottom: 20px;
  display: flex;
  gap: 10px;
  align-items: center;
}

.search-input {
  padding: 8px 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  flex: 1;
}

.save-button {
  padding: 8px 16px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

.save-button:hover {
  background-color: #359c6d;
}

.item-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.item {
  padding: 10px;
  border-bottom: 1px solid #eee;
  background-color: #f9f9f9;
  margin-bottom: 5px;
  border-radius: 4px;
}

.stats {
  margin-top: 20px;
  padding: 10px;
  background-color: #f0f0f0;
  border-radius: 4px;
}
</style>