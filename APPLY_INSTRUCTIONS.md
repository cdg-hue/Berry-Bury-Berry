# 搬运说明 (Apply Instructions)

## 方式一：使用脚本（推荐）

```bash
cd _github_release_staging
bash scripts/apply_to_repo.sh
```

脚本会将 staging 文件复制到仓库根目录对应路径。已存在的文件会跳过。

## 方式二：手动复制

将以下文件从 `_github_release_staging/` 复制到仓库根目录：

```bash
# 根目录文件
cp _github_release_staging/README.md ./README.md
cp _github_release_staging/LICENSE ./LICENSE
cp _github_release_staging/CONTRIBUTING.md ./CONTRIBUTING.md
cp _github_release_staging/CODE_OF_CONDUCT.md ./CODE_OF_CONDUCT.md
cp _github_release_staging/CHANGELOG.md ./CHANGELOG.md
cp _github_release_staging/SECURITY.md ./SECURITY.md

# GitHub 模板
mkdir -p .github/ISSUE_TEMPLATE .github/workflows
cp _github_release_staging/.github/workflows/ci.yml .github/workflows/ci.yml
cp _github_release_staging/.github/ISSUE_TEMPLATE/bug_report.md .github/ISSUE_TEMPLATE/bug_report.md
cp _github_release_staging/.github/ISSUE_TEMPLATE/feature_request.md .github/ISSUE_TEMPLATE/feature_request.md
cp _github_release_staging/.github/pull_request_template.md .github/pull_request_template.md

# 文档
mkdir -p docs
cp _github_release_staging/docs/tools.md docs/tools.md
cp _github_release_staging/docs/math-and-rounding.md docs/math-and-rounding.md
cp _github_release_staging/docs/data-sources.md docs/data-sources.md
cp _github_release_staging/docs/verification.md docs/verification.md
```

## 特殊处理

### .gitignore
仓库已有 `.gitignore`，staging 中生成了 `.gitignore.proposed`。请手动对比合并：
- 现有 `.gitignore` 已经很完善
- `.proposed` 版本主要确认覆盖了 Node/IDE/OS 通用项

### README.md
仓库已有 `README.md`，staging 版本为全新内容。建议直接替换。

### LICENSE
仓库已有 `LICENSE`（MIT），staging 版本内容一致，可跳过。

## 搬运后

```bash
# 验证
pnpm lint
pnpm build

# 提交
git add -A
git commit -m "docs: add GitHub templates, contributing guide, and project docs"
git push
```
