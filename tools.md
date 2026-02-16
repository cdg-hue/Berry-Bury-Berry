# 工具文档 (Tools Documentation)

## 1. 升级计算器 (Upgrade Calculator)

- **路由**: `/tools/bbb/upgrade-calculator`
- **用途**: 计算升级投资回报率（ROI），帮助玩家找到最优购买顺序
- **输入**:
  - 当前收入（$/sec）：正数，必填
  - 当前余额（$）：非负数，必填
  - 候选升级（2-5 个）：从升级列表中选择
- **输出**:
  - 各升级的 ROI 评分排名
  - 推荐购买顺序
  - 回本时间估算
- **关键假设**:
  - 收入为线性增长模型
  - 升级效果立即生效
  - 不考虑其他收入来源的交互影响
- **边界条件**:
  - 收入为 0 时提示错误
  - 余额不足时标注需要等待时间
  - 最少选择 2 个升级，最多 5 个
- **数据来源**: `src/data/bbb/upgrades.json`

## 2. 浆果优化器 (Berry Optimizer)

- **路由**: `/tools/bbb/berry-optimizer`
- **用途**: 对比不同 Golden Berry 等级下的浆果价值，找到最赚钱的浆果
- **输入**:
  - 当前 Golden Berry 等级
  - 当前 Rewind 倍数
- **输出**:
  - 各浆果的有效价值排名
  - 最优浆果推荐
- **关键假设**:
  - Golden Berry 倍数按游戏公式计算
  - Rewind 倍数为乘法叠加
- **边界条件**:
  - Golden Berry 等级范围：0-最大等级
  - Rewind 倍数最小为 1
- **数据来源**: `src/data/bbb/berries.json`

## 3. 倒带规划器 (Rewind Planner)

- **路由**: `/tools/bbb/rewind-planner`
- **用途**: 根据玩家的游玩时间窗口，计算最优 Rewind 策略
- **输入**:
  - 计划游玩时间（分钟）
  - 当前收入
  - 当前 Rewind 次数
- **输出**:
  - 0/1/2/3 次 Rewind 的净收益对比
  - 推荐策略
  - 各策略的详细收益分解
- **关键假设**:
  - Rewind 后需要恢复时间
  - 恢复时间随 Rewind 次数增加
  - 净收益 = 总收入 - 恢复成本
- **边界条件**:
  - 游玩时间过短时可能不建议 Rewind
  - 收入为 0 时所有策略收益相同
- **数据来源**: `src/data/bbb/rewind.json`

## 4. Wiki 百科中心

- **路由**: `/wiki`
- **用途**: 搜索和浏览所有百科页面
- **功能**: 关键词搜索、分类筛选（谜题/清单/结局/物品）
- **交互**: 客户端搜索，无需服务端请求

## 5. 黑星清单

- **路由**: `/checklists/black-stars`
- **用途**: 追踪 7 颗黑星的收集进度
- **交互**: 复选框 + localStorage 持久化
- **数据来源**: `src/data/bbb/wiki/black-stars.json`

## 6. 结局规划器

- **路由**: `/endings/planner`
- **用途**: 追踪 4 个结局的达成进度
- **交互**: 复选框输入 → 实时显示缺失要求
- **数据来源**: `src/data/bbb/wiki/endings.json`
