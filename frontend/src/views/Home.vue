<template>
  <div class="p-6 md:p-10 max-w-7xl mx-auto">
    <!-- Hero Section -->
    <section class="relative mb-12">
      <div class="glass rounded-3xl p-10 md:p-16 relative overflow-hidden">
        <!-- Animated mesh gradient -->
        <div class="absolute inset-0 opacity-30 pointer-events-none">
          <div class="absolute top-0 left-1/4 w-72 h-72 rounded-full blur-3xl animate-float"
               style="background: radial-gradient(circle, #6366f1, transparent)"></div>
          <div class="absolute bottom-0 right-1/4 w-72 h-72 rounded-full blur-3xl animate-float"
               style="background: radial-gradient(circle, #8b5cf6, transparent); animation-delay: -3s"></div>
        </div>

        <div class="relative z-10 max-w-3xl">
          <div class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full mb-6"
               :style="{ background: 'var(--bg-tertiary)', border: '1px solid var(--border-color)' }">
            <span class="glow-dot"></span>
            <span class="text-xs font-medium" :style="{ color: 'var(--text-secondary)' }">
              v2.3 · 全新 RAG + Agent 双引擎已上线
            </span>
          </div>

          <h1 class="text-5xl md:text-7xl font-display font-bold mb-6 leading-tight tracking-tight">
            你的 <span class="gradient-text">AI 全栈</span><br />
            学习路线
          </h1>
          <p class="text-lg md:text-xl mb-10 max-w-2xl leading-relaxed" :style="{ color: 'var(--text-secondary)' }">
            从 Python 基础到 RAG / Agent / Vibe Coding 的完整成长路径。<br />
            配合智能 Agent 陪练与 RAG 知识库，让学习效率提升 10 倍。
          </p>

          <div class="flex flex-wrap gap-4">
            <router-link to="/learning-path">
              <button class="btn-primary">
                <el-icon class="mr-2"><Aim /></el-icon>
                开始学习之旅
              </button>
            </router-link>
            <router-link to="/vibe">
              <button class="btn-ghost">
                <el-icon class="mr-2"><MagicStick /></el-icon>
                体验 Vibe Coding
              </button>
            </router-link>
          </div>

          <!-- Stats row -->
          <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mt-12">
            <div v-for="stat in stats" :key="stat.label" class="text-center md:text-left">
              <div class="text-3xl md:text-4xl font-display font-bold gradient-text">{{ stat.value }}</div>
              <div class="text-sm mt-1" :style="{ color: 'var(--text-tertiary)' }">{{ stat.label }}</div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 4 学习模式 -->
    <section class="mb-12">
      <div class="flex items-end justify-between mb-6">
        <div>
          <div class="text-sm font-semibold gradient-text mb-2">LEARNING MODES</div>
          <h2 class="section-title">四种学习模式</h2>
          <p class="section-subtitle mt-2">根据目标选择最合适的学习方式</p>
        </div>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <div
          v-for="(mode, idx) in modes"
          :key="mode.title"
          :class="['glass rounded-2xl p-6 card-hover cursor-pointer relative overflow-hidden group']"
          :style="{ animationDelay: idx * 0.1 + 's' }"
        >
          <div
            class="absolute -top-10 -right-10 w-32 h-32 rounded-full blur-2xl opacity-20 group-hover:opacity-40 transition-opacity"
            :style="{ background: mode.color }"
          ></div>
          <div
            class="w-12 h-12 rounded-xl flex items-center justify-center mb-4"
            :style="{ background: mode.color, boxShadow: `0 8px 24px ${mode.color}40` }"
          >
            <el-icon :size="22" class="text-white">
              <component :is="mode.icon" />
            </el-icon>
          </div>
          <h3 class="text-lg font-bold mb-2" :style="{ color: 'var(--text-primary)' }">{{ mode.title }}</h3>
          <p class="text-sm leading-relaxed mb-4" :style="{ color: 'var(--text-secondary)' }">{{ mode.desc }}</p>
          <div class="flex items-center text-sm font-semibold" :style="{ color: mode.color }">
            进入模块
            <el-icon class="ml-1 transition-transform group-hover:translate-x-1"><ArrowRight /></el-icon>
          </div>
        </div>
      </div>
    </section>

    <!-- 推荐学习路径 -->
    <section class="mb-12">
      <div class="flex items-end justify-between mb-6">
        <div>
          <div class="text-sm font-semibold gradient-text mb-2">RECOMMENDED PATHS</div>
          <h2 class="section-title">精选学习路径</h2>
        </div>
        <router-link to="/learning-path" class="text-sm font-semibold gradient-text flex items-center">
          查看全部 <el-icon class="ml-1"><ArrowRight /></el-icon>
        </router-link>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-3 gap-5">
        <div
          v-for="path in recommendedPaths"
          :key="path.title"
          class="glass rounded-2xl overflow-hidden card-hover cursor-pointer group"
        >
          <div class="h-32 relative overflow-hidden" :style="{ background: path.bg }">
            <div class="absolute inset-0 flex items-center justify-center">
              <el-icon :size="48" class="text-white opacity-30 group-hover:scale-110 transition-transform">
                <component :is="path.icon" />
              </el-icon>
            </div>
            <div class="absolute top-3 left-3">
              <span class="tag-primary">{{ path.tag }}</span>
            </div>
          </div>
          <div class="p-5">
            <h3 class="font-bold text-lg mb-2" :style="{ color: 'var(--text-primary)' }">{{ path.title }}</h3>
            <p class="text-sm mb-4 line-clamp-2" :style="{ color: 'var(--text-secondary)' }">{{ path.desc }}</p>
            <div class="flex items-center justify-between text-xs" :style="{ color: 'var(--text-tertiary)' }">
              <span><el-icon class="mr-1"><Clock /></el-icon>{{ path.duration }}</span>
              <span><el-icon class="mr-1"><User /></el-icon>{{ path.students }}</span>
            </div>
            <!-- Progress -->
            <div class="mt-3 h-1.5 rounded-full overflow-hidden" :style="{ background: 'var(--bg-tertiary)' }">
              <div class="h-full gradient-bg" :style="{ width: path.progress + '%' }"></div>
            </div>
            <div class="text-xs mt-1.5" :style="{ color: 'var(--text-tertiary)' }">已学 {{ path.progress }}%</div>
          </div>
        </div>
      </div>
    </section>

    <!-- 数据看板 -->
    <section class="mb-12">
      <div class="flex items-end justify-between mb-6">
        <div>
          <div class="text-sm font-semibold gradient-text mb-2">YOUR PROGRESS</div>
          <h2 class="section-title">本周学习数据</h2>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-5">
        <div class="glass rounded-2xl p-6 lg:col-span-2">
          <h3 class="font-semibold mb-4" :style="{ color: 'var(--text-primary)' }">每日学习时长</h3>
          <v-chart class="h-64" :option="chartOption" autoresize />
        </div>
        <div class="glass rounded-2xl p-6">
          <h3 class="font-semibold mb-4" :style="{ color: 'var(--text-primary)' }">技能分布</h3>
          <v-chart class="h-64" :option="radarOption" autoresize />
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { use } from 'echarts/core'
import { CanvasRenderer } from 'echarts/renderers'
import { LineChart, RadarChart } from 'echarts/charts'
import { TitleComponent, TooltipComponent, LegendComponent, GridComponent } from 'echarts/components'
import VChart from 'vue-echarts'

