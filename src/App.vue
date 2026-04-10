<script setup>
import { RouterView } from 'vue-router'
</script>

<template>
  <div class="flex justify-center min-w-screen min-h-screen">
    <div class="w-full max-w-full">
      <RouterView v-slot="{ Component }">
        <Transition
          enter-active-class="transition-opacity duration-300 ease-in-out"
          leave-active-class="transition-opacity duration-300 ease-in-out"
          enter-from-class="opacity-0"
          leave-to-class="opacity-0"
          mode="out-in"
        >
          <component :is="Component" />
        </Transition>
      </RouterView>
    </div>
  </div>
</template>
