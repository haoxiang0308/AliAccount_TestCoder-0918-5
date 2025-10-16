<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框应该自动聚焦" />
    <br><br>
    <input type="text" placeholder="这个输入框没有聚焦指令" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    focus: {
      // 当绑定元素插入到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>