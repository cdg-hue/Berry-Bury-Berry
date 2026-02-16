#!/usr/bin/env bash
set -euo pipefail

# Berry Bury Berry - Staging 文件搬运脚本
# 将 _github_release_staging/ 内容复制到仓库根目录
# 默认只新增不覆盖；已存在的文件会跳过并提示

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "=== Berry Bury Berry - Apply Staging Files ==="
echo "Staging: $SCRIPT_DIR"
echo "Repo:    $REPO_ROOT"
echo ""

# 需要复制的文件列表（staging 相对路径 → 仓库相对路径）
FILES=(
  "README.md"
  "LICENSE"
  "CONTRIBUTING.md"
  "CODE_OF_CONDUCT.md"
  "CHANGELOG.md"
  "SECURITY.md"
  ".github/workflows/ci.yml"
  ".github/ISSUE_TEMPLATE/bug_report.md"
  ".github/ISSUE_TEMPLATE/feature_request.md"
  ".github/pull_request_template.md"
  "docs/tools.md"
  "docs/math-and-rounding.md"
  "docs/data-sources.md"
  "docs/verification.md"
)

COPIED=0
SKIPPED=0

for file in "${FILES[@]}"; do
  src="$SCRIPT_DIR/$file"
  dst="$REPO_ROOT/$file"

  if [ ! -f "$src" ]; then
    echo "  [WARN] Source not found: $file"
    continue
  fi

  # 创建目标目录
  mkdir -p "$(dirname "$dst")"

  if [ -f "$dst" ]; then
    echo "  [SKIP] Already exists: $file"
    SKIPPED=$((SKIPPED + 1))
  else
    cp "$src" "$dst"
    echo "  [COPY] $file"
    COPIED=$((COPIED + 1))
  fi
done

echo ""
echo "Done: $COPIED copied, $SKIPPED skipped."
echo ""
echo "Note: .gitignore.proposed needs manual merge."
echo "Review APPLY_INSTRUCTIONS.md for details."
