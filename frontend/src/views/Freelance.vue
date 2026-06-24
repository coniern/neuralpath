<template>
  <div class="p-6 md:p-10 max-w-7xl mx-auto">
    <div class="mb-8 flex flex-wrap items-end justify-between gap-4">
      <div>
        <div class="text-sm font-semibold gradient-text mb-2">FREELANCE MARKETPLACE</div>
        <h1 class="text-4xl font-display font-bold">接单广场</h1>
        <p class="text-sm mt-2" :style="{ color: 'var(--text-secondary)' }">
          用技能变现 · 1,247 个项目在线 · 平均客单价 ¥3,200
        </p>
      </div>
      <el-button type="primary" :icon="Plus" class="!rounded-xl">发布接单</el-button>
    </div>

    <!-- Categories -->
    <div class="flex gap-2 overflow-x-auto scrollbar-hide mb-6">
      <button
        v-for="c in categories"
        :key="c.value"
        :class="['px-4 py-2 rounded-xl text-sm font-medium transition-all whitespace-nowrap', activeCategory === c.value ? 'gradient-bg text-white' : '']"
        :style="activeCategory !== c.value ? { background: 'var(--bg-tertiary)', color: 'var(--text-secondary)' } : {}"
        @click="activeCategory = c.value"
      >
        <el-icon class="mr-1"><component :is="c.icon" /></el-icon>
        {{ c.label }}
        <span v-if="c.count" class="ml-1 opacity-70">({{ c.count }})</span>
      </button>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
      <div v-for="job in jobs" :key="job.id" class="glass rounded-2xl p-5 card-hover cursor-pointer">
        <!-- Header -->
        <div class="flex items-start justify-between mb-3">
          <span class="tag-primary">{{ job.tag }}</span>
          <span v-if="job.urgent" class="tag" style="background: rgba(239, 68, 68, 0.15); color: #ef4444; border-color: rgba(239, 68, 68, 0.3)">
            🔥 急
          </span>
        </div>

        <h3 class="font-bold text-lg mb-2 line-clamp-2" :style="{ color: 'var(--text-primary)' }">{{ job.title }}</h3>
        <p class="text-sm mb-4 line-clamp-2" :style="{ color: 'var(--text-secondary)' }">{{ job.desc }}</p>

        <!-- Skills -->
        <div class="flex flex-wrap gap-1.5 mb-4">
          <span v-for="s in job.skills" :key="s" class="tag text-[10px]">{{ s }}</span>
        </div>

        <!-- Stats -->
        <div class="grid grid-cols-3 gap-2 mb-4 text-center">
          <div class="p-2 rounded-lg" :style="{ background: 'var(--bg-tertiary)' }">
            <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">预算</div>
            <div class="font-bold text-sm gradient-text">¥{{ job.budget }}</div>
          </div>
          <div class="p-2 rounded-lg" :style="{ background: 'var(--bg-tertiary)' }">
            <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">周期</div>
            <div class="font-bold text-sm" :style="{ color: 'var(--text-primary)' }">{{ job.duration }}</div>
          </div>
          <div class="p-2 rounded-lg" :style="{ background: 'var(--bg-tertiary)' }">
            <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">竞标</div>
            <div class="font-bold text-sm" :style="{ color: 'var(--text-primary)' }">{{ job.bids }}</div>
          </div>
        </div>

        <!-- Client -->
        <div class="flex items-center gap-2 mb-3 pb-3" :style="{ borderTop: '1px solid var(--border-color)' }">
          <el-avatar :size="28" :style="{ background: job.clientColor, color: 'white', fontWeight: 'bold' }">{{ job.client[0] }}</el-avatar>
          <div class="flex-1 min-w-0">
            <div class="text-xs font-medium" :style="{ color: 'var(--text-primary)' }">{{ job.client }}</div>
            <div class="text-[10px]" :style="{ color: 'var(--text-tertiary)' }">{{ job.verified ? '✓ 实名认证' : '未认证' }}</div>
          </div>
          <el-rate v-model="job.rating" disabled show-score :score-template="job.rating.toFixed(1)" size="small" />
        </div>

        <el-button type="primary" :icon="ChatDotRound" class="!w-full !rounded-xl">立即竞标</el-button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { Plus, ChatDotRound } from '@element-plus/icons-vue'

