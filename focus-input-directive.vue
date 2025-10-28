<template>
  <div>
    <h2>Vue自定义聚焦指令示例</h2>
    <input 
      type="text" 
      v-focus 
      placeholder="这个输入框会在挂载时自动聚焦"
    />
    <br><br>
    <input 
      type="text" 
      v-model="inputValue"
      placeholder="普通输入框"
    />
    <br><br>
    <p>当前输入框值: {{ inputValue }}</p>
  </div>
</template>

<script>
export default {
  name: 'FocusInputDemo',
  data() {
    return {
      inputValue: ''
    }
  },
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 在元素挂载到DOM后执行
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>