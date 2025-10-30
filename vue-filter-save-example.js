// Exemplo adicional de componente Vue com propriedade computada para filtrar uma lista
// e funções alternativas para salvar em arquivo com nome aleatório

import { ref, computed } from 'vue'

// Função para gerar nome de arquivo aleatório com diferentes formatos
const generateRandomFileName = (extension = 'json', format = 'timestamp') => {
  let fileName = ''
  
  switch(format) {
    case 'timestamp':
      // Nome baseado em timestamp e string aleatória
      const timestamp = Date.now()
      const randomString = Math.random().toString(36).substring(2, 10)
      fileName = `filtered-items-${timestamp}-${randomString}.${extension}`
      break
    case 'uuid-like':
      // Nome simulando UUID
      const randomPart1 = Math.random().toString(36).substring(2, 10)
      const randomPart2 = Math.random().toString(36).substring(2, 10)
      const randomPart3 = Math.random().toString(36).substring(2, 10)
      fileName = `data-${randomPart1}-${randomPart2}-${randomPart3}.${extension}`
      break
    case 'readable':
      // Nome mais legível com data e hora
      const now = new Date()
      const dateStr = now.toISOString().split('T')[0]
      const timeStr = now.toTimeString().split(' ')[0].replace(/:/g, '-')
      const randomSuffix = Math.random().toString(36).substring(2, 6)
      fileName = `filtered-items-${dateStr}_${timeStr}_${randomSuffix}.${extension}`
      break
    default:
      fileName = `filtered-items-${Date.now()}-${Math.random().toString(36).substr(2, 9)}.${extension}`
  }
  
  return fileName
}

export default {
  setup() {
    // Lista de exemplo
    const items = ref([
      { id: 1, name: 'Notebook', category: 'eletrônico', price: 3500.00 },
      { id: 2, name: 'Teclado', category: 'eletrônico', price: 200.00 },
      { id: 3, name: 'Mouse', category: 'eletrônico', price: 150.00 },
      { id: 4, name: 'Mesa', category: 'móvel', price: 800.00 },
      { id: 5, name: 'Cadeira', category: 'móvel', price: 450.00 },
      { id: 6, name: 'Monitor', category: 'eletrônico', price: 1200.00 }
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
        item.category.toLowerCase().includes(filter.value.toLowerCase()) ||
        item.price.toString().includes(filter.value)
      )
    })
    
    // Função para salvar a lista filtrada em um arquivo com nome aleatório
    const saveFilteredItemsToFile = (format = 'timestamp') => {
      try {
        // Converter a lista filtrada para JSON
        const jsonData = JSON.stringify(filteredItems.value, null, 2)
        
        // Gerar nome de arquivo aleatório
        const fileName = generateRandomFileName('json', format)
        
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
    
    // Função para salvar em diferentes formatos
    const saveFilteredItemsInFormat = (format = 'json') => {
      let dataToSave = filteredItems.value
      let mimeType = 'application/json'
      let extension = 'json'
      
      switch(format) {
        case 'json':
          dataToSave = JSON.stringify(filteredItems.value, null, 2)
          mimeType = 'application/json'
          extension = 'json'
          break
        case 'csv':
          // Converter para formato CSV
          if (filteredItems.value.length === 0) {
            dataToSave = 'Nenhum dado para exportar'
            break
          }
          
          const headers = Object.keys(filteredItems.value[0])
          const csvContent = [
            headers.join(','),
            ...filteredItems.value.map(item => 
              headers.map(header => 
                typeof item[header] === 'string' 
                  ? `"${item[header]}"` 
                  : item[header]
              ).join(',')
            )
          ].join('\n')
          
          dataToSave = csvContent
          mimeType = 'text/csv'
          extension = 'csv'
          break
        case 'txt':
          // Converter para formato texto simples
          dataToSave = filteredItems.value
            .map(item => 
              Object.entries(item)
                .map(([key, value]) => `${key}: ${value}`)
                .join(' | ')
            )
            .join('\n')
          mimeType = 'text/plain'
          extension = 'txt'
          break
        default:
          dataToSave = JSON.stringify(filteredItems.value, null, 2)
      }
      
      // Gerar nome de arquivo aleatório
      const fileName = generateRandomFileName(extension)
      
      // Criar blob com os dados
      const blob = new Blob([dataToSave], { type: mimeType })
      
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
      
      console.log(`Arquivo ${format} salvo como: ${fileName}`)
      return fileName
    }
    
    return {
      items,
      filter,
      filteredItems,
      saveFilteredItemsToFile,
      saveFilteredItemsInFormat,
      generateRandomFileName
    }
  }
}