# Berry Bury Berry 开源发布计划

> 版本：v1.0.0
> 日期：2026-02-16
> 状态：草案

---

## 1. 仓库定位

### 项目定位

Berry Bury Berry (BBB) 是一个面向 BBB 游戏玩家的工具站，提供：

- **计算器工具** — 升级计算、浆果优化、回溯规划
- **Wiki 指南** — 游戏攻略和数据参考
- **游戏数据** — 结构化的 JSON 游戏数据

### 开源价值主张

- 为 BBB 社区提供免费、透明的游戏工具
- 允许社区贡献者改进计算逻辑和游戏数据
- 作为 Next.js 游戏工具站的参考实现

---

## 2. 目标用户

| 用户群体 | 需求 | 参与方式 |
|----------|------|----------|
| BBB 玩家 | 使用计算器和 Wiki | 访问部署站点 |
| 社区贡献者 | 更新游戏数据、修复 bug | 提交 PR |
| 数据维护者 | 维护 game-data/ 数据准确性 | 更新 JSON 文件 |
| 开发者 | 添加新工具、改进功能 | Fork + PR |

---

## 3. 开源范围

### 许可证

**MIT License** — 已配置，允许自由使用、修改和分发。

### 开源内容

| 内容 | 开源 | 说明 |
|------|------|------|
| 应用源码 | 是 | MIT 许可 |
| 计算器逻辑 | 是 | MIT 许可 |
| 游戏数据 (JSON) | 是 | 需注明数据来源归属 |
| 翻译文件 | 是 | MIT 许可 |
| 部署配置 | 是 | Cloudflare / Docker 配置 |

### 数据归属要求

游戏数据来源于 BBB 官方 Wiki 和社区贡献，使用时需注明：

```
游戏数据来源：BBB Official Wiki & Community Contributors
数据仅供参考，以游戏内实际数值为准。
```

### 不包含在开源中的内容

- `.env.local` 及所有环境变量值
- 部署凭证（Cloudflare API Token 等）
- 第三方 API 密钥

---

## 4. 仓库策略

### 单仓库（Monorepo）

**推荐：维持当前单仓库结构。**

理由：
- 项目规模适中，单仓库管理成本最低
- 前端代码、游戏数据、文档紧密耦合
- 贡献者只需 clone 一个仓库即可开始开发
- pnpm 已能满足依赖管理需求

当项目规模显著增长（如独立 API 服务、移动端应用）时，再考虑拆分。

---

## 5. 目录结构建议

在发布前，建议对仓库结构做以下调整：

```
berryburyberry/
├── .github/                    # GitHub 配置
│   ├── workflows/              # CI/CD 流水线
│   │   ├── ci.yml              # lint + 类型检查 + 测试
│   │   └── docker-build.yaml   # Docker 构建（已有）
│   ├── ISSUE_TEMPLATE/         # Issue 模板
│   └── PULL_REQUEST_TEMPLATE.md
├── docs/                       # 项目文档
│   ├── PRD-Prospecting-Tools.md
│   └── dev-logs/
├── game-data/                  # 游戏数据（JSON）
│   ├── berries.json
│   ├── upgrades.json
│   ├── rewind-costs.json
│   └── README.md               # 数据说明文档
├── public/                     # 静态资源
├── src/                        # 应用源码
│   ├── app/                    # Next.js App Router
│   ├── config/                 # 配置（i18n、样式、主题）
│   ├── core/                   # 核心功能
│   ├── data/bbb/               # 应用层游戏数据
│   ├── extensions/             # 扩展功能
│   ├── shared/                 # 共享代码
│   │   ├── blocks/             # UI 模块
│   │   ├── components/         # UI 组件
│   │   ├── hooks/              # 自定义 Hooks
│   │   ├── lib/                # 工具函数 + 计算器逻辑
│   │   └── types/              # TypeScript 类型
│   └── themes/                 # 主题系统
├── tests/                      # 测试文件（待创建）
│   ├── unit/                   # 单元测试
│   ├── integration/            # 集成测试
│   └── e2e/                    # 端到端测试
├── .env.example                # 环境变量模板
├── .gitignore
├── CHANGELOG.md                # 变更日志
├── CODE_OF_CONDUCT.md          # 行为准则
├── CONTRIBUTING.md             # 贡献指南
├── LICENSE                     # MIT 许可证
├── README.md                   # 项目说明
├── SECURITY.md                 # 安全政策
└── package.json
```

