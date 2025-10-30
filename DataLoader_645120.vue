<template>
  <div>
    <h2>Datos Cargados:</h2>
    <div v-if="loading">Cargando...</div>
    <div v-else-if="error">Error: {{ error }}</div>
    <div v-else>
      <pre>{{ data }}</pre>
    </div>
  </div>
</template>

<script>
export default {
  name: 'RandomComponent',
  data() {
    return {
      data: null,
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulating an API call to load data
      const response = await fetch('https://jsonplaceholder.typicode.com/posts/1');
      this.data = await response.json();
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
</style>