const activeCategory = ref('all')

const categories = [
  { value: 'all', label: '全部', icon: 'Menu', count: 1247 },
  { value: 'rag', label: 'RAG/Agent', icon: 'Avatar', count: 312 },
  { value: 'web', label: 'Web 开发', icon: 'Monitor', count: 456 },
  { value: 'data', label: '数据分析', icon: 'DataAnalysis', count: 198 },
  { value: 'vibe', label: 'Vibe Coding', icon: 'MagicStick', count: 89 },
  { value: 'finetune', label: '模型微调', icon: 'Cpu', count: 67 }
]

const jobs = [
  {
    id: 1,
    tag: 'RAG/Agent',
    urgent: true,
    title: '搭建企业级 RAG 知识库系统',
    desc: '需要基于 LangChain + 向量数据库搭建企业知识库，支持 PDF/Word 文档解析、混合检索、权限管理。',
    skills: ['LangChain', '向量数据库', 'RAG', 'Python'],
    budget: '8,000',
    duration: '15 天',
    bids: 12,
    client: '某科技公司',
    clientColor: 'linear-gradient(135deg, #6366f1, #8b5cf6)',
    verified: true,
    rating: 4.8
  },
  {
    id: 2,
    tag: 'Vibe Coding',
    title: '用 Vibe Coding 开发 SaaS 产品 MVP',
    desc: '想法：AI 自动生成营销文案。需要在 2 周内完成 MVP，含前后端、数据库、用户系统。',
    skills: ['Vibe Coding', 'Vue3', 'Node.js', 'AI API'],
    budget: '5,000',
    duration: '14 天',
    bids: 8,
    client: '初创团队',
    clientColor: 'linear-gradient(135deg, #ec4899, #f59e0b)',
    verified: true,
    rating: 4.5
  },
  {
    id: 3,
    tag: 'Web 开发',
    title: '可视化大屏 - 实时数据展示',
    desc: '使用 ECharts + Vue3 实现 6 屏数据可视化大屏，含 3D 地图、实时数据流、动效设计。',
    skills: ['Vue3', 'ECharts', 'Three.js', 'WebSocket'],
    budget: '6,500',
    duration: '10 天',
    bids: 15,
    client: '某数据公司',
    clientColor: 'linear-gradient(135deg, #10b981, #06b6d4)',
    verified: true,
    rating: 5.0
  },
  {
    id: 4,
    tag: 'RAG/Agent',
    title: 'AI Agent 自动化办公助手',
    desc: '基于 MCP 协议开发 Agent，自动处理 Excel、邮件、文件归档等重复性办公任务。',
    skills: ['Agent', 'MCP', 'Python', 'LLM'],
    budget: '12,000',
    duration: '30 天',
    bids: 6,
    client: '某外企',
    clientColor: 'linear-gradient(135deg, #8b5cf6, #ec4899)',
    verified: true,
    rating: 4.9
  },
  {
    id: 5,
    tag: '数据分析',
    title: '用户行为数据 ETL + 看板',
    desc: '用 Airflow + ClickHouse + Superset 搭建用户行为分析平台，含 8 个核心指标看板。',
    skills: ['Airflow', 'ClickHouse', 'Superset', 'SQL'],
    budget: '7,800',
    duration: '20 天',
    bids: 9,
    client: '电商公司',
    clientColor: 'linear-gradient(135deg, #f59e0b, #ec4899)',
    verified: true,
    rating: 4.6
  },
  {
    id: 6,
    tag: '模型微调',
    title: '垂直领域 LLM 微调（医疗）',
    desc: '基于 Qwen2.5-7B 微调医疗问答模型，含数据集清洗、训练、评估全流程。',
    skills: ['LLM 微调', 'Qwen', 'LoRA', '医疗 NLP'],
    budget: '15,000',
    duration: '45 天',
    bids: 4,
    client: '某医院',
    clientColor: 'linear-gradient(135deg, #06b6d4, #10b981)',
    verified: true,
    rating: 4.7
  }
]
</script>
