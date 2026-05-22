# 🏮 华节志 — 中华传统节日文化百科 App

> 一款基于鸿蒙OS（HarmonyOS）的中华传统节日文化科普应用，集节日百科、节气日历、AI智能问答、诗词生成于一体。

---

## 📱 项目简介

**华节志**是一款运行在华为鸿蒙系统上的移动端应用，旨在通过数字化方式传承和弘扬中华优秀传统文化。用户可以浏览13个传统节日和24个节气的起源、习俗、食物、文化意义，并通过内置的 AI 助手"立节"进行深度文化问答。

---

## ✨ 功能特性

### 🏠 首页（节日大厅）
- **轮播 Banner**：自动播放即将到来的5个节日/节气，附带动态 emoji 动画
- **倒计时显示**：实时计算距离每个节日还有几天
- **分类筛选**：全部 / 传统节日 / 节气 / 我的收藏
- **搜索功能**：支持按节日名称、习俗、食物关键词搜索
- **收藏系统**：使用 AppStorage 持久化存储，跨页面同步收藏状态
- **今日提示**：顶部栏动态显示"今天是X节"或"距XXX还有N天"

### 📖 详情页
- 展示节日的起源、传统习俗、传统食物、文化意义
- 同类节日推荐（相同分类的节日横向推荐）
- **AI 诗词生成**：点击按钮，调用后端 AI 生成以该节日为主题的七言绝句
- 快速跳转到 AI 问答页

### 💬 AI 问答页（节日文化助手"立节"）
- 与 AI 助手进行多轮对话，支持上下文连续对话
- 快捷问题按钮（节日起源、习俗、食物、相关诗词等）
- 进入时自动展示当前节日的完整介绍
- 消息历史记录（通过后端 MySQL 持久化）

---

## 🗂️ 项目结构

```
HuaJieZhi/
├── entry/                          # HarmonyOS 前端主模块
│   └── src/main/ets/
│       ├── pages/
│       │   ├── Index.ets           # 首页（节日列表 + 搜索 + 收藏）
│       │   ├── DetailPage.ets      # 节日详情页 + AI诗词生成
│       │   └── ChatPage.ets        # AI智能问答聊天页
│       └── entryability/
│           └── EntryAbility.ets    # 应用入口
├── AppScope/                        # 全局资源配置
├── backend/                         # SpringBoot 后端
│   ├── src/main/java/com/festival/
│   │   ├── controller/             # REST API 控制器
│   │   ├── service/                # 业务逻辑（含 DeepSeek 调用）
│   │   ├── entity/                 # 数据实体类
│   │   └── mapper/                 # MyBatis 数据访问层
│   ├── src/main/resources/
│   │   ├── mapper/                 # MyBatis XML 映射文件
│   │   ├── init.sql                # 数据库初始化脚本
│   │   └── application.yml.example # 配置文件模板（需重命名并填写密钥）
│   └── pom.xml
├── .gitignore
└── README.md
```

---

## 🛠️ 技术栈

### 前端（HarmonyOS）
| 技术 | 说明 |
|------|------|
| **ArkTS** | 鸿蒙官方开发语言，基于 TypeScript |
| **ArkUI** | 声明式 UI 框架，类似 SwiftUI 风格 |
| **@State / @StorageLink** | 状态管理，实现跨页面收藏持久化 |
| **@ohos.router** | 页面路由与参数传递 |
| **@ohos.net.http** | HTTP 网络请求，调用后端 AI 接口 |
| **Swiper 组件** | 自动轮播 Banner |
| **LinearGradient** | 渐变色 Banner（按季节/分类动态变色） |

### 后端（SpringBoot）
| 技术 | 说明 |
|------|------|
| **SpringBoot 3.2** | Java 后端框架 |
| **Spring WebFlux** | 响应式 HTTP 客户端，调用 DeepSeek API |
| **MyBatis** | ORM 框架，操作 MySQL 数据库 |
| **MySQL** | 存储节日数据和聊天历史记录 |
| **Lombok** | 简化 Java 实体类代码 |
| **DeepSeek API** | AI 大语言模型，提供文化问答和诗词生成 |

### API 设计
| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/festivals` | GET | 获取所有节日列表 |
| `/api/festivals/{id}` | GET | 获取节日详情 |
| `/api/festivals/search?keyword=` | GET | 搜索节日 |
| `/api/agent/chat` | POST | AI 对话接口（含上下文记忆） |

---

## 🚀 本地运行

### 前端运行
1. 安装 **DevEco Studio**（华为鸿蒙开发工具）
2. 用 DevEco Studio 打开本项目根目录
3. 连接鸿蒙手机或启动模拟器
4. 点击运行

### 后端运行
1. 安装 **JDK 17** 和 **MySQL 8.0**
2. 执行数据库初始化脚本：
   ```sql
   mysql -u root -p < backend/src/main/resources/init.sql
   ```
3. 复制配置文件模板：
   ```bash
   cp backend/src/main/resources/application.yml.example \
      backend/src/main/resources/application.yml
   ```
4. 编辑 `application.yml`，填写数据库密码和 DeepSeek API Key
5. 启动后端：
   ```bash
   cd backend
   mvn spring-boot:run
   ```
6. 后端默认运行在 `http://localhost:8080`

> ⚠️ **注意**：`application.yml` 已加入 `.gitignore`，请勿提交含真实密钥的配置文件。

---

## 📊 数据说明

应用内置了 **37 个节日与节气** 的完整数据：
- 13 个传统节日：春节、元宵节、龙抬头、清明节、端午节、七夕节、中元节、中秋节、重阳节等
- 24 个节气：立春、雨水、惊蛰……大寒

每条数据包含：名称、农历日期、公历日期、起源故事、传统习俗、传统食物、文化意义。

---

## 🎯 设计亮点

- **动态渐变色**：Banner 颜色根据节日类型（传统节日为暗红色，节气按春夏秋冬变色）自动切换
- **emoji 浮动动画**：首页 Banner 中的 emoji 图标持续上下浮动
- **实时倒计时**：自动计算跨年的节日倒计时，今天的节日特别标注"🎉 今天！"
- **AI 上下文记忆**：聊天历史记录到 MySQL，同一 sessionId 内 AI 可记住前面的对话

---

## 👨‍💻 开发环境

- DevEco Studio 5.x（鸿蒙前端）
- IntelliJ IDEA（后端）
- HarmonyOS SDK API 12+
- Java 17 / SpringBoot 3.2.0
- MySQL 8.0

---

## 📄 许可证

本项目为课程作业/个人学习项目，仅供学习交流使用。
