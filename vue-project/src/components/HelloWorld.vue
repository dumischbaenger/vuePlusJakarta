
<template>
  <div class="greetings">
    <h1 class="green">{{ myComputed }}</h1>
    <h3>
      super berny you did it again cc
      You’ve successfully created a project with
      <a href="https://vite.dev/" target="_blank" rel="noopener">Vite</a> +
      <a href="https://vuejs.org/" target="_blank" rel="noopener">Vue 3</a>. What's next?
    </h3>
  </div>
</template>

<script lang="ts">
import { defineComponent } from 'vue'
export default defineComponent({
  props: {
    number: {type: Number, default:1},
    greeting: {type: String, default:"uiui"},
    msg: {type: String, default:"mymsg"}
  },
  computed: {
    myComputed(): string {
      return this.greeting+this.number;
    }
  }

})
</script>

<style scoped>
h1 {
  font-weight: 500;
  font-size: 2.6rem;
  position: relative;
  top: -10px;
}

h3 {
  font-size: 1.2rem;
}

.greetings h1,
.greetings h3 {
  text-align: center;
}

@media (min-width: 1024px) {
  .greetings h1,
  .greetings h3 {
    text-align: left;
  }
}
</style>