use([CanvasRenderer, LineChart, RadarChart, TitleComponent, TooltipComponent, LegendComponent, GridComponent])

const stats = [
  { value: '127', label: '知识点' },
  { value: '4.8', label: '完成度' },
  { value: '36h', label: '本周学时' },
  { value: '12', label: '实战项目' }
]

const modes = [
  {
    title: '沉浸式学习',
    desc: '系统化路径 + RAG 知识库，像玩游戏一样升级打怪',
    icon: 'Reading',
    color: 'linear-gradient(135deg, #6366f1, #8b5cf6)'
  },
  {
    title: 'Agent 陪练',
    desc: '专属 AI 导师 1v1 答疑，自动生成针对性练习题',
    icon: 'Avatar',
    color: 'linear-gradient(135deg, #8b5cf6, #ec4899)'
  },
  {
    title: 'Vibe Coding',
    desc: '自然语言描述需求，AI 生成完整可运行项目代码',
    icon: 'MagicStick',
    color: 'linear-gradient(135deg, #ec4899, #f59e0b)'
  },
  {
    title: '实战接单',
    desc: '完成项目获得接单资格，把学习变成稳定副业',
    icon: 'Briefcase',
    color: 'linear-gradient(135deg, #10b981, #06b6d4)'
  }
]

