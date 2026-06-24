# NeuralPath Backend (SpringBoot 3)

> 后端工程（规划中）· SpringBoot 3 + MyBatis-Plus + MySQL

## 规划接口

- `POST /api/auth/login` - 登录
- `GET /api/learning-paths` - 获取学习路径列表
- `GET /api/learning-paths/:id` - 获取学习路径详情
- `GET /api/knowledge/sources` - 知识源列表
- `POST /api/knowledge/search` - RAG 检索
- `GET /api/agents` - Agent 列表
- `POST /api/agents/:id/chat` - Agent 对话
- `POST /api/vibe/generate` - Vibe Coding 生成
- `GET /api/community/posts` - 社区帖子
- `GET /api/freelance/jobs` - 接单项目

## 数据库

参见 `../docs/init.sql`

## 启动

```bash
mvn spring-boot:run
```

环境变量：
- `DB_URL` - MySQL 连接
- `OPENAI_API_KEY` - LLM API
- `CHROMA_HOST` - 向量数据库
