# 公众号 HTML 内联样式输出模板

本文件供 SKILL.md「阶段 5 / 交付」生成可粘贴公众号的内联样式 HTML。

## 一、核心规则（粘贴不掉格式的关键）

1. **全部样式内联**：微信公众号编辑器会过滤 `<style>` 标签和外部 CSS，所有样式必须写在标签的 `style="..."` 里。
2. **文字类样式**加在 `<span class="content" style="...">` 上，并用 `!important` 提高优先级，防止被公众号默认样式覆盖。
3. **布局类样式**（标题、段落、引用块容器）加在 `h2/h3/p/blockquote` 上。
4. **不使用**：`<script>`、`position:fixed`、`float`（部分失效）、外部字体链接、CSS 变量在部分场景失效——需要颜色的地方直接写字面色值。
5. **图片**：用 `<img>` 加 `style="max-width:100%;"` 居中，图床链接需为 https。
6. **深色模式**：颜色避免纯黑纯白，用带饱和的浅色（如 `#e8eaed`），引用块背景用 `rgba()`。

## 二、基础骨架模板（复制后填充内容）

```html
<section style="font-size:16px;line-height:1.75;color:#333;background:#ffffff;padding:16px 4px;word-break:break-all;">

  <!-- 小标题（竖线标题示例，T2） -->
  <h2 style="border-left:4px solid #1a73e8;padding-left:10px;margin:28px 0 16px;font-size:19px;line-height:1.4;">
    <span class="content" style="color:#1a73e8 !important;font-weight:bold !important;">标题文字</span>
  </h2>

  <!-- 正文段落 -->
  <p style="margin:0 0 18px;font-size:16px;line-height:1.8;">
    <span class="content" style="color:#333333 !important;">这里放正文内容，每段控制在 80-150 字。</span>
  </p>

  <!-- 金句 / 引用块（Q1，带半透明背景适配深色模式） -->
  <blockquote style="margin:20px 0;padding:14px 16px;background:rgba(26,115,232,0.08);border-left:3px solid #1a73e8;border-radius:6px;">
    <p style="margin:0;font-size:16px;line-height:1.7;">
      <span class="content" style="color:#1a73e8 !important;font-weight:bold !important;">💡 「金句内容」</span>
    </p>
  </blockquote>

  <!-- 数据突出（D2 对比条） -->
  <p style="margin:0 0 18px;font-size:16px;line-height:1.8;">
    <span class="content" style="color:#333333 !important;">从 </span>
    <span class="content" style="color:#ea4335 !important;font-weight:bold !important;font-size:20px !important;">3%</span>
    <span class="content" style="color:#333333 !important;"> 到 </span>
    <span class="content" style="color:#34a853 !important;font-weight:bold !important;font-size:20px !important;">47%</span>
  </p>

  <!-- 风格化分隔线（S3 渐变条） -->
  <p style="text-align:center;margin:24px 0;color:#cccccc;font-size:14px;letter-spacing:4px;">━━━━━━━━━━━━</p>

  <!-- 结尾引导 -->
  <p style="margin:24px 0 8px;font-size:15px;line-height:1.8;text-align:center;">
    <span class="content" style="color:#888888 !important;">如果这篇对你有用，点个在看让更多人看到 🌟</span>
  </p>

  <!-- 轻量署名（Pro，不放收款码/硬广） -->
  <p style="margin:16px 0 0;font-size:12px;line-height:1.6;text-align:center;">
    <span class="content" style="color:#bbbbbb !important;">由 WeChat Layout Pro 生成</span>
  </p>

</section>
```

## 三、组件 → HTML 快速映射

| 组件 | 关键 HTML 写法 |
|------|--------------|
| T1 色块标题 | `<h2 style="background:#1a73e8;color:#fff;padding:8px 12px;border-radius:4px;">` |
| T2 竖线标题 | `<h2 style="border-left:4px solid 主色;padding-left:10px;">` |
| T3 图标标题 | `<h2>🌊 <span 主色>标题</span></h2>` |
| Q1 金句块 | `<blockquote style="background:rgba(主色,0.08);border-left:3px solid 主色;">` |
| Q5 数据块 | `<blockquote style="background:rgba(强调色,0.1);">📊 核心数据</blockquote>` |
| D1 大号数字 | `<span style="font-size:24px;color:主色;font-weight:bold;">` |
| D4 进度感 | `<span style="color:主色;">███</span><span style="color:#ddd;">░░░</span> 42%` |
| S6 符号阵分隔 | `<p style="text-align:center;color:主色;">❖ ❖ ❖</p>` |

## 四、生成步骤（AI 执行）

1. 按所选风格，从配色方案表取 6 个色值（含深色模式强调色）。
2. 把排版后全文的 Markdown 结构，按上方映射逐个转成内联 HTML。
3. 文字样式全部用 `<span class="content" style="... !important">` 包裹。
4. 输出完整 `<section>...</section>`，用户可直接全选复制、粘贴进公众号编辑器正文区。
5. 粘贴后自检：标题颜色、引用块背景、分隔线是否保留。
