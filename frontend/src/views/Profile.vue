<template>
  <div class="p-6 md:p-10 max-w-6xl mx-auto">
    <!-- Cover -->
    <div class="glass rounded-3xl overflow-hidden mb-6 relative">
      <div class="h-48 md:h-64 relative" style="background: linear-gradient(135deg, #6366f1, #8b5cf6, #ec4899)">
        <div class="absolute inset-0 flex items-center justify-center opacity-20">
          <el-icon :size="120" class="text-white"><MagicStick /></el-icon>
        </div>
      </div>
      <div class="p-6 md:p-8 flex flex-col md:flex-row items-start md:items-end gap-6 -mt-20 relative">
        <el-avatar :size="120" class="gradient-bg text-white font-bold text-4xl ring-8 flex-shrink-0"
                   :style="{ '--el-color-primary': 'transparent' }">
          XY
        </el-avatar>
        <div class="flex-1">
          <div class="flex items-center gap-3 flex-wrap mb-2">
            <h1 class="text-3xl font-display font-bold" :style="{ color: 'var(--text-primary)' }">肖杨</h1>
            <span class="tag-primary">PRO</span>
            <span class="tag" style="background: rgba(34, 197, 94, 0.15); color: #22c55e; border-color: rgba(34, 197, 94, 0.3)">
              <span class="glow-dot mr-1"></span> 在线
            </span>
          </div>
          <p class="text-sm mb-3" :style="{ color: 'var(--text-secondary)' }">
            AI 工程师 · 从产品经理成功转型 · LangChain / RAG / Agent 全栈
          </p>
          <div class="flex flex-wrap gap-3 text-xs" :style="{ color: 'var(--text-tertiary)' }">
            <span><el-icon class="mr-1"><Location /></el-icon>北京</span>
            <span><el-icon class="mr-1"><Briefcase /></el-icon>已接单 23 次</span>
            <span><el-icon class="mr-1"><Star /></el-icon>4.9 评分</span>
            <span><el-icon class="mr-1"><Calendar /></el-icon>加入 180 天</span>
          </div>
        </div>
        <div class="flex gap-2">
          <el-button :icon="EditPen" class="!rounded-xl" :style="{ background: 'var(--bg-tertiary)', borderColor: 'var(--border-color)' }">编辑资料</el-button>
          <el-button type="primary" :icon="Share" class="!rounded-xl">分享主页</el-button>
        </div>
      </div>
    </div>

    <!-- Stats grid -->
    <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-6">
      <div v-for="s in stats" :key="s.label" class="glass rounded-2xl p-5 text-center card-hover">
        <div class="text-3xl font-display font-bold gradient-text mb-1">{{ s.value }}</div>
        <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">{{ s.label }}</div>
      </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-5">
      <!-- Skills & badges -->
      <div class="lg:col-span-2 space-y-5">
        <div class="glass rounded-2xl p-6">
          <h3 class="font-semibold mb-4 flex items-center gap-2">
            <el-icon class="text-purple-500"><MagicStick /></el-icon>
            技能树
          </h3>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
            <div v-for="skill in skills" :key="skill.name" class="p-3 rounded-xl" :style="{ background: 'var(--bg-tertiary)' }">
              <div class="flex items-center justify-between mb-2">
                <span class="text-sm font-medium" :style="{ color: 'var(--text-primary)' }">{{ skill.name }}</span>
                <span class="text-xs gradient-text font-bold">{{ skill.level }}级</span>
              </div>
              <div class="h-1.5 rounded-full overflow-hidden" :style="{ background: 'var(--bg-secondary)' }">
                <div class="h-full gradient-bg" :style="{ width: skill.percent + '%' }"></div>
              </div>
            </div>
          </div>
        </div>

        <!-- Achievements -->
        <div class="glass rounded-2xl p-6">
          <h3 class="font-semibold mb-4 flex items-center gap-2">
            <el-icon class="text-yellow-500"><Trophy /></el-icon>
            成就徽章
          </h3>
          <div class="grid grid-cols-3 md:grid-cols-6 gap-3">
            <div v-for="b in badges" :key="b.name" class="text-center">
              <div class="w-16 h-16 mx-auto rounded-2xl flex items-center justify-center text-2xl mb-2 transition-transform hover:scale-110 cursor-pointer"
                   :style="{ background: b.color, boxShadow: `0 8px 24px ${b.color}40` }">
                {{ b.icon }}
              </div>
              <div class="text-xs font-medium" :style="{ color: 'var(--text-primary)' }">{{ b.name }}</div>
            </div>
          </div>
        </div>

        <!-- Recent projects -->
        <div class="glass rounded-2xl p-6">
          <h3 class="font-semibold mb-4 flex items-center gap-2">
            <el-icon class="text-blue-500"><Folder /></el-icon>
            最近项目
          </h3>
          <div class="space-y-3">
            <div v-for="p in projects" :key="p.title" class="flex items-center gap-3 p-3 rounded-xl" :style="{ background: 'var(--bg-tertiary)' }">
              <div class="w-10 h-10 rounded-xl flex items-center justify-center" :style="{ background: p.color }">
                <el-icon :size="20" class="text-white"><component :is="p.icon" /></el-icon>
              </div>
              <div class="flex-1 min-w-0">
                <div class="text-sm font-medium" :style="{ color: 'var(--text-primary)' }">{{ p.title }}</div>
                <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">{{ p.tech }} · {{ p.time }}</div>
              </div>
              <el-button text :icon="ArrowRight" />
            </div>
          </div>
        </div>
      </div>

      <!-- Right column: contributions + activity -->
      <div class="space-y-5">
        <div class="glass rounded-2xl p-6">
          <h3 class="font-semibold mb-4">贡献热力图</h3>
          <div class="grid grid-cols-12 gap-1">
            <div
              v-for="(cell, idx) in heatmap"
              :key="idx"
              class="aspect-square rounded-sm"
              :style="{ background: `rgba(139, 92, 246, ${cell})` }"
            ></div>
          </div>
          <div class="flex items-center justify-between mt-3 text-xs" :style="{ color: 'var(--text-tertiary)' }">
            <span>过去 90 天 · {{ contributions }} 次贡献</span>
            <div class="flex items-center gap-1">
              <span>少</span>
              <div v-for="(c, i) in [0.2, 0.4, 0.6, 0.8, 1]" :key="i" class="w-2.5 h-2.5 rounded-sm" :style="{ background: `rgba(139, 92, 246, ${c})` }"></div>
              <span>多</span>
            </div>
          </div>
        </div>

        <div class="glass rounded-2xl p-6">
          <h3 class="font-semibold mb-4">学习日历</h3>
          <el-calendar v-model="calendarDate" />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { EditPen, Share, Star, MagicStick, Trophy, Folder, ArrowRight, Location, Briefcase, Calendar, Reading, Avatar, Connection, DataAnalysis, Cpu, Monitor, ChatDotRound } from '@element-plus/icons-vue'

