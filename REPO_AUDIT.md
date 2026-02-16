# Berry Bury Berry 仓库审计报告

> 审计日期：2026-02-16
> 审计范围：完整代码仓库、依赖、数据文件、CI/CD、安全性

---

## 1. 技术栈概览

| 类别 | 技术 | 版本 |
|------|------|------|
| 框架 | Next.js (App Router + Turbopack) | 16.0.7 |
| UI 库 | React | 19 |
| 语言 | TypeScript (strict mode) | 5 |
| 样式 | Tailwind CSS | 4 |
| 包管理 | pnpm | — |
| 国际化 | next-intl | — |
| 主题 | next-themes | — |
| 文档系统 | fumadocs (MDX) | — |
| 图表 | Recharts | — |
| 动画 | Framer Motion | — |
| 表单 | React Hook Form + Zod | — |
| UI 组件 | Radix UI (shadcn/ui 风格) | — |

### 部署目标

- Cloudflare Pages（主要，已配置 `cf:preview` / `cf:deploy` / `cf:upload`）
- Vercel（兼容）
- Docker（已有 `docker-build.yaml`）

---

## 2. 功能模块审计

### 2.1 计算器工具（3 个）

| 计算器 | 路径 | 说明 |
|--------|------|------|
| Upgrade Calculator | `src/app/[locale]/(landing)/tools/` | 升级成本计算，基于 `upgrades.json` 数据 |
| Berry Optimizer | `src/shared/blocks/bbb/` | 浆果收益优化器 |
| Rewind Planner | `src/shared/lib/calculator/` | 回溯规划，基于 `rewind-costs.json` 数据 |

计算器核心逻辑位于 `src/shared/lib/calculator/` 目录，使用 TypeScript 类型定义于 `src/shared/types/game/`。

### 2.2 Wiki / 指南页面（11 个）

指南页面通过 `src/app/[locale]/(landing)/guides/page.tsx` 入口访问，翻译文件位于：
- `src/config/locale/messages/en/guides.json`
- `src/config/locale/messages/zh/guides.json`

支持中英双语。

### 2.3 数据文件

#### `game-data/` 目录（原始游戏数据）

| 文件 | 说明 |
|------|------|
| `berries.json` | 浆果数据 |
| `upgrades.json` | 升级数据 |
| `upgrades-full.json` | 完整升级数据 |
| `upgrades-complete.json` | 升级数据（含所有字段） |
| `rewind-costs.json` | 回溯成本数据 |
| `raw/` | 原始采集数据 |

#### `src/data/bbb/` 目录（应用层数据）

供组件和计算器直接引用的结构化数据，已配合 TypeScript 类型使用。

---

## 3. 代码质量审计

### 3.1 测试覆盖

**当前状态：无测试 — 这是最大的质量缺口。**

- 未发现任何测试文件（`*.test.ts`、`*.test.tsx`、`*.spec.ts`）
- 未配置测试框架（无 Vitest / Jest 配置）
- 未配置测试相关 CI 流水线
- `package.json` 中无 `test` 脚本

**风险评估：高**。计算器逻辑涉及数值计算，缺少测试容易引入回归 bug。

### 3.2 代码规范工具

| 工具 | 状态 | 说明 |
|------|------|------|
| ESLint | 已配置 | `pnpm lint` 可用 |
| Prettier | 已配置 | `pnpm format` / `pnpm format:check` 可用 |
| TypeScript strict | 已启用 | `tsconfig.json` 中 `strict: true` |

### 3.3 性能优化

已禁用的高开销组件（详见 `CLAUDE.md`）：
- `Particles` — 持续 canvas 渲染 + 全局鼠标追踪，已返回空 div
- `AnimatedGridPattern` — 50 个动画方块持续状态更新，已改为静态网格

已修复的性能问题（2026-02-13）：
- `Highlighter` — 移除 `document.body` ResizeObserver
- `VoidCountdown` — useMemo 缓存装饰元素
- `Header` — requestAnimationFrame 节流滚动事件
- setTimeout 清理 — 修复 3 个文件的内存泄漏

