<template>
  <div class="p-6 md:p-10 max-w-7xl mx-auto h-full flex flex-col">
    <!-- Header -->
    <div class="mb-6 flex flex-wrap items-end justify-between gap-4">
      <div>
        <div class="text-sm font-semibold gradient-text mb-2">RAG KNOWLEDGE BASE</div>
        <h1 class="text-4xl font-display font-bold">智能知识库</h1>
        <p class="text-sm mt-2" :style="{ color: 'var(--text-secondary)' }">
          基于 RAG 的语义检索，{{ kbStats.docs }} 个文档 · {{ kbStats.chunks }} 个知识块
        </p>
      </div>
      <div class="flex gap-2">
        <el-button :icon="Upload" type="primary" class="!rounded-xl">上传文档</el-button>
        <el-button :icon="Connection" class="!rounded-xl" :style="{ background: 'var(--bg-tertiary)', borderColor: 'var(--border-color)' }">连接外部库</el-button>
      </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-4 gap-5 flex-1 min-h-0">
      <!-- Sidebar: knowledge sources -->
      <div class="glass rounded-2xl p-5 flex flex-col">
        <h3 class="font-semibold mb-4 flex items-center gap-2">
          <el-icon><Files /></el-icon>
          知识源
        </h3>
        <div class="space-y-2 flex-1 overflow-y-auto scrollbar-hide">
          <div
            v-for="src in sources"
            :key="src.name"
            :class="['p-3 rounded-xl cursor-pointer transition-all', activeSource === src.name ? 'gradient-bg text-white' : 'hover:bg-[var(--bg-tertiary)]']"
            :style="activeSource !== src.name ? { color: 'var(--text-primary)' } : {}"
            @click="activeSource = src.name"
          >
            <div class="flex items-center gap-3">
              <el-icon :size="18">
                <component :is="src.icon" />
              </el-icon>
              <div class="flex-1 min-w-0">
                <div class="text-sm font-medium truncate">{{ src.name }}</div>
                <div class="text-xs opacity-70">{{ src.count }} 个文档</div>
              </div>
            </div>
          </div>
        </div>
        <div class="mt-4 pt-4" :style="{ borderTop: '1px solid var(--border-color)' }">
          <div class="text-xs font-semibold mb-3" :style="{ color: 'var(--text-tertiary)' }">检索模式</div>
          <el-radio-group v-model="searchMode" class="flex flex-col gap-2">
            <el-radio value="semantic">语义检索</el-radio>
            <el-radio value="hybrid">混合检索</el-radio>
            <el-radio value="keyword">关键词</el-radio>
          </el-radio-group>
        </div>
      </div>

      <!-- Main chat area -->
      <div class="lg:col-span-3 glass rounded-2xl flex flex-col overflow-hidden">
        <!-- Messages -->
        <div ref="messagesRef" class="flex-1 overflow-y-auto p-6 space-y-4">
          <transition-group name="fade">
            <div v-for="msg in messages" :key="msg.id" :class="['flex gap-3', msg.role === 'user' ? 'justify-end' : '']">
              <div v-if="msg.role === 'assistant'" class="w-9 h-9 rounded-xl gradient-bg flex items-center justify-center text-white flex-shrink-0">
                <el-icon><MagicStick /></el-icon>
              </div>
              <div
                :class="['max-w-[80%] rounded-2xl p-4', msg.role === 'user' ? 'gradient-bg text-white' : '']"
                :style="msg.role === 'assistant' ? { background: 'var(--bg-tertiary)', color: 'var(--text-primary)' } : {}"
              >
                <div v-if="msg.role === 'assistant' && msg.thinking" class="flex items-center gap-1 mb-2">
                  <span class="text-xs gradient-text font-semibold">RAG 检索中</span>
                  <span class="flex gap-1 ml-2">
                    <span class="w-1.5 h-1.5 rounded-full bg-purple-500 animate-bounce" style="animation-delay: 0s"></span>
                    <span class="w-1.5 h-1.5 rounded-full bg-purple-500 animate-bounce" style="animation-delay: 0.2s"></span>
                    <span class="w-1.5 h-1.5 rounded-full bg-purple-500 animate-bounce" style="animation-delay: 0.4s"></span>
                  </span>
                </div>
                <div class="text-sm leading-relaxed whitespace-pre-wrap">{{ msg.content }}</div>
                <div v-if="msg.sources" class="mt-3 pt-3" :style="{ borderTop: '1px solid var(--border-color)' }">
                  <div class="text-xs font-semibold mb-2" :style="{ color: 'var(--text-tertiary)' }">
                    <el-icon class="mr-1"><Link /></el-icon> 引用来源 ({{ msg.sources.length }})
                  </div>
                  <div class="space-y-1.5">
                    <div
                      v-for="src in msg.sources"
                      :key="src.title"
                      class="text-xs flex items-center gap-2 cursor-pointer hover:opacity-80"
                      :style="{ color: 'var(--text-secondary)' }"
                    >
                      <el-icon><Document /></el-icon>
                      <span class="truncate">{{ src.title }}</span>
                      <span class="ml-auto px-1.5 py-0.5 rounded text-[10px] gradient-bg text-white">
                        {{ (src.score * 100).toFixed(0) }}%
                      </span>
                    </div>
                  </div>
                </div>
              </div>
              <div v-if="msg.role === 'user'" class="w-9 h-9 rounded-xl flex items-center justify-center flex-shrink-0"
                   :style="{ background: 'var(--bg-tertiary)', color: 'var(--text-primary)' }">
                <el-icon><User /></el-icon>
              </div>
            </div>
          </transition-group>
        </div>

        <!-- Input -->
        <div class="p-4" :style="{ borderTop: '1px solid var(--border-color)' }">
          <div class="flex gap-2">
            <el-input
              v-model="inputText"
              type="textarea"
              :rows="2"
              placeholder="向知识库提问，例如：什么是 RAG？ReAct Agent 是怎么工作的？"
              @keydown.enter.exact.prevent="sendMessage"
            />
            <el-button
              type="primary"
              :icon="Promotion"
              :loading="loading"
              @click="sendMessage"
              class="!h-full !rounded-xl !px-6"
            >
              提问
            </el-button>
          </div>
          <div class="flex items-center gap-2 mt-2 text-xs flex-wrap" :style="{ color: 'var(--text-tertiary)' }">
            <span>推荐：</span>
            <span
              v-for="q in suggestedQuestions"
              :key="q"
              class="px-2 py-1 rounded-md cursor-pointer hover:opacity-80"
              :style="{ background: 'var(--bg-tertiary)' }"
              @click="inputText = q"
            >
              {{ q }}
            </span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, nextTick } from 'vue'
