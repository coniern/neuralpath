<template>
  <div class="p-6 md:p-10 max-w-7xl mx-auto">
    <!-- Hero -->
    <div class="mb-10">
      <div class="text-sm font-semibold gradient-text mb-2">LEARNING ROADMAP</div>
      <h1 class="text-4xl md:text-5xl font-display font-bold mb-3">从 0 到 AI 全栈工程师</h1>
      <p class="text-lg" :style="{ color: 'var(--text-secondary)' }">
        5 个阶段 · 23 个里程碑 · 180 天系统化成长路径
      </p>
    </div>

    <!-- Progress overview -->
    <div class="glass rounded-2xl p-6 mb-8 flex flex-wrap items-center gap-6">
      <div class="flex-1 min-w-[200px]">
        <div class="text-sm mb-2" :style="{ color: 'var(--text-tertiary)' }">总体进度</div>
        <div class="flex items-center gap-3">
          <div class="text-3xl font-display font-bold gradient-text">28%</div>
          <div class="flex-1 h-2 rounded-full overflow-hidden" :style="{ background: 'var(--bg-tertiary)' }">
            <div class="h-full gradient-bg" style="width: 28%"></div>
          </div>
        </div>
      </div>
      <div class="grid grid-cols-3 gap-6 text-center">
        <div>
          <div class="text-2xl font-bold" :style="{ color: 'var(--text-primary)' }">6</div>
          <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">已完成</div>
        </div>
        <div>
          <div class="text-2xl font-bold" :style="{ color: 'var(--text-primary)' }">3</div>
          <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">进行中</div>
        </div>
        <div>
          <div class="text-2xl font-bold" :style="{ color: 'var(--text-primary)' }">14</div>
          <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">待开始</div>
        </div>
      </div>
    </div>

    <!-- Timeline -->
    <div class="relative">
      <!-- Vertical line -->
      <div
        class="absolute left-6 md:left-1/2 top-0 bottom-0 w-0.5 -translate-x-1/2"
        :style="{ background: 'linear-gradient(180deg, #6366f1, #8b5cf6, #ec4899, transparent)' }"
      ></div>

      <div class="space-y-10">
        <div
          v-for="(stage, idx) in stages"
          :key="stage.title"
          :class="['relative flex items-start gap-6', idx % 2 === 0 ? 'md:flex-row' : 'md:flex-row-reverse']"
        >
          <!-- Dot -->
          <div
            class="absolute left-6 md:left-1/2 -translate-x-1/2 w-4 h-4 rounded-full ring-4 z-10"
            :class="stage.completed ? 'gradient-bg ring-purple-500/30' : ''"
            :style="!stage.completed ? { background: 'var(--bg-tertiary)', borderColor: 'var(--border-color)' } : {}"
          ></div>

          <!-- Card -->
          <div :class="['w-full md:w-5/12 ml-14 md:ml-0']">
            <div
              :class="['glass rounded-2xl p-6 card-hover', stage.current ? 'gradient-border' : '']"
            >
              <div class="flex items-center justify-between mb-3">
                <span
                  class="tag-primary"
                  :style="!stage.current ? { background: 'var(--bg-tertiary)', color: 'var(--text-secondary)' } : {}"
                >
                  {{ stage.phase }}
                </span>
                <span v-if="stage.current" class="tag" style="background: rgba(34, 197, 94, 0.15); color: #22c55e; border-color: rgba(34, 197, 94, 0.3)">
                  <span class="glow-dot mr-1"></span> 进行中
                </span>
                <span v-else-if="stage.completed" class="tag" style="background: rgba(99, 102, 241, 0.15); color: #818cf8; border-color: rgba(99, 102, 241, 0.3)">
                  <el-icon class="mr-1"><Check /></el-icon> 已完成
                </span>
              </div>
              <h3 class="text-xl font-bold mb-2" :style="{ color: 'var(--text-primary)' }">{{ stage.title }}</h3>
              <p class="text-sm mb-4" :style="{ color: 'var(--text-secondary)' }">{{ stage.desc }}</p>

              <!-- Milestones -->
              <div class="space-y-2 mb-4">
                <div
                  v-for="m in stage.milestones"
                  :key="m.name"
                  class="flex items-center gap-2 text-sm"
                  :style="{ color: m.done ? 'var(--text-tertiary)' : 'var(--text-primary)' }"
                >
                  <el-icon :size="14" :class="m.done ? 'text-purple-500' : 'text-gray-400'">
                    <component :is="m.done ? 'CircleCheckFilled' : 'CircleClose'" />
                  </el-icon>
                  <span :class="m.done ? 'line-through' : ''">{{ m.name }}</span>
                </div>
              </div>

              <div class="flex items-center justify-between pt-3" :style="{ borderTop: '1px solid var(--border-color)' }">
                <div class="flex items-center gap-3 text-xs" :style="{ color: 'var(--text-tertiary)' }">
                  <span><el-icon class="mr-1"><Clock /></el-icon>{{ stage.duration }}</span>
                  <span><el-icon class="mr-1"><Star /></el-icon>{{ stage.xp }} XP</span>
                </div>
                <button
                  class="text-xs font-semibold gradient-text flex items-center"
                  :disabled="!stage.unlocked"
                >
                  {{ stage.completed ? '复习' : stage.current ? '继续学习' : stage.unlocked ? '开始' : '🔒 未解锁' }}
                  <el-icon class="ml-1"><ArrowRight /></el-icon>
                </button>
              </div>
            </div>
          </div>

          <!-- Empty space for alternating layout -->
          <div class="hidden md:block md:w-5/12"></div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
