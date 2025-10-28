<template>
  <div class="container">
    <h2>Vue Custom Focus Directive Example</h2>
    <p>Below is an input that will automatically receive focus when the component mounts:</p>
    
    <div class="form-group">
      <label for="auto-focus-input">Auto-focused input:</label>
      <input 
        id="auto-focus-input"
        v-focus 
        type="text" 
        placeholder="This input is automatically focused" 
      />
    </div>
    
    <div class="form-group">
      <label for="normal-input">Normal input:</label>
      <input 
        id="normal-input"
        type="text" 
        placeholder="This input is not focused automatically" 
      />
    </div>
    
    <div class="form-group">
      <label for="delayed-focus">Delayed focus input:</label>
      <input 
        id="delayed-focus"
        v-focus.delay="delayedFocus"
        type="text" 
        placeholder="This input will be focused after a delay" 
      />
    </div>
  </div>
</template>

<script>
export default {
  name: 'VFocusDirective',
  data() {
    return {
      delayedFocus: false
    }
  },
  directives: {
    focus: {
      mounted: function (el, binding) {
        // Check if delay modifier is present
        if (binding.modifiers.delay) {
          // Focus after a delay if the directive value is true
          if (binding.value) {
            setTimeout(() => {
              el.focus()
            }, 1000)
          }
        } else {
          // Focus immediately
          el.focus()
        }
      },
      updated: function (el, binding) {
        // Also handle updates if needed
        if (binding.modifiers.delay && binding.value) {
          setTimeout(() => {
            el.focus()
          }, 1000)
        }
      }
    }
  },
  mounted() {
    // Trigger delayed focus after component mounts
    setTimeout(() => {
      this.delayedFocus = true
    }, 2000)
  }
}
</script>

<style scoped>
.container {
  max-width: 600px;
  margin: 20px auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.form-group {
  margin-bottom: 20px;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  outline: 2px solid #409eff;
  border-color: #409eff;
}
</style>