---

## 4. CI/CD 审计

### 现有流水线

| 文件 | 用途 |
|------|------|
| `docker-build.yaml` | Docker 镜像构建 |

### 缺失项

- 无自动化测试流水线
- 无 lint 检查流水线
- 无自动部署流水线（Cloudflare 部署通过手动 `pnpm cf:deploy`）
- 无 PR 检查（代码审查、类型检查）
- 无依赖安全扫描（如 Dependabot / Renovate）

---

## 5. 安全审计

### 5.1 敏感数据检查

**结果：未发现敏感数据泄露。**

- `.env` 文件已在 `.gitignore` 中排除
- 代码中未硬编码 API 密钥或凭证
- 环境变量通过 `.env.local` 管理（未提交到仓库）

### 5.2 安全补丁状态

| 依赖 | 补丁版本 | 修复内容 |
|------|----------|----------|
| Next.js | 16.0.7+ | React flight 协议 RCE 漏洞 |
| AI SDK | 5.0.52+ | 文件类型白名单绕过漏洞 |
| fumadocs | 16.2.3+ | mdast-util-to-hast 补丁 |
| @eslint/eslintrc | 3.3.3+ | js-yaml 原型污染漏洞 |

### 5.3 许可证

- 项目许可证：**MIT License**
- 允许商业使用、修改、分发
- 需保留版权声明和许可证文本

---

## 6. 国际化审计

### 支持语言

| 语言 | 代码 | 翻译文件目录 |
|------|------|-------------|
| English | `en` | `src/config/locale/messages/en/` |
| 中文 | `zh` | `src/config/locale/messages/zh/` |

### 翻译文件

两种语言均包含以下翻译文件：
- `common.json` — 通用文本
- `landing.json` — 首页文本
- `guides.json` — 指南页面
- `tools.json` — 工具页面
- `bbb.json` — BBB 专属文本

---

## 7. 仓库卫生

### 需清理的文件

仓库根目录存在多个临时/报告文件，建议在发布前清理：

- `ALGORITHM_IMPLEMENTATION_COMPLETE.md`
- `BRANDING_UPDATES.md`
- `FIXES_APPLIED.md`
- `IMPLEMENTATION_NEXT_STEPS.md`
- `LOGIC_VERIFICATION.md`
- `MEMORY_LEAK_FIXES.md`
- `MEMORY_LEAK_FIX_PLAN.md`
- `PRD_IMPLEMENTATION_STATUS.md`
- `PROJECT_PROGRESS_SUMMARY.md`
- `UI_OPTIMIZATION_COMPLETE.md`
- `clear-localstorage.html`
- `homepage-bbb-branded.png`
- `homepage-working.png`

`game-data/` 中的报告文件也建议清理：
- `COLLECTION_COMPLETE.md`
- `FINAL_REPORT.md`
- `collection_report_final.md`
- `collection_summary_final.md`
- `raw_index.md`

---

## 8. 审计总结

### 优势

- 现代技术栈，框架版本保持最新
- 安全补丁已及时应用
- 代码规范工具已配置
- 国际化支持完善（中英双语）
- 性能问题已识别并修复
- 无敏感数据泄露

### 主要缺口

| 优先级 | 缺口 | 建议 |
|--------|------|------|
| P0 | 零测试覆盖 | 引入 Vitest，优先覆盖计算器逻辑 |
| P1 | CI 流水线不完整 | 添加 lint + 类型检查 + 测试流水线 |
| P1 | 仓库卫生 | 清理临时文件，更新 .gitignore |
| P2 | 无依赖自动更新 | 配置 Dependabot 或 Renovate |
| P2 | 无 PR 检查 | 配置 GitHub Actions 自动检查 |

### 发布就绪度评估

**评分：7/10 — 基本可发布，但需补充测试和清理仓库。**

计算器功能完整、安全补丁已应用、无敏感数据泄露。主要阻塞项是零测试覆盖和仓库中的临时文件。建议在 v1.0.0 发布前至少完成计算器核心逻辑的单元测试。