const calendarDate = ref(new Date())

const stats = [
  { value: '5,240', label: '总经验 XP' },
  { value: '180', label: '学习天数' },
  { value: '12', label: '完成项目' },
  { value: '¥36k', label: '累计接单' }
]

const skills = [
  { name: 'Python', level: 5, percent: 90 },
  { name: 'LangChain', level: 4, percent: 78 },
  { name: 'RAG', level: 4, percent: 72 },
  { name: 'Vue3', level: 5, percent: 85 },
  { name: 'TypeScript', level: 4, percent: 70 },
  { name: 'Agent', level: 3, percent: 60 }
]

const badges = [
  { name: '连续 30 天', icon: '🔥', color: 'linear-gradient(135deg, #f59e0b, #ec4899)' },
  { name: 'RAG 大师', icon: '🧠', color: 'linear-gradient(135deg, #6366f1, #8b5cf6)' },
  { name: 'Agent 先锋', icon: '🤖', color: 'linear-gradient(135deg, #8b5cf6, #ec4899)' },
  { name: '社区贡献', icon: '💎', color: 'linear-gradient(135deg, #10b981, #06b6d4)' },
  { name: 'Vibe 创造者', icon: '✨', color: 'linear-gradient(135deg, #ec4899, #f59e0b)' },
  { name: '新人王', icon: '👑', color: 'linear-gradient(135deg, #f59e0b, #ec4899)' }
]

const projects = [
  { title: '企业 RAG 知识库', tech: 'LangChain + ChromaDB + Vue3', time: '3 天前', icon: 'DataAnalysis', color: 'linear-gradient(135deg, #6366f1, #8b5cf6)' },
  { title: 'AI 写作助手', tech: 'Claude API + FastAPI', time: '1 周前', icon: 'EditPen', color: 'linear-gradient(135deg, #ec4899, #f59e0b)' },
  { title: '可视化大屏', tech: 'ECharts + Three.js', time: '2 周前', icon: 'Monitor', color: 'linear-gradient(135deg, #10b981, #06b6d4)' }
]

const heatmap = computed(() => {
  return Array.from({ length: 12 * 7 }, () => Math.random() * 0.9 + 0.1)
})
const contributions = 87
</script>

<style scoped>
:deep(.el-calendar) {
  --el-calendar-cell-width: 40px;
}
:deep(.el-calendar__header),
:deep(.el-calendar__body),
:deep(.el-calendar-day) {
  background-color: transparent !important;
  color: var(--text-primary) !important;
}
</style>
