<template>
  <div class="p-6 md:p-10 max-w-7xl mx-auto">
    <div class="mb-8">
      <div class="text-sm font-semibold gradient-text mb-2">LEARNING COMMUNITY</div>
      <h1 class="text-4xl font-display font-bold">学习社区</h1>
      <p class="text-sm mt-2" :style="{ color: 'var(--text-secondary)' }">
        1.2 万学习者一起分享、提问、成长
      </p>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-5">
      <!-- Main feed -->
      <div class="lg:col-span-2 space-y-4">
        <!-- Post composer -->
        <div class="glass rounded-2xl p-4">
          <div class="flex items-center gap-3">
            <el-avatar :size="40" class="gradient-bg text-white font-bold flex-shrink-0">XY</el-avatar>
            <el-input v-model="newPost" placeholder="分享你的学习心得、提问、或者展示项目..." class="!flex-1" />
            <el-button type="primary" :icon="Promotion" class="!rounded-xl">发布</el-button>
          </div>
          <div class="flex gap-2 mt-3 pl-13">
            <el-button text :icon="Picture">图片</el-button>
            <el-button text :icon="VideoCamera">视频</el-button>
            <el-button text :icon="Link">链接</el-button>
            <el-button text :icon="Document">代码</el-button>
          </div>
        </div>

        <!-- Tabs -->
        <div class="flex gap-2 overflow-x-auto scrollbar-hide">
          <button
            v-for="t in tabs"
            :key="t.value"
            :class="['px-4 py-2 rounded-xl text-sm font-medium transition-all whitespace-nowrap', activeTab === t.value ? 'gradient-bg text-white' : '']"
            :style="activeTab !== t.value ? { background: 'var(--bg-tertiary)', color: 'var(--text-secondary)' } : {}"
            @click="activeTab = t.value"
          >
            <el-icon class="mr-1"><component :is="t.icon" /></el-icon>
            {{ t.label }}
            <span v-if="t.count" class="ml-1 opacity-70">({{ t.count }})</span>
          </button>
        </div>

        <!-- Posts -->
        <div v-for="p in posts" :key="p.id" class="glass rounded-2xl p-5 card-hover">
          <div class="flex items-center gap-3 mb-3">
            <el-avatar :size="40" :style="{ background: p.avatar, color: 'white', fontWeight: 'bold' }">{{ p.author[0] }}</el-avatar>
            <div class="flex-1">
              <div class="flex items-center gap-2">
                <span class="font-semibold text-sm" :style="{ color: 'var(--text-primary)' }">{{ p.author }}</span>
                <span v-if="p.badge" class="tag-primary text-[10px] py-0">{{ p.badge }}</span>
              </div>
              <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">{{ p.time }} · {{ p.role }}</div>
            </div>
            <el-button text :icon="MoreFilled" circle />
          </div>

          <h3 class="text-lg font-bold mb-2" :style="{ color: 'var(--text-primary)' }">{{ p.title }}</h3>
          <p class="text-sm leading-relaxed mb-3" :style="{ color: 'var(--text-secondary)' }">{{ p.content }}</p>

          <div v-if="p.code" class="mb-3">
            <pre class="rounded-xl p-3 text-xs overflow-x-auto" :style="{ background: '#0a0b1e', color: '#f1f3ff' }"><code>{{ p.code }}</code></pre>
          </div>

          <div v-if="p.tags" class="flex flex-wrap gap-1.5 mb-3">
            <span v-for="tag in p.tags" :key="tag" class="tag text-[10px]">#{{ tag }}</span>
          </div>

          <div class="flex items-center gap-4 pt-3" :style="{ borderTop: '1px solid var(--border-color)' }">
            <button class="flex items-center gap-1.5 text-xs hover:opacity-80" :style="{ color: 'var(--text-secondary)' }">
              <el-icon><Star /></el-icon>
              <span>{{ p.likes }}</span>
            </button>
            <button class="flex items-center gap-1.5 text-xs hover:opacity-80" :style="{ color: 'var(--text-secondary)' }">
              <el-icon><ChatDotRound /></el-icon>
              <span>{{ p.comments }}</span>
            </button>
            <button class="flex items-center gap-1.5 text-xs hover:opacity-80" :style="{ color: 'var(--text-secondary)' }">
              <el-icon><Share /></el-icon>
              <span>分享</span>
            </button>
            <button class="flex items-center gap-1.5 text-xs hover:opacity-80 ml-auto" :style="{ color: 'var(--text-secondary)' }">
              <el-icon><Collection /></el-icon>
              <span>收藏</span>
            </button>
          </div>
        </div>
      </div>

      <!-- Sidebar -->
      <div class="space-y-4">
        <!-- Hot topics -->
        <div class="glass rounded-2xl p-5">
          <h3 class="font-semibold mb-4 flex items-center gap-2">
            <el-icon class="text-red-500"><TrendCharts /></el-icon>
            热门话题
          </h3>
          <div class="space-y-3">
            <div
              v-for="(t, idx) in hotTopics"
              :key="t.title"
              class="flex items-start gap-3 cursor-pointer hover:opacity-80"
            >
              <span class="text-lg font-bold gradient-text">{{ idx + 1 }}</span>
              <div class="flex-1 min-w-0">
                <div class="text-sm font-medium truncate" :style="{ color: 'var(--text-primary)' }">{{ t.title }}</div>
                <div class="text-xs mt-0.5" :style="{ color: 'var(--text-tertiary)' }">{{ t.heat }} 讨论</div>
              </div>
            </div>
          </div>
        </div>

        <!-- Active users -->
        <div class="glass rounded-2xl p-5">
          <h3 class="font-semibold mb-4 flex items-center gap-2">
            <el-icon class="text-yellow-500"><Trophy /></el-icon>
            本周学习之星
          </h3>
          <div class="space-y-3">
            <div v-for="(u, idx) in activeUsers" :key="u.name" class="flex items-center gap-3">
              <span class="text-sm font-bold gradient-text w-5">{{ idx + 1 }}</span>
              <el-avatar :size="32" :style="{ background: u.color, color: 'white', fontWeight: 'bold' }">{{ u.name[0] }}</el-avatar>
              <div class="flex-1 min-w-0">
                <div class="text-sm font-medium truncate" :style="{ color: 'var(--text-primary)' }">{{ u.name }}</div>
                <div class="text-xs" :style="{ color: 'var(--text-tertiary)' }">{{ u.hours }}h · {{ u.xp }} XP</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { Promotion, Picture, VideoCamera, Link, Document, Star, ChatDotRound, Share, Collection, MoreFilled, TrendCharts, Trophy, MagicStick } from '@element-plus/icons-vue'

