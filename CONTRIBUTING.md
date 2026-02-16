# 贡献指南 (Contributing Guide)

感谢你对 Berry Bury Berry 工具站的关注！欢迎通过 Issue 和 Pull Request 参与贡献。

## 快速开始

```bash
# 克隆仓库
git clone https://github.com/cdg18703860154-lang/Berry-Bury-Berry.git
cd Berry-Bury-Berry

# 安装依赖
pnpm install

# 启动开发服务器
pnpm dev

# 代码检查
pnpm lint
pnpm format:check

# 生产构建
pnpm build
```

## 如何新增一个计算工具

### 1. 创建路由页面

在 `src/app/[locale]/(landing)/tools/bbb/` 下新建目录：

```
src/app/[locale]/(landing)/tools/bbb/your-tool/
└── page.tsx          # 服务端页面（metadata + 布局）
```

### 2. 创建客户端组件

在 `src/shared/blocks/bbb/` 下新建目录：

```
src/shared/blocks/bbb/your-tool/
├── index.tsx         # 'use client' 主组件
└── types.ts          # 类型定义（可选）
```

### 3. 添加翻译

在以下文件中添加对应的翻译键：

- `src/config/locale/messages/en/bbb.json`
- `src/config/locale/messages/zh/bbb.json`

### 4. 添加游戏数据

如需游戏数据，放置在：

- `game-data/your-data.json` — 原始数据
- `src/data/bbb/your-data.json` — 应用引用数据

### 5. 更新站点地图

在 `src/app/sitemap.ts` 的 `staticPages` 数组中添加新路由。

### 命名规则

- 文件/目录：`kebab-case`（如 `upgrade-calculator`）
- 组件：`PascalCase`（如 `UpgradeCalculator`）
- 函数/变量：`camelCase`
- 常量：`UPPER_SNAKE_CASE`
- 类型/接口：`PascalCase`

### 输入校验

- 使用 Zod 进行运行时数据验证
- 所有用户输入必须有合理的默认值和边界检查
- 数值输入需指定最小值、最大值

## 提交规范

使用 [Conventional Commits](https://www.conventionalcommits.org/) 格式：

```
<type>(<scope>): <description>

[optional body]
```

### 类型

| 类型 | 说明 |
|------|------|
| `feat` | 新功能 |
| `fix` | Bug 修复 |
| `docs` | 文档更新 |
| `style` | 代码格式（不影响逻辑） |
| `refactor` | 重构 |
| `perf` | 性能优化 |
| `test` | 测试 |
| `chore` | 构建/工具变更 |
| `data` | 游戏数据更新 |

### 示例

```
feat(calculator): add rewind planner tool
fix(wiki): correct radio puzzle frequency display
data(berries): update berry values for v1.2 patch
docs: update README with new tool list
```

## 分支策略

- `main` — 稳定分支，直接部署
- `feature/*` — 新功能开发
- `fix/*` — Bug 修复
- `data/*` — 游戏数据更新

### 工作流程

1. 从 `main` 创建功能分支
2. 开发并本地验证
3. 提交 Pull Request 到 `main`
4. 通过 CI 检查后合并

## 本地验证

提交前请确保以下命令通过：

```bash
pnpm lint          # ESLint 检查
pnpm format:check  # Prettier 格式检查
pnpm build         # 生产构建
```

## 问题反馈

- Bug 报告：使用 [Bug Report 模板](.github/ISSUE_TEMPLATE/bug_report.md)
- 功能建议：使用 [Feature Request 模板](.github/ISSUE_TEMPLATE/feature_request.md)
- 数据纠错：直接提交 PR 并说明数据来源
