import { createRouter, createWebHashHistory } from 'vue-router'

const routes = [
  {
    path: '/',
    component: () => import('@/views/Layout.vue'),
    children: [
      { path: '', name: 'home', component: () => import('@/views/Home.vue'), meta: { title: '首页' } },
      { path: '/learning-path', name: 'learning-path', component: () => import('@/views/LearningPath.vue'), meta: { title: '学习路线' } },
      { path: '/knowledge', name: 'knowledge', component: () => import('@/views/KnowledgeBase.vue'), meta: { title: 'RAG 知识库' } },
      { path: '/agent', name: 'agent', component: () => import('@/views/Agent.vue'), meta: { title: 'Agent 陪练' } },
      { path: '/vibe', name: 'vibe', component: () => import('@/views/VibeCoding.vue'), meta: { title: 'Vibe Coding' } },
      { path: '/community', name: 'community', component: () => import('@/views/Community.vue'), meta: { title: '社区' } },
      { path: '/freelance', name: 'freelance', component: () => import('@/views/Freelance.vue'), meta: { title: '接单广场' } },
      { path: '/profile', name: 'profile', component: () => import('@/views/Profile.vue'), meta: { title: '个人中心' } }
    ]
  },
  { path: '/login', name: 'login', component: () => import('@/views/Login.vue'), meta: { title: '登录' } }
]

const router = createRouter({
  history: createWebHashHistory(),
  routes,
  scrollBehavior() {
    return { top: 0 }
  }
})

router.afterEach((to) => {
  document.title = `${to.meta.title || 'NeuralPath'} · NeuralPath`
})

export default router
