// Exemplo de componente Vue com propriedade computada para filtrar uma lista
// e função para salvar em arquivo com nome aleatório

import { ref, computed } from 'vue'

export default {
  setup() {
    // Lista de exemplo
    const items = ref([
      { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
      { id: 2, name: 'Carro', category: 'veículo', price: 30000 },
      { id: 3, name: 'Banana', category: 'fruta', price: 1.80 },
      { id: 4, name: 'Casa', category: 'imóvel', price: 250000 },
      { id: 5, name: 'Laranja', category: 'fruta', price: 2.00 },
      { id: 6, name: 'Moto', category: 'veículo', price: 8000 }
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
        
        console.log(`Arquivo salvo como: ${fileName}`)
        return fileName
      } catch (error) {
        console.error('Erro ao salvar arquivo:', error)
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