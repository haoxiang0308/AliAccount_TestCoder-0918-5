<template>
  <div>
    <h1>Datos Cargados</h1>
    <ul>
      <li v-for="item in items" :key="item.id">
        {{ item.name }}
      </li>
    </ul>
    <p v-if="loading">Cargando...</p>
    <p v-if="error">Error: {{ error }}</p>
  </div>
</template>

<script>
export default {
  name: 'MyDataComponent',
  data() {
    return {
      items: [],
      loading: false,
      error: null
    }
  },
  created() {
    // Simulamos la carga de datos cuando se crea el componente
    this.loadData()
  },
  methods: {
    async loadData() {
      this.loading = true
      this.error = null
      
      try {
        // Simulamos una llamada a una API
        await new Promise(resolve => setTimeout(resolve, 1000))
        
        // Datos simulados
        this.items = [
          { id: 1, name: 'Elemento 1' },
          { id: 2, name: 'Elemento 2' },
          { id: 3, name: 'Elemento 3' },
          { id: 4, name: 'Elemento 4' }
        ]
      } catch (err) {
        this.error = 'Error al cargar los datos'
        console.error(err)
      } finally {
        this.loading = false
      }
    }
  }
}
</script>

<style scoped>
h1 {
  color: #42b983;
}
ul {
  list-style-type: none;
  padding: 0;
}
li {
  background: #f9f9f9;
  margin: 5px 0;
  padding: 10px;
  border-radius: 4px;
}
</style>