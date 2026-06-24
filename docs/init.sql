-- ============================================================
-- AI全栈学习路线平台 - MySQL 数据库初始化脚本
-- 版本: 1.0.0 | 2026-06-24
-- ============================================================

CREATE DATABASE IF NOT EXISTS ai_learning DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ai_learning;

-- ============================================================
-- 用户体系
-- ============================================================
CREATE TABLE `user` (
  `id`           BIGINT       NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username`     VARCHAR(64)  NOT NULL COMMENT '用户名',
  `email`        VARCHAR(128) NOT NULL COMMENT '邮箱',
  `password`     VARCHAR(256) NOT NULL COMMENT '密码(BCrypt)',
  `avatar`       VARCHAR(512)          COMMENT '头像URL',
  `nickname`     VARCHAR(64)           COMMENT '昵称',
  `bio`          VARCHAR(512)          COMMENT '个人简介',
  `level`        TINYINT      NOT NULL DEFAULT 1 COMMENT '等级 1-新手 2-进阶 3-专家',
  `role`         VARCHAR(32)  NOT NULL DEFAULT 'USER' COMMENT '角色 USER/ADMIN/VIP',
  `points`       INT          NOT NULL DEFAULT 0 COMMENT '学习积分',
  `theme`        VARCHAR(16)  NOT NULL DEFAULT 'dark' COMMENT '主题偏好 dark/light',
  `status`       TINYINT      NOT NULL DEFAULT 1 COMMENT '状态 0-禁用 1-正常',
  `created_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  UNIQUE KEY `uk_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ============================================================
-- 课程体系
-- ============================================================
CREATE TABLE `course` (
  `id`           BIGINT       NOT NULL AUTO_INCREMENT COMMENT '课程ID',
  `title`        VARCHAR(128) NOT NULL COMMENT '课程标题',
  `subtitle`     VARCHAR(256)          COMMENT '副标题',
  `cover`        VARCHAR(512)          COMMENT '封面图',
  `description`  TEXT                  COMMENT '课程描述',
  `category`     VARCHAR(64)  NOT NULL COMMENT '分类: AI/Python/Java/Vue/Agent/RAG/MCP',
  `tags`         JSON                  COMMENT '标签数组',
  `difficulty`   TINYINT      NOT NULL DEFAULT 1 COMMENT '难度 1-入门 2-初级 3-中级 4-高级',
  `duration`     INT          NOT NULL DEFAULT 0 COMMENT '预计时长(分钟)',
  `price`        DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '价格 0=免费',
  `is_hot`       TINYINT      NOT NULL DEFAULT 0 COMMENT '热门标记',
  `is_new`       TINYINT      NOT NULL DEFAULT 0 COMMENT '最新标记',
  `sort_order`   INT          NOT NULL DEFAULT 0 COMMENT '排序',
  `view_count`   INT          NOT NULL DEFAULT 0 COMMENT '浏览量',
  `enroll_count` INT          NOT NULL DEFAULT 0 COMMENT '报名人数',
  `status`       TINYINT      NOT NULL DEFAULT 1 COMMENT '0-下线 1-上线',
  `created_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_category` (`category`),
  KEY `idx_difficulty` (`difficulty`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- 课程章节
CREATE TABLE `course_chapter` (
  `id`         BIGINT      NOT NULL AUTO_INCREMENT,
  `course_id`  BIGINT      NOT NULL,
  `title`      VARCHAR(128) NOT NULL,
  `sort_order` INT         NOT NULL DEFAULT 0,
  `created_at` DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_course_id` (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程章节表';

-- 课程小节
CREATE TABLE `course_lesson` (
  `id`          BIGINT      NOT NULL AUTO_INCREMENT,
  `chapter_id`  BIGINT      NOT NULL,
  `course_id`   BIGINT      NOT NULL,
  `title`       VARCHAR(128) NOT NULL,
  `content`     LONGTEXT              COMMENT 'Markdown内容',
  `video_url`   VARCHAR(512)          COMMENT '视频URL',
  `duration`    INT         NOT NULL DEFAULT 0 COMMENT '时长(秒)',
  `is_free`     TINYINT     NOT NULL DEFAULT 0,
  `sort_order`  INT         NOT NULL DEFAULT 0,
  `created_at`  DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_chapter_id` (`chapter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程小节表';

-- ============================================================
-- 学习路线
-- ============================================================
CREATE TABLE `learning_roadmap` (
  `id`           BIGINT       NOT NULL AUTO_INCREMENT,
  `user_id`      BIGINT       NOT NULL COMMENT '所属用户(0=系统预设)',
  `title`        VARCHAR(128) NOT NULL,
  `goal`         VARCHAR(256)          COMMENT '学习目标',
  `duration_days` INT         NOT NULL DEFAULT 30 COMMENT '路线天数',
  `plan_type`    VARCHAR(16)  NOT NULL DEFAULT 'AI' COMMENT 'AI/MANUAL',
  `content`      JSON                  COMMENT '路线详情JSON',
  `ai_analysis`  TEXT                  COMMENT 'AI分析报告',
  `status`       TINYINT      NOT NULL DEFAULT 1,
  `created_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学习路线表';

-- 学习路线-每日任务
CREATE TABLE `roadmap_task` (
  `id`          BIGINT      NOT NULL AUTO_INCREMENT,
  `roadmap_id`  BIGINT      NOT NULL,
  `user_id`     BIGINT      NOT NULL,
  `day_num`     INT         NOT NULL COMMENT '第几天',
  `title`       VARCHAR(128) NOT NULL,
  `description` TEXT,
  `task_type`   VARCHAR(32) NOT NULL DEFAULT 'STUDY' COMMENT 'STUDY/PRACTICE/PROJECT',
  `content`     JSON                 COMMENT '任务详情',
  `is_done`     TINYINT     NOT NULL DEFAULT 0,
  `done_at`     DATETIME,
  `ai_feedback` TEXT                 COMMENT 'AI批改反馈',
  `created_at`  DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_roadmap_day` (`roadmap_id`, `day_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='路线每日任务表';

-- ============================================================
-- 学习进度
-- ============================================================
CREATE TABLE `user_progress` (
  `id`           BIGINT   NOT NULL AUTO_INCREMENT,
  `user_id`      BIGINT   NOT NULL,
  `course_id`    BIGINT   NOT NULL,
  `lesson_id`    BIGINT   NOT NULL,
  `progress`     TINYINT  NOT NULL DEFAULT 0 COMMENT '0-未开始 1-进行中 2-完成',
  `duration`     INT      NOT NULL DEFAULT 0 COMMENT '学习时长(秒)',
  `last_pos`     INT      NOT NULL DEFAULT 0 COMMENT '视频最后位置(秒)',
  `created_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_lesson` (`user_id`, `lesson_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学习进度表';

-- 用户报名课程
CREATE TABLE `user_enrollment` (
  `id`          BIGINT   NOT NULL AUTO_INCREMENT,
  `user_id`     BIGINT   NOT NULL,
  `course_id`   BIGINT   NOT NULL,
  `pay_amount`  DECIMAL(10,2) NOT NULL DEFAULT 0,
  `status`      TINYINT  NOT NULL DEFAULT 1,
  `enrolled_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_course` (`user_id`, `course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户报名表';

-- ============================================================
-- 知识库 RAG
-- ============================================================
CREATE TABLE `knowledge_doc` (
  `id`           BIGINT       NOT NULL AUTO_INCREMENT,
  `user_id`      BIGINT       NOT NULL DEFAULT 0 COMMENT '0=公共知识库',
  `title`        VARCHAR(256) NOT NULL,
  `source`       VARCHAR(512)          COMMENT '来源URL',
  `source_type`  VARCHAR(32)  NOT NULL DEFAULT 'WEB' COMMENT 'WEB/PDF/DOC/CODE/VIDEO',
  `category`     VARCHAR(64)           COMMENT '分类',
  `tags`         JSON,
  `content`      LONGTEXT              COMMENT '原始内容',
  `summary`      TEXT                  COMMENT 'AI摘要',
  `chunk_count`  INT          NOT NULL DEFAULT 0 COMMENT '切片数量',
  `vector_ids`   JSON                  COMMENT '向量库ID列表',
  `status`       TINYINT      NOT NULL DEFAULT 1 COMMENT '0-处理中 1-完成 2-失败',
  `file_size`    BIGINT       NOT NULL DEFAULT 0,
  `created_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='知识库文档表';

-- 文档切片
CREATE TABLE `knowledge_chunk` (
  `id`          BIGINT     NOT NULL AUTO_INCREMENT,
  `doc_id`      BIGINT     NOT NULL,
  `chunk_index` INT        NOT NULL,
  `content`     TEXT       NOT NULL,
  `vector_id`   VARCHAR(64)         COMMENT '向量库中的ID',
  `token_count` INT        NOT NULL DEFAULT 0,
  `created_at`  DATETIME   NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_doc_id` (`doc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='文档切片表';

-- AI问答记录
CREATE TABLE `qa_record` (
  `id`           BIGINT   NOT NULL AUTO_INCREMENT,
  `user_id`      BIGINT   NOT NULL,
  `session_id`   VARCHAR(64) NOT NULL COMMENT '会话ID',
  `question`     TEXT     NOT NULL,
  `answer`       LONGTEXT NOT NULL,
  `sources`      JSON              COMMENT '引用来源列表',
  `model`        VARCHAR(64)       COMMENT '使用的模型',
  `token_used`   INT      NOT NULL DEFAULT 0,
  `rating`       TINYINT           COMMENT '用户评分1-5',
  `created_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_session` (`user_id`, `session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI问答记录表';

-- ============================================================
-- Vibe Coding 工作台
-- ============================================================
CREATE TABLE `vibe_project` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT,
  `user_id`     BIGINT       NOT NULL,
  `name`        VARCHAR(128) NOT NULL,
  `description` TEXT,
  `lang`        VARCHAR(32)  NOT NULL DEFAULT 'java' COMMENT '语言: java/python/vue/agent',
  `files`       JSON                  COMMENT '文件列表JSON',
  `prompt`      TEXT                  COMMENT '生成提示词',
  `ai_review`   TEXT                  COMMENT 'AI代码审查',
  `status`      TINYINT      NOT NULL DEFAULT 1,
  `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Vibe Coding项目表';

-- 代码快照
CREATE TABLE `code_snapshot` (
  `id`          BIGINT   NOT NULL AUTO_INCREMENT,
  `project_id`  BIGINT   NOT NULL,
  `user_id`     BIGINT   NOT NULL,
  `filename`    VARCHAR(256) NOT NULL,
  `content`     LONGTEXT NOT NULL,
  `lang`        VARCHAR(32),
  `version`     INT      NOT NULL DEFAULT 1,
  `created_at`  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='代码快照表';

-- ============================================================
-- 实战项目
-- ============================================================
CREATE TABLE `project_template` (
  `id`           BIGINT       NOT NULL AUTO_INCREMENT,
  `title`        VARCHAR(128) NOT NULL,
  `description`  TEXT,
  `difficulty`   TINYINT      NOT NULL DEFAULT 1,
  `tech_stack`   JSON                  COMMENT '技术栈列表',
  `steps`        JSON                  COMMENT '步骤列表',
  `cover`        VARCHAR(512),
  `demo_url`     VARCHAR(512),
  `sort_order`   INT          NOT NULL DEFAULT 0,
  `created_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='实战项目模板表';

-- 用户项目实例
CREATE TABLE `user_project` (
  `id`           BIGINT   NOT NULL AUTO_INCREMENT,
  `user_id`      BIGINT   NOT NULL,
  `template_id`  BIGINT   NOT NULL,
  `name`         VARCHAR(128),
  `current_step` INT      NOT NULL DEFAULT 0,
  `repo_url`     VARCHAR(512),
  `demo_url`     VARCHAR(512),
  `status`       TINYINT  NOT NULL DEFAULT 0 COMMENT '0-进行中 1-完成',
  `created_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户项目实例表';

-- ============================================================
-- 社区
-- ============================================================
CREATE TABLE `post` (
  `id`           BIGINT       NOT NULL AUTO_INCREMENT,
  `user_id`      BIGINT       NOT NULL,
  `title`        VARCHAR(256) NOT NULL,
  `content`      LONGTEXT     NOT NULL,
  `cover`        VARCHAR(512),
  `category`     VARCHAR(64),
  `tags`         JSON,
  `view_count`   INT          NOT NULL DEFAULT 0,
  `like_count`   INT          NOT NULL DEFAULT 0,
  `comment_count` INT         NOT NULL DEFAULT 0,
  `is_top`       TINYINT      NOT NULL DEFAULT 0,
  `ai_summary`   TEXT                  COMMENT 'AI自动摘要',
  `status`       TINYINT      NOT NULL DEFAULT 1,
  `created_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='社区帖子表';

CREATE TABLE `comment` (
  `id`         BIGINT   NOT NULL AUTO_INCREMENT,
  `post_id`    BIGINT   NOT NULL,
  `user_id`    BIGINT   NOT NULL,
  `parent_id`  BIGINT   NOT NULL DEFAULT 0 COMMENT '父评论ID',
  `content`    TEXT     NOT NULL,
  `like_count` INT      NOT NULL DEFAULT 0,
  `status`     TINYINT  NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评论表';

-- ============================================================
-- 接单模块
-- ============================================================
CREATE TABLE `order_task` (
  `id`           BIGINT        NOT NULL AUTO_INCREMENT,
  `publisher_id` BIGINT        NOT NULL COMMENT '发布者',
  `title`        VARCHAR(256)  NOT NULL,
  `description`  TEXT,
  `tech_stack`   JSON,
  `budget_min`   DECIMAL(10,2),
  `budget_max`   DECIMAL(10,2),
  `deadline`     DATE,
  `status`       VARCHAR(32)   NOT NULL DEFAULT 'OPEN' COMMENT 'OPEN/IN_PROGRESS/DONE/CLOSED',
  `taker_id`     BIGINT                 COMMENT '接单者',
  `ai_eval`      TEXT                   COMMENT 'AI需求分析',
  `created_at`   DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='接单任务表';

-- ============================================================
-- 学习统计
-- ============================================================
CREATE TABLE `user_stats` (
  `id`               BIGINT   NOT NULL AUTO_INCREMENT,
  `user_id`          BIGINT   NOT NULL,
  `stat_date`        DATE     NOT NULL COMMENT '统计日期',
  `study_minutes`    INT      NOT NULL DEFAULT 0 COMMENT '学习分钟数',
  `lessons_done`     INT      NOT NULL DEFAULT 0,
  `tasks_done`       INT      NOT NULL DEFAULT 0,
  `qa_count`         INT      NOT NULL DEFAULT 0,
  `code_lines`       INT      NOT NULL DEFAULT 0,
  `points_earned`    INT      NOT NULL DEFAULT 0,
  `created_at`       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_date` (`user_id`, `stat_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户每日学习统计表';

-- 技能快照（雷达图数据）
CREATE TABLE `skill_snapshot` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT,
  `user_id`     BIGINT       NOT NULL,
  `snapshot_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `skills`      JSON         NOT NULL COMMENT '{"python":80,"java":65,...}',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技能快照表';

-- ============================================================
-- 系统配置
-- ============================================================
CREATE TABLE `sys_config` (
  `id`          INT          NOT NULL AUTO_INCREMENT,
  `config_key`  VARCHAR(128) NOT NULL,
  `config_value` TEXT        NOT NULL,
  `description` VARCHAR(256),
  `updated_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_key` (`config_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统配置表';

-- ============================================================
-- 初始数据
-- ============================================================
INSERT INTO `user` (`username`,`email`,`password`,`nickname`,`role`,`level`,`points`) VALUES
('admin','admin@ailearning.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iYqiSfFkGKNw3OZ/VN1yHTKy4A6m','管理员','ADMIN',3,9999),
('demo','demo@ailearning.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iYqiSfFkGKNw3OZ/VN1yHTKy4A6m','Demo用户','USER',2,520);

INSERT INTO `course` (`title`,`subtitle`,`category`,`difficulty`,`duration`,`price`,`is_hot`,`is_new`,`sort_order`) VALUES
('大模型应用开发全栈实战','LangChain + RAG + Agent 完整落地','AI',3,1200,0,1,1,1),
('Python AI工程师养成记','从零到生产环境的AI项目','Python',2,900,0,1,1,2),
('Vue3+TypeScript 现代前端','Element Plus + Pinia + Vite最新实践','Vue',2,720,0,1,0,3),
('Spring Boot 3 微服务架构','Security + MyBatis + Docker全链路','Java',3,1080,0,1,1,4),
('Vibe Coding自动化开发','自然语言驱动代码生成工作流','Agent',3,480,0,1,1,5),
('向量数据库与RAG工程','ChromaDB + Milvus + 生产级RAG','RAG',3,600,0,1,1,6),
('MCP协议深度实战','Model Context Protocol完整开发指南','MCP',4,360,0,0,1,7),
('提示词工程专家课','从ChatGPT到Claude最优实践','AI',1,300,0,1,0,8);

INSERT INTO `project_template` (`title`,`description`,`difficulty`,`tech_stack`,`cover`) VALUES
('智能简历解析系统','上传简历PDF → AI解析结构化数据 → 岗位匹配评分',2,'["Python","FastAPI","ChromaDB","Vue3"]',NULL),
('个人AI知识助手','本地知识库 + RAG问答 + 多轮对话',3,'["LangChain","ChromaDB","FastAPI","Vue3"]',NULL),
('自动化运营Bot','OpenClaw爬取数据 → AI分析 → 自动发帖',3,'["Python","OpenClaw","MCP","Agent"]',NULL),
('Vibe Coding工具集','自然语言生成代码 + 自动测试 + 部署',4,'["Spring Boot","Vue3","AI SDK"]',NULL);

INSERT INTO `sys_config` (`config_key`,`config_value`,`description`) VALUES
('ai_model','gpt-4o','默认AI模型'),
('rag_chunk_size','512','RAG切片大小'),
('rag_overlap','50','切片重叠'),
('max_context_tokens','4096','最大上下文Token'),
('vibe_max_files','20','Vibe单次生成最大文件数');