### 需清理的文件

发布前从仓库根目录移除以下临时文件：

- 所有 `*_COMPLETE.md`、`*_FIXES.md`、`*_PLAN.md`、`*_STATUS.md` 等报告文件
- `clear-localstorage.html`
- `homepage-*.png` 截图文件
- `game-data/` 中的报告和摘要文件

建议将这些文件添加到 `.gitignore` 或移至 `docs/archive/`。

---

## 6. 版本管理策略

### 语义化版本（SemVer）

采用 `MAJOR.MINOR.PATCH` 格式：

| 版本变更 | 示例 | 触发条件 |
|----------|------|----------|
| MAJOR | 2.0.0 | 破坏性变更（API 不兼容、数据格式变更） |
| MINOR | 1.1.0 | 新功能（新计算器、新 Wiki 页面） |
| PATCH | 1.0.1 | Bug 修复、数据更新、翻译修正 |

### Git 标签

```bash
# 创建带注释的标签
git tag -a v1.0.0 -m "v1.0.0: Initial public release"

# 推送标签
git push origin v1.0.0
```

### GitHub Releases

每个版本发布时创建 GitHub Release，包含：

1. **版本号** — 如 `v1.0.0`
2. **发布标题** — 简短描述，如 "Initial Public Release"
3. **变更日志** — 从 `CHANGELOG.md` 提取对应版本内容
4. **升级说明** — 如有破坏性变更，提供迁移指南

### 发布节奏建议

| 类型 | 频率 | 说明 |
|------|------|------|
| PATCH | 按需 | 数据更新、bug 修复随时发布 |
| MINOR | 每 2-4 周 | 积累足够新功能后发布 |
| MAJOR | 按需 | 仅在有破坏性变更时发布 |

---

## 7. 质量保障策略

### 7.1 测试框架

**推荐：Vitest**

理由：
- 与 Vite/Turbopack 生态兼容
- 原生 TypeScript 支持
- 快速执行，开发体验好
- API 与 Jest 兼容，学习成本低

```bash
# 安装
pnpm add -D vitest @testing-library/react @testing-library/jest-dom

# 配置 vitest.config.ts
```

### 7.2 测试优先级

| 优先级 | 测试目标 | 类型 | 覆盖率目标 |
|--------|----------|------|-----------|
| P0 | 计算器核心逻辑 | 单元测试 | 90%+ |
| P0 | 游戏数据验证 | 数据测试 | 100% |
| P1 | 工具页面渲染 | 组件测试 | 70%+ |
| P1 | 国际化完整性 | 数据测试 | 100% |
| P2 | 用户交互流程 | 集成测试 | 60%+ |
| P3 | 完整用户场景 | E2E 测试 | 关键路径 |

### 7.3 数据验证

为 `game-data/` 中的 JSON 文件创建 Zod schema 验证：

```typescript
// tests/data/validate-game-data.test.ts
import { describe, it, expect } from 'vitest';
import { z } from 'zod';
import berriesData from '../../game-data/berries.json';
import upgradesData from '../../game-data/upgrades.json';

const BerrySchema = z.object({
  name: z.string(),
  value: z.number().positive(),
  // ... 其他字段
});

describe('Game Data Validation', () => {
  it('berries.json should match schema', () => {
    const result = z.array(BerrySchema).safeParse(berriesData);
    expect(result.success).toBe(true);
  });
});
```

### 7.4 回归测试

每次数据更新或计算逻辑变更时，运行完整测试套件：

