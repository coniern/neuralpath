<template>
  <div class="h-full flex flex-col">
    <!-- Top toolbar -->
    <div class="p-4 md:p-6 flex flex-wrap items-center justify-between gap-3">
      <div>
        <div class="text-sm font-semibold gradient-text mb-1">VIBE CODING WORKBENCH</div>
        <h1 class="text-2xl md:text-3xl font-display font-bold">Vibe Coding 工作台</h1>
        <p class="text-xs mt-1" :style="{ color: 'var(--text-secondary)' }">
          用自然语言描述需求，AI 自动生成完整可运行项目
        </p>
      </div>
      <div class="flex gap-2">
        <el-button :icon="Document" class="!rounded-xl" :style="{ background: 'var(--bg-tertiary)', borderColor: 'var(--border-color)' }">新建项目</el-button>
        <el-button type="primary" :icon="Promotion" class="!rounded-xl">运行</el-button>
      </div>
    </div>

    <div class="flex-1 grid grid-cols-1 lg:grid-cols-12 gap-4 px-4 md:px-6 pb-4 md:pb-6 min-h-0">
      <!-- Left: prompt input + history -->
      <div class="lg:col-span-4 flex flex-col gap-4 min-h-0">
        <div class="glass rounded-2xl p-4 flex-shrink-0">
          <h3 class="font-semibold mb-3 flex items-center gap-2">
            <el-icon class="text-purple-500"><MagicStick /></el-icon>
            描述你的想法
          </h3>
          <el-input
            v-model="prompt"
            type="textarea"
            :rows="4"
            placeholder="例如：开发一个 Todo 应用，支持拖拽排序、本地存储、深色模式切换..."
          />
          <div class="mt-3 flex flex-wrap gap-1.5">
            <span
              v-for="t in templates"
              :key="t"
              class="tag cursor-pointer hover:opacity-80 text-[10px]"
              @click="prompt = t"
            >
              {{ t }}
            </span>
          </div>
          <el-button
            type="primary"
            :icon="MagicStick"
            :loading="generating"
            @click="generate"
            class="!w-full !mt-3 !rounded-xl"
          >
            {{ generating ? 'AI 生成中...' : 'AI 生成项目' }}
          </el-button>
        </div>

        <div class="glass rounded-2xl p-4 flex-1 overflow-y-auto scrollbar-hide min-h-0">
          <h3 class="font-semibold mb-3 flex items-center gap-2">
            <el-icon><Clock /></el-icon>
            历史项目
          </h3>
          <div class="space-y-2">
            <div
              v-for="(h, idx) in history"
              :key="idx"
              :class="['p-3 rounded-xl cursor-pointer transition-all', activeHistory === idx ? 'gradient-bg text-white' : 'hover:bg-[var(--bg-tertiary)]']"
              :style="activeHistory !== idx ? { color: 'var(--text-primary)' } : {}"
              @click="activeHistory = idx"
            >
              <div class="text-sm font-medium truncate">{{ h.title }}</div>
              <div class="text-xs opacity-70 mt-0.5">{{ h.time }} · {{ h.lang }}</div>
            </div>
          </div>
        </div>
      </div>

      <!-- Center: file tree + code editor -->
      <div class="lg:col-span-5 glass rounded-2xl flex flex-col overflow-hidden min-h-0">
        <div class="p-3 flex items-center gap-2 flex-shrink-0" :style="{ borderBottom: '1px solid var(--border-color)' }">
          <el-icon><Folder /></el-icon>
          <span class="text-sm font-semibold" :style="{ color: 'var(--text-primary)' }">项目文件</span>
          <span class="ml-auto text-xs" :style="{ color: 'var(--text-tertiary)' }">{{ currentFiles.length }} 个文件</span>
        </div>

        <div class="flex-1 grid grid-cols-12 min-h-0">
          <!-- File tree -->
          <div class="col-span-4 p-2 overflow-y-auto scrollbar-hide" :style="{ borderRight: '1px solid var(--border-color)', background: 'var(--bg-tertiary)' }">
            <div
              v-for="f in currentFiles"
              :key="f.path"
              :class="['flex items-center gap-2 px-2 py-1.5 rounded-md text-xs cursor-pointer transition-all', activeFile === f.path ? 'gradient-bg text-white' : '']"
              :style="activeFile !== f.path ? { color: 'var(--text-secondary)' } : {}"
              @click="activeFile = f.path"
            >
              <el-icon :size="14"><Document /></el-icon>
              <span class="truncate">{{ f.path }}</span>
            </div>
          </div>

          <!-- Code area -->
          <div class="col-span-8 flex flex-col min-h-0">
            <div class="px-3 py-2 text-xs flex items-center gap-2" :style="{ background: 'var(--bg-tertiary)', color: 'var(--text-tertiary)', borderBottom: '1px solid var(--border-color)' }">
              <span class="gradient-text font-mono">{{ activeFile }}</span>
              <span class="ml-auto">Vue3 + Vite</span>
            </div>
            <pre class="flex-1 overflow-auto p-4 text-xs font-mono leading-relaxed" :style="{ background: '#0a0b1e', color: '#f1f3ff' }"><code>{{ currentCode }}</code></pre>
            <div class="p-3 flex items-center gap-2 flex-shrink-0" :style="{ borderTop: '1px solid var(--border-color)', background: 'var(--bg-tertiary)' }">
              <el-button size="small" :icon="CopyDocument" class="!rounded-lg">复制</el-button>
              <el-button size="small" :icon="Download" class="!rounded-lg">下载</el-button>
              <el-button size="small" :icon="Refresh" class="!rounded-lg">重新生成</el-button>
            </div>
          </div>
        </div>
      </div>

      <!-- Right: preview + terminal -->
      <div class="lg:col-span-3 flex flex-col gap-4 min-h-0">
        <div class="glass rounded-2xl p-4 flex-1 flex flex-col min-h-0">
          <h3 class="font-semibold mb-3 flex items-center gap-2 flex-shrink-0">
            <el-icon class="text-green-500"><View /></el-icon>
            实时预览
          </h3>
          <div class="flex-1 rounded-xl overflow-hidden flex items-center justify-center" :style="{ background: 'linear-gradient(135deg, #6366f1, #8b5cf6, #ec4899)', minHeight: '200px' }">
            <div class="text-white text-center">
              <el-icon :size="48" class="mb-2"><Loading /></el-icon>
              <div class="text-sm">Vite Dev Server</div>
              <div class="text-xs opacity-80 mt-1">localhost:5173</div>
            </div>
          </div>
          <div class="mt-3 grid grid-cols-3 gap-2 text-center text-xs flex-shrink-0">
            <div class="p-2 rounded-lg" :style="{ background: 'var(--bg-tertiary)' }">
              <div class="font-bold text-green-500">0</div>
              <div :style="{ color: 'var(--text-tertiary)' }">错误</div>
            </div>
            <div class="p-2 rounded-lg" :style="{ background: 'var(--bg-tertiary)' }">
              <div class="font-bold text-yellow-500">2</div>
              <div :style="{ color: 'var(--text-tertiary)' }">警告</div>
            </div>
            <div class="p-2 rounded-lg" :style="{ background: 'var(--bg-tertiary)' }">
              <div class="font-bold gradient-text">98</div>
              <div :style="{ color: 'var(--text-tertiary)' }">评分</div>
            </div>
          </div>
        </div>

        <div class="glass rounded-2xl p-4 flex-shrink-0">
          <h3 class="font-semibold mb-3 flex items-center gap-2">
            <el-icon><Cpu /></el-icon>
            终端
          </h3>
          <div class="rounded-lg p-3 text-xs font-mono space-y-1 max-h-32 overflow-y-auto" :style="{ background: '#0a0b1e', color: '#22c55e' }">
            <div>$ npm run dev</div>
            <div class="text-purple-400">→ VITE v5.2.8 ready in 423 ms</div>
            <div class="text-blue-400">→ Local: http://localhost:5173/</div>
            <div class="text-gray-500">[build] 23 modules transformed</div>
            <div class="text-gray-500">[hmr] updated: src/App.vue</div>
            <div class="text-yellow-400">⚠ 1 warning: unused variable</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { Document, Promotion, MagicStick, Clock, Folder, CopyDocument, Download, Refresh, View, Loading, Cpu } from '@element-plus/icons-vue'

