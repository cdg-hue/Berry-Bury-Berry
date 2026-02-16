# 数据来源 (Data Sources)

## 当前数据文件

### 游戏核心数据 (`game-data/`)

| 文件 | 内容 | 更新方式 |
|------|------|---------|
| `berries.json` | 浆果类型、基础价值、解锁条件 | 手动更新 |
| `upgrades.json` | 升级列表、成本、效果 | 手动更新 |
| `upgrades-complete.json` | 完整升级数据（含高级升级） | 手动更新 |
| `rewind-costs.json` | Rewind 成本和倍数 | 手动更新 |

### 应用引用数据 (`src/data/bbb/`)

| 文件 | 内容 | 说明 |
|------|------|------|
| `upgrades.json` | 升级计算器使用的数据 | 从 game-data 整理 |
| `berries.json` | 浆果优化器使用的数据 | 从 game-data 整理 |
| `rewind.json` | 倒带规划器使用的数据 | 从 game-data 整理 |
| `version.json` | 数据版本信息 | 手动维护 |

### Wiki 数据 (`src/data/bbb/wiki/`)

| 文件 | 内容 |
|------|------|
| `black-stars.json` | 7 颗黑星的位置、前置条件、步骤 |
| `endings.json` | 4 个结局的要求和难度 |
| `puzzles.json` | 收音机和电脑密码谜题解答 |
| `items.json` | 冰沙和图钉的获取方式和用途 |
| `computer-system.json` | 电脑系统功能列表 |

### 原始研究数据 (`game-data/raw/`)

包含从以下来源采集的原始数据（Markdown 格式）：
- Steam 社区讨论和公告
- 游戏 Wiki 页面
- Reddit 讨论帖
- YouTube 攻略视频文字稿
- 社区攻略指南

## 数据更新流程

1. 游戏发布更新后，从官方来源获取最新数据
2. 更新 `game-data/` 下的 JSON 文件
3. 同步更新 `src/data/bbb/` 下的应用数据
4. 更新 `src/data/bbb/version.json` 的版本号
5. 提交 PR，类型为 `data`

## 数据来源声明

- 所有游戏数据来自 Berry Bury Berry (Steam) 游戏本体及其社区
- 开发者：Get(Color) Games
- 本项目为非官方社区工具，与游戏开发商无关
- 数据可能因游戏更新而变化，以游戏内实际数值为准

## 待补充

- [ ] 数据自动化采集脚本
- [ ] 数据版本与游戏版本的对应关系表
- [ ] 数据变更的自动化校验
