# NeuralPath · AI 全栈学习路线平台

> 从 0 到 AI 全栈工程师的成长平台 · Awwwards 级别 UI · RAG / Agent / Vibe Coding 全链路

[![Vue3](https://img.shields.io/badge/Vue-3.4-42b883)](https://vuejs.org/)
[![Element Plus](https://img.shields.io/badge/Element_Plus-2.7-409eff)](https://element-plus.org/)
[![Tailwind](https://img.shields.io/badge/Tailwind-3.4-38bdf8)](https://tailwindcss.com/)
[![Vite](https://img.shields.io/badge/Vite-5.2-646cff)](https://vitejs.dev/)

## 项目简介

**NeuralPath** 是一个面向 AI 时代学习者的一站式成长平台，提供从 Python 基础到 AI Agent 工程师的完整学习路径，配合 RAG 知识库、Agent 陪练、Vibe Coding 工作台等 AI 原生能力。

## 核心特性

- 🎨 **Awwwards 级别 UI**：深空蓝 + 紫罗兰渐变主题，深/浅双模式无缝切换，毛玻璃 + 浮动光晕
- 🧠 **RAG 知识库**：基于 LangChain + 向量数据库的语义检索，引用溯源
- 🤖 **Agent 陪练**：4 类 AI 导师（架构师/Python/前端/面试官），1v1 答疑 + 出题 + 代码审查
- ✨ **Vibe Coding**：自然语言描述需求，AI 自动生成完整可运行项目
- 📚 **5 阶段学习路线**：180 天系统化路径 + 23 个里程碑 + 实时进度跟踪
- 💼 **接单广场**：用技能变现，1,247 个项目在线
- 👥 **学习社区**：1.2 万学习者交流，每周学习之星
- 🏆 **个人中心**：技能树 + 成就徽章 + 贡献热力图

## 技术栈

| 层级 | 技术 |
|------|------|
| 前端框架 | Vue 3.4 + Composition API + `<script setup>` |
| 路由 | Vue Router 4 (Hash 模式) |
| 状态管理 | Pinia 2 |
| UI 组件 | Element Plus 2.7 + Tailwind CSS 3.4 |
| 图表 | ECharts 5 + vue-echarts |
| 构建工具 | Vite 5 |
| 包管理 | npm |

## 快速开始

```bash
# 1. 安装依赖
cd frontend
npm install

# 2. 启动开发服务器
npm run dev
# → http://localhost:5173/

# 3. 构建生产版本
npm run build
# → dist/

# 4. 预览构建产物
npm run preview
```

## 项目结构

```
ai-learning-platform/
├── frontend/                  # 前端工程
│   ├── src/
│   │   ├── views/            # 9 个页面
│   │   │   ├── Layout.vue    # 主布局（侧边栏+顶部导航）
│   │   │   ├── Home.vue      # 首页（Hero + 4 模式 + 推荐路径 + 数据看板）
│   │   │   ├── LearningPath.vue  # 学习路线（5 阶段时间轴）
│   │   │   ├── KnowledgeBase.vue # RAG 知识库（流式对话 + 引用源）
│   │   │   ├── Agent.vue     # Agent 陪练（多 Agent 切换 + 能力雷达）
│   │   │   ├── VibeCoding.vue # Vibe Coding（3 栏 IDE）
│   │   │   ├── Community.vue  # 社区（Feed + 热门话题 + 排行榜）
│   │   │   ├── Freelance.vue  # 接单广场（项目卡片）
│   │   │   ├── Profile.vue   # 个人中心（技能树 + 徽章 + 热力图）
│   │   │   └── Login.vue     # 登录
│   │   ├── stores/           # Pinia stores
│   │   ├── router/           # 路由
│   │   └── styles/           # 全局样式（CSS Variables + 主题）
│   ├── vite.config.js
│   ├── tailwind.config.js
│   └── package.json
├── backend/                  # 后端工程（SpringBoot 3，TODO）
└── docs/
    └── init.sql             # MySQL 数据库初始化脚本
```

## 页面预览

| 页面 | 路由 | 功能 |
|------|------|------|
| 首页 | `/` | Hero 动效 + 4 学习模式 + 推荐路径 + 数据可视化 |
| 学习路线 | `/learning-path` | 5 阶段时间轴 + 里程碑 + XP 系统 |
| RAG 知识库 | `/knowledge` | 知识源管理 + 流式对话 + 引用溯源 |
| Agent 陪练 | `/agent` | 多 Agent 切换 + 4 模式（提问/出题/审查/面试）|
| Vibe Coding | `/vibe` | 3 栏工作台（Prompt + 文件树 + 预览/终端）|
| 社区 | `/community` | Feed 流 + 热门话题 + 学习之星 |
| 接单 | `/freelance` | 项目卡片 + 竞标 + 评分 |
| 个人中心 | `/profile` | 技能树 + 徽章 + 贡献热力图 |
| 登录 | `/login` | 多方式登录 |

## 设计规范

### 主题色
- **Primary**: `#6366f1` (Indigo-500)
- **Accent**: `#8b5cf6` (Violet-500)
- **Highlight**: `#ec4899` (Pink-500)
- **Success**: `#22c55e` (Green-500)

### 渐变
- 主渐变: `linear-gradient(135deg, #6366f1, #8b5cf6, #a78bfa)`
- 强调渐变: `linear-gradient(135deg, #6366f1, #8b5cf6, #ec4899)`

### 动效
- **Float**: 6s ease-in-out infinite
- **Glow**: 2s ease-in-out infinite alternate
- **Shimmer**: 1.8s linear infinite (skeleton)
- **Fade-up**: 0.6s ease-out
- **Gradient-x**: 8s ease infinite (主按钮背景)

## License

MIT © 肖杨

---

# NeuralPath · AI Full-Stack Learning Platform

> Growth platform from 0 to AI full-stack engineer · Awwwards-grade UI · RAG / Agent / Vibe Coding full chain

## Introduction

**NeuralPath** is an one-stop growth platform for AI-era learners, providing a complete learning path from Python basics to AI Agent engineer, with AI-native capabilities including RAG knowledge base, Agent tutor, and Vibe Coding workbench.

## Core Features

- 🎨 **Awwwards-grade UI**: Deep space blue + violet gradient theme, seamless dark/light mode toggle, glassmorphism + floating ambient orbs
- 🧠 **RAG Knowledge Base**: LangChain + vector database semantic search with citation tracking
- 🤖 **Agent Tutor**: 4 AI mentors (Architect/Python/Frontend/Interviewer), 1-on-1 Q&A + quiz generation + code review
- ✨ **Vibe Coding**: Describe requirements in natural language, AI auto-generates complete runnable projects
- 📚 **5-Stage Learning Path**: 180-day systematic path + 23 milestones + real-time progress tracking
- 💼 **Freelance Marketplace**: Monetize your skills, 1,247 projects online
- 👥 **Learning Community**: 12K learners community, weekly star learners
- 🏆 **Profile Center**: Skill tree + achievement badges + contribution heatmap

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend Framework | Vue 3.4 + Composition API + `<script setup>` |
| Router | Vue Router 4 (Hash mode) |
| State Management | Pinia 2 |
| UI Library | Element Plus 2.7 + Tailwind CSS 3.4 |
| Charts | ECharts 5 + vue-echarts |
| Build Tool | Vite 5 |
| Package Manager | npm |

## Quick Start

```bash
# 1. Install dependencies
cd frontend
npm install

# 2. Start dev server
npm run dev
# → http://localhost:5173/

# 3. Build for production
npm run build
# → dist/

# 4. Preview production build
npm run preview
```

## Project Structure

```
ai-learning-platform/
├── frontend/                  # Frontend project
│   ├── src/
│   │   ├── views/            # 9 pages
│   │   ├── stores/           # Pinia stores
│   │   ├── router/           # Router
│   │   └── styles/           # Global styles (CSS Variables + themes)
│   ├── vite.config.js
│   ├── tailwind.config.js
│   └── package.json
├── backend/                  # Backend (SpringBoot 3, TODO)
└── docs/
    └── init.sql             # MySQL database init script
```

## Pages Overview

| Page | Route | Features |
|------|-------|----------|
| Home | `/` | Hero animation + 4 learning modes + recommended paths + data viz |
| Learning Path | `/learning-path` | 5-stage timeline + milestones + XP system |
| RAG Knowledge | `/knowledge` | Knowledge source mgmt + streaming chat + citation tracking |
| Agent Tutor | `/agent` | Multi-agent switch + 4 modes (Q&A/quiz/review/interview) |
| Vibe Coding | `/vibe` | 3-pane workbench (Prompt + File tree + Preview/Terminal) |
| Community | `/community` | Feed stream + hot topics + top learners |
| Freelance | `/freelance` | Project cards + bidding + ratings |
| Profile | `/profile` | Skill tree + badges + contribution heatmap |
| Login | `/login` | Multi-method login |

## License

MIT © 肖杨 (Xiao Yang)