const stages = [
  {
    phase: '阶段 1',
    title: 'Python & 数据结构基础',
    desc: '从零掌握 Python 核心语法、数据结构、算法基础',
    duration: '30 天',
    xp: 1200,
    completed: true,
    current: false,
    unlocked: true,
    milestones: [
      { name: 'Python 核心语法', done: true },
      { name: '数据结构（列表/字典/集合）', done: true },
      { name: '函数式编程与装饰器', done: true },
      { name: '异步 IO（asyncio）', done: true },
      { name: '算法基础（排序/查找/递归）', done: true }
    ]
  },
  {
    phase: '阶段 2',
    title: 'AI 基础与机器学习',
    desc: '理解 AI 核心概念、机器学习算法、深度学习入门',
    duration: '45 天',
    xp: 2000,
    completed: true,
    current: false,
    unlocked: true,
    milestones: [
      { name: 'NumPy / Pandas 数据处理', done: true },
      { name: '机器学习算法（线性回归/SVM/决策树）', done: true },
      { name: '深度学习（CNN/RNN/Transformer）', done: true },
      { name: 'PyTorch 实战', done: true }
    ]
  },
  {
    phase: '阶段 3',
    title: 'LLM 与 Prompt 工程',
    desc: '掌握大语言模型原理、Prompt 技巧、LangChain 框架',
    duration: '30 天',
    xp: 1800,
    completed: false,
    current: true,
    unlocked: true,
    milestones: [
      { name: 'LLM 原理与 Transformer 架构', done: true },
      { name: 'Prompt 工程高级技巧', done: true },
      { name: 'LangChain 核心组件', done: false },
      { name: 'OpenAI / Claude API 实战', done: false },
      { name: 'Token 优化与成本控制', done: false }
    ]
  },
  {
    phase: '阶段 4',
    title: 'RAG 与向量数据库',
    desc: '构建企业级 RAG 系统，掌握向量检索与混合检索',
    duration: '30 天',
    xp: 2200,
    completed: false,
    current: false,
    unlocked: false,
    milestones: [
      { name: 'Embedding 模型选型', done: false },
      { name: 'ChromaDB / Milvus / Pinecone', done: false },
      { name: 'RAG 检索增强生成', done: false },
      { name: '混合检索（关键词 + 向量）', done: false },
      { name: 'RAG 评估体系', done: false }
    ]
  },
  {
    phase: '阶段 5',
    title: 'AI Agent 工程师',
    desc: '独立设计、开发和部署生产级 AI Agent',
    duration: '45 天',
    xp: 3000,
    completed: false,
    current: false,
    unlocked: false,
    milestones: [
      { name: 'Agent 架构设计（ReAct / Plan-and-Execute）', done: false },
      { name: 'Function Calling & Tool Use', done: false },
      { name: 'MCP 协议与多 Agent 协作', done: false },
      { name: 'Agent 记忆系统', done: false },
      { name: '生产部署与监控', done: false }
    ]
  }
]
</script>
