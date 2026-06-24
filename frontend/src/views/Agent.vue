<template>
  <div class="p-6 md:p-10 max-w-7xl mx-auto">
    <div class="mb-8">
      <div class="text-sm font-semibold gradient-text mb-2">AI AGENT TUTOR</div>
      <h1 class="text-4xl font-display font-bold">你的专属 AI 陪练</h1>
      <p class="text-sm mt-2" :style="{ color: 'var(--text-secondary)' }">
        7×24 在线答疑，自动生成针对性练习，1v1 模拟真实面试
      </p>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-5">
      <!-- Agent selection -->
      <div class="lg:col-span-1 space-y-4">
        <div class="glass rounded-2xl p-5">
          <h3 class="font-semibold mb-4">选择 Agent 导师</h3>
          <div class="space-y-2">
            <div
              v-for="a in agents"
              :key="a.name"
              :class="['p-3 rounded-xl cursor-pointer transition-all border', activeAgent.name === a.name ? 'gradient-border' : '']"
              :style="activeAgent.name !== a.name ? { borderColor: 'var(--border-color)' } : {}"
              @click="activeAgent = a"
            >
              <div class="flex items-center gap-3">
                <div
                  class="w-11 h-11 rounded-xl flex items-center justify-center text-white font-bold text-lg flex-shrink-0"
                  :style="{ background: a.avatar }"
                >
                  {{ a.name[0] }}
                </div>
                <div class="flex-1 min-w-0">
                  <div class="flex items-center gap-2">
                    <div class="font-semibold text-sm" :style="{ color: 'var(--text-primary)' }">{{ a.name }}</div>
                    <span class="w-1.5 h-1.5 rounded-full bg-green-500" style="box-shadow: 0 0 6px #22c55e"></span>
                  </div>
                  <div class="text-xs mt-0.5" :style="{ color: 'var(--text-tertiary)' }">{{ a.role }}</div>
                </div>
              </div>
              <div class="mt-2 flex flex-wrap gap-1">
                <span v-for="tag in a.tags" :key="tag" class="tag text-[10px] py-0.5 px-2">{{ tag }}</span>
              </div>
            </div>
          </div>
        </div>

        <!-- Skills radar -->
        <div class="glass rounded-2xl p-5">
          <h3 class="font-semibold mb-3">能力雷达</h3>
          <v-chart class="h-56" :option="radarOption" autoresize />
        </div>
      </div>

      <!-- Chat area -->
      <div class="lg:col-span-2 glass rounded-2xl flex flex-col overflow-hidden" style="min-height: 600px">
        <!-- Agent header -->
        <div class="p-4 flex items-center gap-3" :style="{ borderBottom: '1px solid var(--border-color)' }">
          <div
            class="w-12 h-12 rounded-xl flex items-center justify-center text-white font-bold text-xl"
            :style="{ background: activeAgent.avatar }"
          >
            {{ activeAgent.name[0] }}
          </div>
          <div class="flex-1">
            <div class="flex items-center gap-2">
              <h3 class="font-bold" :style="{ color: 'var(--text-primary)' }">{{ activeAgent.name }}</h3>
              <span class="w-1.5 h-1.5 rounded-full bg-green-500 animate-pulse"></span>
              <span class="text-xs" :style="{ color: 'var(--text-tertiary)' }">在线</span>
            </div>
            <p class="text-xs" :style="{ color: 'var(--text-secondary)' }">{{ activeAgent.desc }}</p>
          </div>
          <el-button-group>
            <el-button :icon="Refresh" circle />
            <el-button :icon="Setting" circle />
          </el-button-group>
        </div>

        <!-- Mode tabs -->
        <div class="flex gap-1 p-2" :style="{ background: 'var(--bg-tertiary)' }">
          <button
            v-for="m in modes"
            :key="m.value"
            :class="['flex-1 py-2 px-3 rounded-lg text-sm font-medium transition-all', mode === m.value ? 'gradient-bg text-white' : '']"
            :style="mode !== m.value ? { color: 'var(--text-secondary)' } : {}"
            @click="mode = m.value"
          >
            <el-icon class="mr-1"><component :is="m.icon" /></el-icon>
            {{ m.label }}
          </button>
        </div>

        <!-- Messages -->
        <div ref="msgRef" class="flex-1 overflow-y-auto p-6 space-y-4">
          <div
            v-for="msg in chatMessages"
            :key="msg.id"
            :class="['flex gap-3', msg.role === 'user' ? 'justify-end' : '']"
          >
            <div
              v-if="msg.role === 'assistant'"
              class="w-9 h-9 rounded-xl flex items-center justify-center text-white flex-shrink-0 font-bold"
              :style="{ background: activeAgent.avatar }"
            >
              {{ activeAgent.name[0] }}
            </div>
            <div
              :class="['max-w-[80%] rounded-2xl p-4', msg.role === 'user' ? 'gradient-bg text-white' : '']"
              :style="msg.role === 'assistant' ? { background: 'var(--bg-tertiary)', color: 'var(--text-primary)' } : {}"
            >
              <div v-if="msg.code" class="mb-2">
                <div class="flex items-center justify-between mb-1.5 text-xs" :style="{ color: 'var(--text-tertiary)' }">
                  <span>{{ msg.codeLang || 'python' }}</span>
                  <el-button text size="small" :icon="CopyDocument">复制</el-button>
                </div>
                <pre class="rounded-lg p-3 text-xs overflow-x-auto" :style="{ background: '#0a0b1e', color: '#f1f3ff' }"><code>{{ msg.code }}</code></pre>
              </div>
              <div v-if="msg.content" class="text-sm leading-relaxed whitespace-pre-wrap">{{ msg.content }}</div>
            </div>
            <div
              v-if="msg.role === 'user'"
              class="w-9 h-9 rounded-xl flex items-center justify-center flex-shrink-0"
              :style="{ background: 'var(--bg-tertiary)', color: 'var(--text-primary)' }"
            >
              <el-icon><User /></el-icon>
            </div>
          </div>
        </div>

        <!-- Quick actions -->
        <div class="px-4 pb-2 flex gap-2 overflow-x-auto scrollbar-hide">
          <button
            v-for="qa in quickActions"
            :key="qa"
            class="flex-shrink-0 px-3 py-1.5 rounded-lg text-xs font-medium"
            :style="{ background: 'var(--bg-tertiary)', color: 'var(--text-secondary)', border: '1px solid var(--border-color)' }"
            @click="inputText = qa"
          >
            {{ qa }}
          </button>
        </div>

        <!-- Input -->
        <div class="p-4" :style="{ borderTop: '1px solid var(--border-color)' }">
          <div class="flex gap-2">
            <el-input
              v-model="inputText"
              placeholder="向 Agent 提问 / 描述你的需求..."
              @keydown.enter.exact.prevent="sendMsg"
            />
            <el-button type="primary" :icon="Promotion" @click="sendMsg" class="!rounded-xl !px-6" />
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, nextTick, computed } from 'vue'
import { Refresh, Setting, Promotion, User, CopyDocument } from '@element-plus/icons-vue'
import { use } from 'echarts/core'
import { CanvasRenderer } from 'echarts/renderers'
import { RadarChart } from 'echarts/charts'
import { TitleComponent, TooltipComponent } from 'echarts/components'
import VChart from 'vue-echarts'

