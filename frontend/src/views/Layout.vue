<template>
  <div class="flex h-screen relative z-10">
    <!-- Sidebar -->
    <aside
      :class="[
        'glass-strong flex flex-col transition-all duration-500 ease-out relative z-20',
        isCollapsed ? 'w-20' : 'w-64'
      ]"
      :style="{ borderRight: '1px solid var(--border-color)' }"
    >
      <!-- Logo -->
      <div class="h-16 flex items-center px-5" :style="{ borderBottom: '1px solid var(--border-color)' }">
        <div class="flex items-center gap-3">
          <div class="w-9 h-9 rounded-xl gradient-bg flex items-center justify-center text-white font-bold text-lg shadow-md flex-shrink-0">
            N
          </div>
          <transition name="fade">
            <div v-show="!isCollapsed" class="overflow-hidden">
              <div class="font-display font-bold text-lg gradient-text leading-none">NeuralPath</div>
              <div class="text-xs mt-1" :style="{ color: 'var(--text-tertiary)' }">AI 全栈学习路线</div>
            </div>
          </transition>
        </div>
      </div>

      <!-- Nav -->
      <nav class="flex-1 overflow-y-auto py-4 px-3 scrollbar-hide">
        <div v-for="(section, idx) in navSections" :key="idx" class="mb-6">
          <div
            v-show="!isCollapsed"
            class="px-3 mb-2 text-xs font-semibold uppercase tracking-wider"
            :style="{ color: 'var(--text-tertiary)' }"
          >
            {{ section.title }}
          </div>
          <router-link
            v-for="item in section.items"
            :key="item.path"
            :to="item.path"
            custom
            v-slot="{ href, navigate, isActive }"
          >
            <a
              :href="href"
              @click="navigate"
              :class="[
                'flex items-center gap-3 px-3 py-2.5 rounded-xl mb-1 transition-all duration-300 relative group cursor-pointer',
                isActive ? 'gradient-bg text-white shadow-md' : 'hover:bg-[var(--bg-tertiary)]'
              ]"
              :style="!isActive ? { color: 'var(--text-secondary)' } : {}"
            >
              <el-icon :size="20" class="flex-shrink-0">
                <component :is="item.icon" />
              </el-icon>
              <transition name="fade">
                <span v-show="!isCollapsed" class="font-medium text-sm">{{ item.name }}</span>
              </transition>
              <div
                v-if="isActive && isCollapsed"
                class="absolute left-full ml-2 px-2 py-1 rounded-md text-xs whitespace-nowrap opacity-0 group-hover:opacity-100 pointer-events-none z-50"
                :style="{ background: 'var(--bg-tertiary)', color: 'var(--text-primary)', border: '1px solid var(--border-color)' }"
              >
                {{ item.name }}
              </div>
            </a>
          </router-link>
        </div>
      </nav>

      <!-- Collapse button -->
      <div class="p-3" :style="{ borderTop: '1px solid var(--border-color)' }">
        <button
          @click="isCollapsed = !isCollapsed"
          class="w-full flex items-center justify-center py-2.5 rounded-xl transition-all hover:scale-105"
          :style="{ background: 'var(--bg-tertiary)', color: 'var(--text-secondary)' }"
        >
          <el-icon :size="18">
            <component :is="isCollapsed ? 'Expand' : 'Fold'" />
          </el-icon>
        </button>
      </div>
    </aside>

    <!-- Main content area -->
    <div class="flex-1 flex flex-col overflow-hidden">
      <!-- Top bar -->
      <header
        class="glass-strong h-16 flex items-center justify-between px-6 flex-shrink-0 relative z-10"
        :style="{ borderBottom: '1px solid var(--border-color)' }"
      >
        <div class="flex items-center gap-3">
          <div class="glow-dot animate-pulse"></div>
          <span class="text-sm font-medium" :style="{ color: 'var(--text-secondary)' }">
            当前模块：<span class="gradient-text font-semibold">{{ currentTitle }}</span>
          </span>
        </div>

        <div class="flex items-center gap-2">
          <!-- Search -->
          <div class="hidden md:flex items-center relative">
            <el-input
              v-model="searchKeyword"
              placeholder="搜索知识、路径、Agent..."
              class="!w-72"
              clearable
            >
              <template #prefix>
                <el-icon><Search /></el-icon>
              </template>
            </el-input>
          </div>

          <!-- Theme toggle -->
          <el-tooltip :content="themeStore.isDark ? '切换浅色' : '切换深色'" placement="bottom">
            <button
              @click="themeStore.toggle()"
              class="w-10 h-10 rounded-xl flex items-center justify-center transition-all hover:scale-110"
              :style="{ background: 'var(--bg-tertiary)', color: 'var(--text-primary)' }"
            >
              <el-icon :size="18">
                <component :is="themeStore.isDark ? 'Sunny' : 'Moon'" />
              </el-icon>
            </button>
          </el-tooltip>

          <!-- Notification -->
          <el-tooltip content="通知" placement="bottom">
            <button
              class="w-10 h-10 rounded-xl flex items-center justify-center transition-all hover:scale-110 relative"
              :style="{ background: 'var(--bg-tertiary)', color: 'var(--text-primary)' }"
            >
              <el-icon :size="18"><Bell /></el-icon>
              <span class="absolute top-2 right-2 w-2 h-2 rounded-full bg-red-500"></span>
            </button>
          </el-tooltip>

          <!-- User -->
          <router-link to="/profile" custom v-slot="{ navigate }">
            <div
              @click="navigate"
              class="flex items-center gap-2 pl-2 pr-3 py-1.5 rounded-xl cursor-pointer transition-all hover:scale-105"
              :style="{ background: 'var(--bg-tertiary)' }"
            >
              <el-avatar :size="28" class="gradient-bg text-white font-semibold">XY</el-avatar>
              <span class="text-sm font-medium hidden md:inline" :style="{ color: 'var(--text-primary)' }">肖杨</span>
            </div>
          </router-link>
        </div>
      </header>

      <!-- Page content -->
      <main class="flex-1 overflow-y-auto">
        <router-view v-slot="{ Component, route }">
          <transition name="slide-up" mode="out-in">
            <component :is="Component" :key="route.fullPath" />
          </transition>
        </router-view>
      </main>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useRoute } from 'vue-router'
import { useThemeStore } from '@/stores/theme'

const route = useRoute()
const themeStore = useThemeStore()
const isCollapsed = ref(false)
const searchKeyword = ref('')

const currentTitle = computed(() => route.meta.title || '首页')

const navSections = [
  {
    title: '学习',
    items: [
      { path: '/', name: '首页', icon: 'HomeFilled' },
      { path: '/learning-path', name: '学习路线', icon: 'Connection' },
      { path: '/knowledge', name: 'RAG 知识库', icon: 'Files' }
    ]
  },
  {
    title: 'AI 能力',
    items: [
      { path: '/agent', name: 'Agent 陪练', icon: 'Avatar' },
      { path: '/vibe', name: 'Vibe Coding', icon: 'MagicStick' }
    ]
  },
  {
    title: '社区',
    items: [
      { path: '/community', name: '学习社区', icon: 'ChatDotRound' },
      { path: '/freelance', name: '接单广场', icon: 'Briefcase' },
      { path: '/profile', name: '个人中心', icon: 'User' }
    ]
  }
]
</script>
