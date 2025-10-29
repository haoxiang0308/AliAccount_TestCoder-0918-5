<template>
  <div>
    <h2>Vue Focus Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input won't be focused" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="Click button to focus this input" ref="focusInput" />
    <br><br>
    <button @click="triggerFocus">Focus Input</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 条件聚焦指令
    focusOnDemand: {
      mounted(el, binding) {
        // 指令被绑定时立即执行
        // 可以在这里做些初始化操作
      },
      updated(el, binding) {
        // 每次更新时执行
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  methods: {
    triggerFocus() {
      // 触发聚焦
      this.$refs.focusInput.focus();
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
button {
  padding: 8px 15px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:hover {
  background-color: #0056b3;
}
</style>