const newPost = ref('')
const activeTab = ref('recommend')

const tabs = [
  { value: 'recommend', label: '推荐', icon: 'Star' },
  { value: 'latest', label: '最新', icon: 'Clock' },
  { value: 'hot', label: '热门', icon: 'TrendCharts' },
  { value: 'project', label: '项目展示', icon: 'Box', count: 23 },
  { value: 'qa', label: '问答', icon: 'ChatDotRound', count: 156 }
]

const posts = [
  {
    id: 1,
    author: '林子',
    avatar: 'linear-gradient(135deg, #ec4899, #f59e0b)',
    role: 'AI 工程师 · 字节跳动',
    time: '2 小时前',
    badge: 'TOP 100',
    title: '从 Product Manager 到 AI Agent 工程师的转型经验分享',
    content: '大家好，我是林子，去年从产品经理成功转型 AI Agent 工程师，今天来分享一下我的完整路径。\n\n关键三点：\n1. 补齐工程能力（Python + LangChain）\n2. 做一个完整可上线的 Agent 项目作为作品\n3. 持续在社区输出，建立技术影响力\n\n详细路线我整理在下面的代码里...',
    tags: ['转型', 'AI Agent', '经验分享'],
    likes: 234,
    comments: 56
  },
  {
    id: 2,
    author: '陈博士',
    avatar: 'linear-gradient(135deg, #10b981, #06b6d4)',
    role: 'NLP 研究员',
    time: '5 小时前',
    title: '深入理解 RAG：从 Naive 到 Advanced 的完整演进',
    content: 'RAG 已经从最初的简单检索增强，演进出多种高级技术。今天系统梳理一下：\n\n1. Naive RAG：直接检索 + 生成\n2. Advanced RAG：Pre-Retrieval（Query 改写）+ Post-Retrieval（ReRank）\n3. Modular RAG：模块化设计，可插拔\n4. GraphRAG：结合知识图谱\n\n每种都有适用场景，关键看你的数据规模和查询复杂度。',
    code: `# Advanced RAG 核心代码
from langchain.retrievers import (
    ContextualCompressionRetriever
)
from langchain.retrievers.document_compressors import (
    LLMChainExtractor
)

base_retriever = vectorstore.as_retriever()
compressor = LLMChainExtractor.from_llm(llm)
compression_retriever = ContextualCompressionRetriever(
    base_compressor=compressor,
    base_retriever=base_retriever
)`,
    tags: ['RAG', 'LangChain', '进阶'],
    likes: 412,
    comments: 89
  },
  {
    id: 3,
    author: '王同学',
    avatar: 'linear-gradient(135deg, #8b5cf6, #ec4899)',
    role: '大三学生 · 在学',
    time: '昨天',
    title: '我的第一个 RAG 项目上线了！',
    content: '用 NeuralPath 学了 3 个月，从 Python 基础到独立完成一个 RAG 问答系统。今天终于部署上线，欢迎大家试用！\n\n技术栈：Vue3 + FastAPI + LangChain + ChromaDB + Claude API',
    tags: ['RAG', '项目展示', '新人'],
    likes: 156,
    comments: 34
  }
]

const hotTopics = [
  { title: '如何选择 Embedding 模型？', heat: 342 },
  { title: 'MCP 协议完全指南', heat: 289 },
  { title: 'Agent 记忆系统设计', heat: 234 },
  { title: 'Vibe Coding 实战经验', heat: 198 },
  { title: 'RAG 评估方法论', heat: 167 }
]

const activeUsers = [
  { name: '林子', color: 'linear-gradient(135deg, #ec4899, #f59e0b)', hours: 42, xp: 5240 },
  { name: '陈博士', color: 'linear-gradient(135deg, #10b981, #06b6d4)', hours: 38, xp: 4890 },
  { name: '王同学', color: 'linear-gradient(135deg, #8b5cf6, #ec4899)', hours: 35, xp: 4520 },
  { name: 'Max', color: 'linear-gradient(135deg, #6366f1, #8b5cf6)', hours: 32, xp: 4180 }
]
</script>