const prompt = ref('开发一个待办事项应用，支持添加、删除、勾选完成、拖拽排序，使用 Vue3 + Vite。')
const generating = ref(false)
const activeFile = ref('src/App.vue')
const activeHistory = ref(0)

const templates = ['Todo App', '博客系统', '数据看板', 'AI 聊天', '电商首页', '记账工具']

const history = [
  { title: 'Todo 应用 - 拖拽排序', time: '2 小时前', lang: 'Vue3 + Vite' },
  { title: 'AI 聊天界面', time: '昨天', lang: 'Vue3 + Pinia' },
  { title: '数据可视化看板', time: '3 天前', lang: 'Vue3 + ECharts' },
  { title: 'Markdown 笔记应用', time: '上周', lang: 'React + TS' }
]

const fileTree = {
  'Todo 应用 - 拖拽排序': [
    { path: 'index.html', lang: 'html' },
    { path: 'package.json', lang: 'json' },
    { path: 'vite.config.js', lang: 'js' },
    { path: 'src/App.vue', lang: 'vue' },
    { path: 'src/main.js', lang: 'js' },
    { path: 'src/components/TodoList.vue', lang: 'vue' },
    { path: 'src/components/TodoItem.vue', lang: 'vue' },
    { path: 'src/stores/todo.js', lang: 'js' },
    { path: 'src/styles/main.css', lang: 'css' }
  ]
}

const currentFiles = computed(() => fileTree['Todo 应用 - 拖拽排序'])

const codeSamples = {
  'src/App.vue': `<template>
  <div class="todo-app">
    <h1>📝 我的待办</h1>
    <TodoInput @add="addTodo" />
    <TodoList
      :todos="todos"
      @toggle="toggle"
      @remove="remove"
    />
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useTodoStore } from '@/stores/todo'
import TodoInput from '@/components/TodoInput.vue'
import TodoList from '@/components/TodoList.vue'

const store = useTodoStore()
const { todos, addTodo, toggle, remove } = store
<\/script>

<style scoped>
.todo-app {
  max-width: 600px;
  margin: 0 auto;
  padding: 2rem;
}
</style>`,
  'src/stores/todo.js': `import { defineStore } from 'pinia'
import { ref } from 'vue'

export const useTodoStore = defineStore('todo', () => {
  const todos = ref([
    { id: 1, text: '完成 Vibe Coding 教程', done: false },
    { id: 2, text: '学习 RAG 知识库', done: true }
  ])

  function addTodo(text) {
    todos.value.push({
      id: Date.now(),
      text,
      done: false
    })
  }

  function toggle(id) {
    const t = todos.value.find(x => x.id === id)
    if (t) t.done = !t.done
  }

  function remove(id) {
    todos.value = todos.value.filter(x => x.id !== id)
  }

  return { todos, addTodo, toggle, remove }
})`
}

const currentCode = computed(() => codeSamples[activeFile.value] || '// 文件内容')

async function generate() {
  if (!prompt.value.trim()) return
  generating.value = true
  setTimeout(() => {
    generating.value = false
  }, 2000)
}
</script>