import { Upload, Connection, Promotion, MagicStick, Files, User, Link, Document } from '@element-plus/icons-vue'

const searchMode = ref('hybrid')
const inputText = ref('')
const loading = ref(false)
const messagesRef = ref(null)
const activeSource = ref('全部')

const kbStats = { docs: 1247, chunks: 28456 }

const sources = [
  { name: '全部', count: 1247, icon: 'Files' },
  { name: 'LangChain 文档', count: 326, icon: 'Document' },
  { name: 'PyTorch 教程', count: 198, icon: 'Cpu' },
  { name: 'Transformer 论文', count: 89, icon: 'Reading' },
  { name: '我的笔记', count: 45, icon: 'EditPen' },
  { name: '实战项目', count: 67, icon: 'FolderOpened' }
]

const suggestedQuestions = [
  '什么是 ReAct Agent？',
  'RAG 和微调的区别？',
  'MCP 协议是什么？',
  'LangChain 核心组件'
]

const messages = ref([
  {
    id: 1,
    role: 'assistant',
    content: '你好！我是 NeuralPath 知识库助手。\n\n我已经索引了 1,247 个高质量文档，包含 LangChain、PyTorch、Transformer 论文等。\n\n你可以通过自然语言提问，我会基于 RAG 检索最相关的知识块给出答案，并标注引用来源。'
  },
  {
    id: 2,
    role: 'user',
    content: '什么是 RAG？它和普通的 Prompt 有什么区别？'
  },
  {
    id: 3,
    role: 'assistant',
    content: `RAG（Retrieval-Augmented Generation，检索增强生成）是一种将外部知识检索与 LLM 生成结合的技术。

核心思想：让 LLM 在回答问题前，先从知识库中检索相关文档，然后基于检索结果生成答案。

RAG vs 普通 Prompt 的关键区别：

1. 知识时效性
   • 普通 Prompt：依赖模型训练数据，无法获取最新信息
   • RAG：实时检索外部知识库，可包含最新文档

2. 领域专业性
   • 普通 Prompt：通用知识，难以处理垂直领域
   • RAG：可接入企业私有数据，回答专业问题

3. 可信度
   • 普通 Prompt：可能产生幻觉（Hallucination）
   • RAG：答案有据可查，可标注引用来源

4. 成本
   • 普通 Prompt：Token 消耗稳定
   • RAG：检索 + 生成，Token 成本略高但效果更好

典型 RAG 流程：用户提问 → Embedding → 向量检索 → Top-K 文档 → Prompt 拼接 → LLM 生成 → 返回答案 + 来源`,
    sources: [
      { title: 'RAG 综述：从 Naive 到 Advanced.pdf', score: 0.95 },
      { title: 'LangChain RAG 官方文档.md', score: 0.89 },
      { title: '我的笔记：企业级 RAG 实践.md', score: 0.82 }
    ]
  }
])