use([CanvasRenderer, RadarChart, TitleComponent, TooltipComponent])

const inputText = ref('')
const msgRef = ref(null)
const mode = ref('chat')

const agents = [
  {
    name: 'Aria',
    role: 'AI 架构导师 · 资深',
    desc: '前 OpenAI 工程师 · 8 年 AI 经验',
    avatar: 'linear-gradient(135deg, #6366f1, #8b5cf6)',
    tags: ['架构设计', 'RAG', 'Agent', '系统设计']
  },
  {
    name: 'Max',
    role: 'Python 导师 · 高级',
    desc: 'MIT 计算机博士 · 算法专家',
    avatar: 'linear-gradient(135deg, #10b981, #06b6d4)',
    tags: ['Python', '算法', '数据结构']
  },
  {
    name: 'Luna',
    role: '前端导师 · 资深',
    desc: 'Google 前端架构师 · Vue/React 双栈',
    avatar: 'linear-gradient(135deg, #ec4899, #f59e0b)',
    tags: ['Vue3', 'React', 'TypeScript']
  },
  {
    name: 'Echo',
    role: '面试官 · 专业',
    desc: '模拟 FAANG 真实面试场景',
    avatar: 'linear-gradient(135deg, #8b5cf6, #ec4899)',
    tags: ['模拟面试', '算法题', '系统设计']
  }
]

