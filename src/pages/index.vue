<script setup lang="ts">
import { ref, onMounted } from 'vue';

const message = ref('Carregando...');

onMounted(async () => {
  try {
    const res = await fetch('http://localhost:8000');
    const data = await res.json();
    message.value = data.message;
  } catch (e) {
    message.value = 'Erro ao conectar no backend 😭';
  }
});
</script>

<template>
  <main style="padding: 2rem; font-family: sans-serif;">
    <h1>Hello World – Vue + Python</h1>
    <p>{{ message }}</p>
  </main>
</template>
