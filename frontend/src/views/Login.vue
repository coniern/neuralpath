<template>
  <div class="min-h-screen flex items-center justify-center p-6 relative">
    <!-- Background -->
    <div class="absolute inset-0 overflow-hidden pointer-events-none">
      <div class="absolute -top-20 -left-20 w-96 h-96 rounded-full blur-3xl opacity-30 animate-float"
           style="background: radial-gradient(circle, #6366f1, transparent)"></div>
      <div class="absolute bottom-0 right-0 w-96 h-96 rounded-full blur-3xl opacity-30 animate-float"
           style="background: radial-gradient(circle, #ec4899, transparent); animation-delay: -2s"></div>
    </div>

    <div class="glass-strong rounded-3xl p-10 w-full max-w-md relative z-10">
      <!-- Logo -->
      <div class="text-center mb-8">
        <div class="w-16 h-16 mx-auto rounded-2xl gradient-bg flex items-center justify-center text-white font-bold text-3xl shadow-2xl mb-4">
          N
        </div>
        <h1 class="text-3xl font-display font-bold gradient-text mb-2">NeuralPath</h1>
        <p class="text-sm" :style="{ color: 'var(--text-secondary)' }">登录开启你的 AI 全栈之旅</p>
      </div>

      <!-- Tabs -->
      <div class="flex gap-2 p-1 rounded-xl mb-6" :style="{ background: 'var(--bg-tertiary)' }">
        <button
          v-for="t in ['密码', '验证码']"
          :key="t"
          :class="['flex-1 py-2 rounded-lg text-sm font-medium transition-all', activeTab === t ? 'gradient-bg text-white' : '']"
          :style="activeTab !== t ? { color: 'var(--text-secondary)' } : {}"
          @click="activeTab = t"
        >
          {{ t }}登录
        </button>
      </div>

      <!-- Form -->
      <el-form>
        <el-form-item>
          <el-input v-model="email" placeholder="邮箱 / 手机号" :prefix-icon="User" size="large" class="!rounded-xl" />
        </el-form-item>
        <el-form-item>
          <el-input v-model="password" type="password" placeholder="密码" :prefix-icon="Lock" size="large" show-password class="!rounded-xl" />
        </el-form-item>

        <div class="flex items-center justify-between text-sm mb-6">
          <el-checkbox v-model="remember">7 天免登录</el-checkbox>
          <a class="gradient-text font-medium cursor-pointer">忘记密码？</a>
        </div>

        <el-button type="primary" size="large" class="!w-full !rounded-xl !text-base" @click="handleLogin">
          登 录
        </el-button>

        <div class="flex items-center gap-3 my-6">
          <div class="flex-1 h-px" :style="{ background: 'var(--border-color)' }"></div>
          <span class="text-xs" :style="{ color: 'var(--text-tertiary)' }">其他方式</span>
          <div class="flex-1 h-px" :style="{ background: 'var(--border-color)' }"></div>
        </div>

        <div class="grid grid-cols-3 gap-3">
          <button
            v-for="s in socialLogins"
            :key="s.label"
            class="flex flex-col items-center gap-1.5 py-3 rounded-xl transition-all hover:scale-105"
            :style="{ background: 'var(--bg-tertiary)' }"
          >
            <span class="text-2xl">{{ s.icon }}</span>
            <span class="text-xs" :style="{ color: 'var(--text-secondary)' }">{{ s.label }}</span>
          </button>
        </div>

        <div class="text-center text-sm mt-6" :style="{ color: 'var(--text-secondary)' }">
          还没有账号？<a class="gradient-text font-semibold cursor-pointer">立即注册</a>
        </div>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { User, Lock } from '@element-plus/icons-vue'

const router = useRouter()
const activeTab = ref('密码')
const email = ref('demo@neuralpath.ai')
const password = ref('demo123456')
const remember = ref(true)

const socialLogins = [
  { label: '微信', icon: '💬' },
  { label: 'GitHub', icon: '🐙' },
  { label: 'Google', icon: '🔍' }
]

function handleLogin() {
  router.push('/')
}
</script>
