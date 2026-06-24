<template>
  <div class="min-h-screen relative">
    <!-- Background ambient orbs -->
    <div class="fixed inset-0 pointer-events-none overflow-hidden z-0">
      <div class="absolute -top-40 -left-40 w-96 h-96 rounded-full blur-3xl opacity-20 animate-float"
           style="background: radial-gradient(circle, #6366f1, transparent)"></div>
      <div class="absolute top-1/3 -right-40 w-96 h-96 rounded-full blur-3xl opacity-20 animate-float"
           style="background: radial-gradient(circle, #8b5cf6, transparent); animation-delay: -2s"></div>
      <div class="absolute bottom-0 left-1/3 w-96 h-96 rounded-full blur-3xl opacity-20 animate-float"
           style="background: radial-gradient(circle, #ec4899, transparent); animation-delay: -4s"></div>
    </div>

    <router-view v-slot="{ Component, route }">
      <transition name="fade" mode="out-in">
        <component :is="Component" :key="route.fullPath" />
      </transition>
    </router-view>
  </div>
</template>

<script setup>
import { onMounted } from 'vue'
import { useThemeStore } from '@/stores/theme'

const themeStore = useThemeStore()

onMounted(() => {
  themeStore.initTheme()
})
</script>
