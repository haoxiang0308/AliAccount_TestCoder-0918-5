<template>
  <div class="example-component">
    <h2>Filtrar e Salvar Lista</h2>
    
    <!-- Campo de filtro -->
    <div class="filter-section">
      <label for="filter-input">Filtrar itens:</label>
      <input 
        id="filter-input" 
        v-model="filter" 
        type="text" 
        placeholder="Digite para filtrar por nome ou categoria..." 
      />
    </div>
    
    <!-- Lista de itens filtrados -->
    <div class="items-section">
      <h3>Itens filtrados ({{ filteredItems.length }} itens encontrados):</h3>
      <ul>
        <li v-for="item in filteredItems" :key="item.id">
          {{ item.name }} - {{ item.category }} - R$ {{ item.price.toFixed(2) }}
        </li>
      </ul>
    </div>
    
    <!-- Botão para salvar -->
    <div class="save-section">
      <button @click="saveFilteredItemsToFile" :disabled="filteredItems.length === 0">
        Salvar itens filtrados em arquivo
      </button>
    </div>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'ExampleComponent',
  setup() {
    // Lista de exemplo
    const items = ref([
      { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
      { id: 2, name: 'Carro', category: 'veículo', price: 30000 },
      { id: 3, name: 'Banana', category: 'fruta', price: 1.80 },
      { id: 4, name: 'Casa', category: 'imóvel', price: 250000 },
      { id: 5, name: 'Laranja', category: 'fruta', price: 2.00 },
      { id: 6, name: 'Moto', category: 'veículo', price: 8000 },
      { id: 7, name: 'Pera', category: 'fruta', price: 3.00 },
      { id: 8, name: 'Apartamento', category: 'imóvel', price: 350000 }
    ])
    
    // Filtro atual
    const filter = ref('')
    
    // Propriedade computada para filtrar a lista
    const filteredItems = computed(() => {
      if (!filter.value) {
        return items.value
      }
      
      return items.value.filter(item => 
        item.name.toLowerCase().includes(filter.value.toLowerCase()) ||
        item.category.toLowerCase().includes(filter.value.toLowerCase())
      )
    })
    
    // Função para gerar nome de arquivo aleatório
    const generateRandomFileName = (extension = 'json') => {
      const timestamp = Date.now()
      const randomString = Math.random().toString(36).substring(2, 10)
      return `filtered-data-${timestamp}-${randomString}.${extension}`
    }
    
    // Função para salvar a lista filtrada em um arquivo
    const saveFilteredItemsToFile = async () => {
      try {
        // Converter a lista filtrada para JSON
        const jsonData = JSON.stringify(filteredItems.value, null, 2)
        
        // Gerar nome de arquivo aleatório
        const fileName = generateRandomFileName('json')
        
        // Criar blob com os dados
        const blob = new Blob([jsonData], { type: 'application/json' })
        
        // Criar URL para o blob
        const url = URL.createObjectURL(blob)
        
        // Criar link temporário para download
        const link = document.createElement('a')
        link.href = url
        link.download = fileName
        
        // Acionar o download
        document.body.appendChild(link)
        link.click()
        document.body.removeChild(link)
        
        // Limpar a URL do objeto
        URL.revokeObjectURL(url)
        
        alert(`Arquivo salvo como: ${fileName}`)
        return fileName
      } catch (error) {
        console.error('Erro ao salvar arquivo:', error)
        alert('Erro ao salvar arquivo. Verifique o console para mais detalhes.')
        throw error
      }
    }
    
    return {
      items,
      filter,
      filteredItems,
      saveFilteredItemsToFile
    }
  }
}
</script>

<style scoped>
.example-component {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.filter-section {
  margin-bottom: 20px;
}

.filter-section label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.filter-section input {
  width: 100%;
  padding: 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.items-section {
  margin-bottom: 20px;
}

.items-section ul {
  list-style-type: none;
  padding: 0;
}

.items-section li {
  padding: 8px;
  margin: 5px 0;
  background-color: #f5f5f5;
  border-radius: 4px;
}

.save-section button {
  background-color: #4CAF50;
  color: white;
  padding: 10px 15px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.save-section button:disabled {
  background-color: #cccccc;
  cursor: not-allowed;
}
</style>