<script setup lang="ts">
import { computed } from 'vue'

const props = defineProps<{
  msg: string
}>()

const defineMessage = computed(() => `${props.msg}, yeeeaahhh`)
</script>

<template>
  <div class="hello">
    <h1>{{ defineMessage }}</h1>
    <p>
      For a guide and recipes on how to configure / customize this project,<br />
      check out the
      <a href="https://vuejs.org/guide/introduction.html" target="_blank" rel="noopener">
        Vue 3 documentation </a
      >.
    </p>
    <h3>Essential Links</h3>
    <ul>
      <li><a href="https://vuejs.org" target="_blank" rel="noopener">Core Docs</a></li>
      <li><a href="https://forum.vuejs.org" target="_blank" rel="noopener">Forum</a></li>
      <li><a href="https://chat.vuejs.org" target="_blank" rel="noopener">Community Chat</a></li>
      <li><a href="https://vuejs.org/sponsor/" target="_blank" rel="noopener">Sponsor</a></li>
    </ul>
    <h3>Ecosystem</h3>
    <ul>
      <li><a href="https://router.vuejs.org" target="_blank" rel="noopener">vue-router</a></li>
      <li><a href="https://pinia.vuejs.org" target="_blank" rel="noopener">pinia</a></li>
      <li><a href="https://devtools.vuejs.org" target="_blank" rel="noopener">vue-devtools</a></li>
      <li><a href="https://vite.dev" target="_blank" rel="noopener">vite</a></li>
      <li>
        <a href="https://github.com/vuejs/awesome-vue" target="_blank" rel="noopener"
          >awesome-vue</a
        >
      </li>
    </ul>
  </div>
</template>

<style scoped>
h3 {
  margin: 40px 0 0;
}
ul {
  list-style-type: none;
  padding: 0;
}
li {
  display: inline-block;
  margin: 0 10px;
}
a {
  color: #42b983;
}
</style>
