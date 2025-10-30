// Exemplo de propriedade computada em Vue para filtrar uma lista
// e salvar em um arquivo com nome aleatório

export default {
  data() {
    return {
      items: [
        { id: 1, name: 'Produto A', category: 'Eletrônicos', price: 299.99 },
        { id: 2, name: 'Produto B', category: 'Roupas', price: 49.99 },
        { id: 3, name: 'Produto C', category: 'Eletrônicos', price: 199.99 },
        { id: 4, name: 'Produto D', category: 'Livros', price: 19.99 },
        { id: 5, name: 'Produto E', category: 'Roupas', price: 39.99 },
        { id: 6, name: 'Produto F', category: 'Eletrônicos', price: 899.99 },
        { id: 7, name: 'Produto G', category: 'Casa', price: 149.99 },
        { id: 8, name: 'Produto H', category: 'Livros', price: 29.99 }
      ],
      searchTerm: ''
    }
  },
  computed: {
    // Propriedade computada para filtrar a lista com base no termo de busca
    filteredList() {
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