const activeAgent = ref(agents[0])

const modes = [
  { value: 'chat', label: '自由提问', icon: 'ChatDotRound' },
  { value: 'quiz', label: '出题练习', icon: 'EditPen' },
  { value: 'review', label: '代码审查', icon: 'View' },
  { value: 'interview', label: '模拟面试', icon: 'Microphone' }
]

const quickActions = [
  '讲讲 ReAct 原理',
  '出一道 Transformer 题',
  '审查我的代码',
  '模拟一轮系统设计面试',
  '推荐 RAG 学习路径'
]

const chatMessages = ref([
  {
    id: 1,
    role: 'assistant',
    content: `你好！我是 ${activeAgent.value.name}，${activeAgent.value.role}。

我可以帮你：
• 解答技术问题（图文 + 代码示例）
• 出练习题并批改
• 审查你的代码
• 模拟真实面试

想从哪里开始？`
  }
])

const radarOption = computed(() => {
  const isDark = document.documentElement.classList.contains('dark')
  return {
    tooltip: {},
    radar: {
      indicator: [
        { name: '理解力', max: 100 },
        { name: '代码力', max: 100 },
        { name: '架构力', max: 100 },
        { name: '调试力', max: 100 },
        { name: '工程化', max: 100 }
      ],
      shape: 'polygon',
      splitNumber: 4,
      axisName: { color: isDark ? '#b4b6d4' : '#4a4a68', fontSize: 11 },
      splitLine: { lineStyle: { color: isDark ? 'rgba(167,139,250,0.2)' : 'rgba(99,102,241,0.15)' } },
      splitArea: { areaStyle: { color: isDark ? ['rgba(167,139,250,0.02)'] : ['rgba(99,102,241,0.02)'] } }
    },
    series: [
      {
        type: 'radar',
        data: [
          {
            value: [82, 75, 68, 70, 78],
            name: '当前能力',
            areaStyle: { color: 'rgba(139,92,246,0.3)' },
            lineStyle: { color: '#8b5cf6', width: 2 },
            itemStyle: { color: '#8b5cf6' }
          }
        ]
      }
    ]
  }
})

async function sendMsg() {
  if (!inputText.value.trim()) return
  const userMsg = { id: Date.now(), role: 'user', content: inputText.value }
  chatMessages.value.push(userMsg)
  const question = inputText.value
  inputText.value = ''

  await nextTick()
  scrollBottom()

  // Simulate assistant response
  setTimeout(() => {
    chatMessages.value.push({
      id: Date.now() + 1,
      role: 'assistant',
      content: `关于「${question}」，我帮你梳理一下：\n\n这是一个很好的问题。让我从原理、实现和最佳实践三个角度来回答。`,
      code: `# 示例代码
from langchain.agents import AgentExecutor
from langchain.tools import tool

@tool
def search_knowledge_base(query: str) -> str:
    """在知识库中检索相关文档"""
    return rag_chain.run(query)

agent = AgentExecutor.from_agent_and_tools(
    agent=react_agent,
    tools=[search_knowledge_base],
    verbose=True
)

result = agent.run("解释 RAG 的核心思想")`,
      codeLang: 'python'
    })
    scrollBottom()
  }, 800)
}

function scrollBottom() {
  nextTick(() => {
    if (msgRef.value) msgRef.value.scrollTop = msgRef.value.scrollHeight
  })
}
</script>