async function sendMessage() {
  if (!inputText.value.trim() || loading.value) return

  const userMsg = {
    id: Date.now(),
    role: 'user',
    content: inputText.value
  }
  messages.value.push(userMsg)
  const question = inputText.value
  inputText.value = ''

  const assistantMsg = {
    id: Date.now() + 1,
    role: 'assistant',
    content: '',
    thinking: true
  }
  messages.value.push(assistantMsg)
  loading.value = true

  await nextTick()
  scrollToBottom()

  // Simulate streaming response
  const response = `根据知识库检索，关于"${question}"的最佳答案是：

RAG 通过引入外部知识源，显著提升了 LLM 在专业领域的准确性和可信度。核心组件包括：

• Embedding 模型：将文本转为向量表示
• 向量数据库：高效存储和检索（如 ChromaDB、Milvus）
• 检索器：基于相似度找到 Top-K 相关文档
• 生成器：基于 Prompt 模板合成最终答案

进阶技巧：
1. 混合检索（向量 + 关键词）提升召回率
2. ReRank 模型重排序提升精度
3. Query 改写处理模糊问题
4. 元数据过滤缩小检索范围`

  let displayed = ''
  for (let i = 0; i < response.length; i += 3) {
    await new Promise(r => setTimeout(r, 20))
    displayed = response.slice(0, i + 3)
    const idx = messages.value.findIndex(m => m.id === assistantMsg.id)
    if (idx > -1) {
      messages.value[idx] = {
        ...messages.value[idx],
        content: displayed,
        thinking: i < response.length - 3
      }
    }
    scrollToBottom()
  }

  // Finalize
  const idx = messages.value.findIndex(m => m.id === assistantMsg.id)
  if (idx > -1) {
    messages.value[idx] = {
      ...messages.value[idx],
      content: response,
      thinking: false,
      sources: [
        { title: 'Advanced RAG Techniques.md', score: 0.93 },
        { title: 'LlamaIndex 官方文档.pdf', score: 0.87 },
        { title: '我的笔记：RAG 调优实战.md', score: 0.81 }
      ]
    }
  }
  loading.value = false
  scrollToBottom()
}

function scrollToBottom() {
  nextTick(() => {
    if (messagesRef.value) {
      messagesRef.value.scrollTop = messagesRef.value.scrollHeight
    }
  })
}
</script>