const recommendedPaths = [
  {
    title: 'Python → AI Agent 工程师',
    desc: '从零到能独立交付 AI Agent 项目的完整路径',
    tag: '热门',
    duration: '180 天',
    students: '2.3k',
    progress: 28,
    icon: 'Aim',
    bg: 'linear-gradient(135deg, #6366f1, #8b5cf6)'
  },
  {
    title: 'RAG 实战工程师',
    desc: '掌握 LangChain + 向量库 + Agent 的企业级应用',
    tag: '进阶',
    duration: '90 天',
    students: '1.5k',
    progress: 45,
    icon: 'DataAnalysis',
    bg: 'linear-gradient(135deg, #8b5cf6, #ec4899)'
  },
  {
    title: 'Vibe Coding 全栈',
    desc: '用 AI 编程工具 10x 提效，独立交付 SaaS 产品',
    tag: '新课',
    duration: '60 天',
    students: '856',
    progress: 12,
    icon: 'MagicStick',
    bg: 'linear-gradient(135deg, #ec4899, #f59e0b)'
  }
]

const chartOption = computed(() => {
  const isDark = document.documentElement.classList.contains('dark')
  return {
    grid: { top: 10, right: 10, bottom: 30, left: 40 },
    tooltip: {
      trigger: 'axis',
      backgroundColor: isDark ? '#1a1d3a' : '#ffffff',
      borderColor: isDark ? 'rgba(167,139,250,0.3)' : 'rgba(99,102,241,0.2)',
      textStyle: { color: isDark ? '#f1f3ff' : '#0f0f23' }
    },
    xAxis: {
      type: 'category',
      data: ['周一', '周二', '周三', '周四', '周五', '周六', '周日'],
      axisLine: { lineStyle: { color: isDark ? '#6b6e91' : '#8b8ba7' } },
      axisLabel: { color: isDark ? '#b4b6d4' : '#4a4a68' }
    },
    yAxis: {
      type: 'value',
      axisLine: { show: false },
      splitLine: { lineStyle: { color: isDark ? 'rgba(167,139,250,0.1)' : 'rgba(99,102,241,0.08)' } },
      axisLabel: { color: isDark ? '#b4b6d4' : '#4a4a68' }
    },
    series: [
      {
        data: [3.2, 4.5, 2.8, 5.1, 4.2, 6.0, 4.8],
        type: 'line',
        smooth: true,
        lineStyle: { width: 3, color: '#8b5cf6' },
        areaStyle: {
          color: {
            type: 'linear',
            x: 0, y: 0, x2: 0, y2: 1,
            colorStops: [
              { offset: 0, color: 'rgba(139,92,246,0.4)' },
              { offset: 1, color: 'rgba(139,92,246,0)' }
            ]
          }
        },
        itemStyle: { color: '#8b5cf6' },
        symbol: 'circle',
        symbolSize: 8
      }
    ]
  }
})

const radarOption = computed(() => {
  const isDark = document.documentElement.classList.contains('dark')
  return {
    tooltip: {},
    radar: {
      indicator: [
        { name: 'Python', max: 100 },
        { name: 'RAG', max: 100 },
        { name: 'Agent', max: 100 },
        { name: '前端', max: 100 },
        { name: '后端', max: 100 },
        { name: '工程化', max: 100 }
      ],
      shape: 'polygon',
      splitNumber: 4,
      axisName: { color: isDark ? '#b4b6d4' : '#4a4a68', fontSize: 12 },
      splitLine: { lineStyle: { color: isDark ? 'rgba(167,139,250,0.2)' : 'rgba(99,102,241,0.15)' } },
      splitArea: { areaStyle: { color: isDark ? ['rgba(167,139,250,0.02)'] : ['rgba(99,102,241,0.02)'] } },
      axisLine: { lineStyle: { color: isDark ? 'rgba(167,139,250,0.2)' : 'rgba(99,102,241,0.15)' } }
    },
    series: [
      {
        type: 'radar',
        data: [
          {
            value: [85, 60, 45, 70, 78, 65],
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
</script>