```bash
# 运行所有测试
pnpm test

# 运行特定测试
pnpm test -- --run tests/unit/calculator/

# 检查覆盖率
pnpm test -- --coverage
```

### 7.5 CI 流水线

```yaml
# .github/workflows/ci.yml
name: CI
on: [push, pull_request]
jobs:
  quality:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: pnpm
      - run: pnpm install --frozen-lockfile
      - run: pnpm lint
      - run: pnpm format:check
      - run: pnpm test -- --run
      - run: pnpm build
```

---

## 8. v1.0.0 发布清单

### 发布前准备

#### 代码质量
- [ ] 清理仓库根目录临时文件
- [ ] 确认 `pnpm lint` 无错误
- [ ] 确认 `pnpm format:check` 通过
- [ ] 确认 `pnpm build` 成功
- [ ] 确认 TypeScript 编译无错误

#### 测试（最低要求）
- [ ] 计算器核心逻辑单元测试通过
- [ ] 游戏数据 JSON schema 验证通过
- [ ] 中英文翻译键值完整性检查通过

#### 文档
- [ ] README.md 更新（项目介绍、快速开始、功能列表）
- [ ] CONTRIBUTING.md 就绪（贡献流程、开发环境搭建）
- [ ] CODE_OF_CONDUCT.md 就绪
- [ ] SECURITY.md 就绪（安全漏洞报告流程）
- [ ] CHANGELOG.md 包含 v1.0.0 条目
- [ ] LICENSE 文件存在且正确
- [ ] `.env.example` 包含所有必需环境变量（无实际值）

#### 数据
- [ ] `game-data/` 数据准确性验证
- [ ] 数据来源归属说明完整
- [ ] `game-data/README.md` 更新

#### 安全
- [ ] `pnpm audit` 无高危漏洞
- [ ] 无敏感数据提交到仓库
- [ ] `.gitignore` 覆盖所有敏感文件
- [ ] 安全补丁已应用（Next.js、AI SDK、fumadocs、eslintrc）

#### CI/CD
- [ ] GitHub Actions CI 流水线配置完成
- [ ] PR 模板和 Issue 模板就绪

#### 仓库设置
- [ ] 仓库描述和标签设置
- [ ] 默认分支保护规则配置
- [ ] GitHub Pages 或外部站点链接配置

### 发布步骤

```bash
# 1. 确保在 main 分支且代码最新
git checkout main
git pull origin main

# 2. 运行完整质量检查
pnpm lint
pnpm format:check
pnpm test -- --run
pnpm build

# 3. 更新 CHANGELOG.md 中的 v1.0.0 条目

# 4. 创建版本标签
git tag -a v1.0.0 -m "v1.0.0: Berry Bury Berry 首次公开发布

功能：
- 升级计算器
- 浆果优化器
- 回溯规划器
- 11 个 Wiki 指南页面
- 中英双语支持"

# 5. 推送标签
git push origin v1.0.0

# 6. 在 GitHub 创建 Release
gh release create v1.0.0 \
  --title "v1.0.0: Initial Public Release" \
  --notes-file CHANGELOG.md

# 7. 验证部署站点正常运行
```

### 发布后

- [ ] 验证 GitHub Release 页面显示正确
- [ ] 验证部署站点功能正常
- [ ] 在社区渠道宣布开源发布
- [ ] 监控 Issues 和 PR 反馈
- [ ] 规划 v1.1.0 路线图

---

## 9. 后续版本路线图（建议）

| 版本 | 目标 | 预计时间 |
|------|------|----------|
| v1.0.1 | Bug 修复 + 数据更新 | 发布后 1-2 周 |
| v1.1.0 | 新增计算器工具 + 测试覆盖提升 | 发布后 1 个月 |
| v1.2.0 | 社区贡献功能 + 更多 Wiki 内容 | 发布后 2 个月 |
| v2.0.0 | 架构升级（如需要） | 视项目发展而定 |
