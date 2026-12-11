#!/usr/bin/env bash
# WeChat Layout Pro · 技能结构自检脚本
# 用法：chmod +x test-skill.sh && ./test-skill.sh

set -u

# 定位到脚本所在目录，保证在任意位置执行都能找到文件
ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILL="$ROOT/skills/wechat-layout-pro/SKILL.md"

PASS=0
FAIL=0

# 颜色（不支持颜色的终端自动降级为空）
if [ -t 1 ]; then
  GREEN="\033[32m"; RED="\033[31m"; YELLOW="\033[33m"; BLUE="\033[34m"; RESET="\033[0m"
else
  GREEN=""; RED=""; YELLOW=""; BLUE=""; RESET=""
fi

# 检查函数： ok <描述> <条件成立>
ok() {
  if [ "$2" = "1" ]; then
    PASS=$((PASS + 1))
    printf "  ${GREEN}✅${RESET} %s\n" "$1"
  else
    FAIL=$((FAIL + 1))
    printf "  ${RED}❌${RESET} %s\n" "$1"
  fi
}

# 检查函数：文件里是否包含某字符串  has <文件> <关键词> <描述>
has() {
  if [ -f "$1" ] && grep -qF "$2" "$1"; then
    ok "$3" 1
  else
    ok "$3" 0
  fi
}

printf "\n${BLUE}██ WeChat Layout Pro · 技能自检${RESET}\n"
printf "仓库根目录：%s\n\n" "$ROOT"

# ── 1. 主文件存在 ────────────────────────────────
printf "${YELLOW}[1] 主文件${RESET}\n"
if [ -f "$SKILL" ]; then
  ok "skills/wechat-layout-pro/SKILL.md 存在" 1
  LINES="$(wc -l < "$SKILL" | tr -d ' ')"
  printf "      行数：%s\n" "$LINES"
else
  ok "skills/wechat-layout-pro/SKILL.md 存在" 0
  printf "\n${RED}主文件缺失，后续检查无法继续。${RESET}\n"
  printf "请把本脚本放在仓库根目录（与 skills/ 同级）再执行。\n\n"
  exit 1
fi

# ── 2. frontmatter ────────────────────────────────
printf "\n${YELLOW}[2] Frontmatter${RESET}\n"
FIRST="$(head -n 1 "$SKILL")"
[ "$FIRST" = "---" ] && FM=1 || FM=0
ok "文件以 --- 开头（YAML frontmatter）" "$FM"
has "$SKILL" "name:" "包含 name 字段"
has "$SKILL" "version:" "包含 version 字段"
grep -qE '^version:\s*"?2\.0\.0"?' "$SKILL" && V=1 || V=0
ok "版本号为 2.0.0" "$V"

# ── 3. 版本与层级标记 ────────────────────────────
printf "\n${YELLOW}[3] 版本与层级${RESET}\n"
grep -qE 'tier:\s*"?pro"?' "$SKILL" && T=1 || T=0
ok "标记为 tier: pro" "$T"

# ── 4. 历史遗留问题回归检查 ──────────────────────
printf "\n${YELLOW}[4] 历史问题回归检查${RESET}\n"
# 只匹配「纯文本」独立成行 / 单独作为表格单元格 / 单独作为列表项
# 避免误伤「无明显纯文本散行」「清理纯文本残留」这类正常表述
HIT="$(grep -nE '^[[:space:]]*(\|[[:space:]]*)?纯文本([[:space:]]*\|?[[:space:]]*)$' "$SKILL")"
if [ -n "$HIT" ]; then
  ok "无「纯文本」塌陷残留（表格被压平）" 0
  printf "%s\n" "$HIT" | head -n 5 | sed 's/^/      行 /'
else
  ok "无「纯文本」塌陷残留（表格被压平）" 1
fi

# ── 5. 六阶段流程完整性 ──────────────────────────
printf "\n${YELLOW}[5] 六阶段流程完整性${RESET}\n"
has "$SKILL" "阶段 0" "阶段 0 · 热点感知"
has "$SKILL" "阶段 1" "阶段 1 · 结构诊断"
has "$SKILL" "阶段 2" "阶段 2 · 风格选择"
has "$SKILL" "阶段 3" "阶段 3 · 排版执行"
has "$SKILL" "阶段 4" "阶段 4 · 产物自检"
has "$SKILL" "阶段 5" "阶段 5 · 运营建议"

# ── 6. 三大卖点（付费价值点） ────────────────────
printf "\n${YELLOW}[6] 三大卖点（Pro 价值点）${RESET}\n"
has "$SKILL" "违禁词" "卖点 1 · 违禁词检测"
has "$SKILL" "热榜"    "卖点 2 · 实时热点"
has "$SKILL" "内联样式" "卖点 3 · 公众号 HTML 输出"

# ── 7. 能力模块 ──────────────────────────────────
printf "\n${YELLOW}[7] 能力模块${RESET}\n"
has "$SKILL" "版式骨架"   "版式骨架库（6 种）"
has "$SKILL" "主题生成器" "主题生成器"
has "$SKILL" "深色模式"   "深色模式适配"
has "$SKILL" "A/B"        "A/B 双版本"
has "$SKILL" "封面"       "封面构图"

# ── 8. 硬约束 ────────────────────────────────────
printf "\n${YELLOW}[8] 硬约束${RESET}\n"
has "$SKILL" "硬约束"     "存在硬约束章节"
has "$SKILL" "负面"       "约束：负面/灾难热点跳过"

# ── 9. references 文件 ───────────────────────────
printf "\n${YELLOW}[9] references 资源文件${RESET}\n"
REF="$ROOT/skills/wechat-layout-pro/references"
for f in hot-api.md banned-words.md html-template.md; do
  if [ -f "$REF/$f" ]; then
    ok "references/$f 存在" 1
  else
    ok "references/$f 存在" 0
  fi
done

# ── 10. 仓库配套文件 ─────────────────────────────
printf "\n${YELLOW}[10] 仓库配套文件${RESET}\n"
for f in README.md PRICING.md LICENSE CHANGELOG.md .gitignore; do
  if [ -f "$ROOT/$f" ]; then
    ok "$f 存在" 1
  else
    ok "$f 存在" 0
  fi
done

# ── 11. 占位符残留检查 ───────────────────────────
printf "\n${YELLOW}[11] 占位符残留检查（发布前必须清零）${RESET}\n"
HITS="$(grep -rn "你的用户名\|<你的邮箱\|<your-email>\|<放图>\|<链接>\|TODO\|FIXME" \
        "$ROOT" --include="*.md" --include="*.yml" 2>/dev/null | grep -v "/.git/" | head -n 10)"
if [ -n "$HITS" ]; then
  ok "无未替换的占位符" 0
  printf "%s\n" "$HITS" | sed 's/^/      /'
else
  ok "无未替换的占位符" 1
fi

# ── 结果 ─────────────────────────────────────────
TOTAL=$((PASS + FAIL))
printf "\n${BLUE}██ 结果：%d/%d 通过${RESET}\n" "$PASS" "$TOTAL"
if [ "$FAIL" -eq 0 ]; then
  printf "${GREEN}全部通过，可以打 zip 上传 WorkBuddy。${RESET}\n\n"
  exit 0
else
  printf "${RED}有 %d 项未通过，请按上面的 ❌ 定位修复。${RESET}\n\n" "$FAIL"
  exit 1
fi
