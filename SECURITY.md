# 安全策略 (Security Policy)

## 支持的版本

| 版本 | 支持状态 |
|------|---------|
| main (latest) | ✅ 支持 |

## 报告漏洞

如果你发现安全漏洞，请**不要**通过公开 Issue 报告。

### 报告方式

1. 发送邮件至：cdg18703860154@gmail.com
2. 或通过 GitHub 的 [Security Advisories](https://github.com/cdg18703860154-lang/Berry-Bury-Berry/security/advisories) 私密报告

### 报告内容

请包含以下信息：

- 漏洞描述
- 复现步骤
- 影响范围
- 建议的修复方案（如有）

### 响应时间

- 确认收到：48 小时内
- 初步评估：7 天内
- 修复发布：视严重程度，通常 30 天内

## 已知安全措施

- 所有敏感配置通过环境变量管理，不提交到代码仓库
- 依赖定期更新，已修复的 CVE：
  - Next.js 16.0.7+（RCE 漏洞）
  - AI SDK 5.0.52+（文件类型绕过）
  - fumadocs 16.2.3+（mdast-util-to-hast）
  - next-mdx-remote 6.0.0（CVE-2026-0969）
  - @eslint/eslintrc 3.3.3+（原型污染）
