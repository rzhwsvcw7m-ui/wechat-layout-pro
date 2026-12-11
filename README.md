# WeChat Layout Pro · 公众号排版优化助手 Pro

> 让文章**更好看、更合规、粘贴不走样**的专业排版 Skill。
> 支持公众号 / 小红书 / 知乎 / 头条，兼容 WorkBuddy、Claude、Cursor 等支持 SKILL.md 的 AI 客户端。

[免费版说明](#免费-vs-pro) · [三大卖点](#三大卖点) · [安装](#安装) · [定价](./PRICING.md)

---

## 三大卖点

1. **发之前先帮你避坑** 🔍 —— 内置广告法违禁词检测（带白名单不误报），把「最/第一/100%有效/稳赚」这类风险词清到 0，附替换建议，企业号不踩雷。
2. **蹭热点但不翻车** 🌡️ —— 运行时拉取微博/小红书/知乎/抖音实时热榜，智能匹配可嫁接热点；灾难、争议、负面事件自动跳过，无关联时建议「不追」。
3. **排完直接粘，格式不走样** 📦 —— 输出全内联样式 HTML，粘贴进公众号编辑器标题颜色、引用块、分隔线全部保留，告别 Markdown 丢失样式。

---

## 全部能力（Pro）

| 模块 | 能力 |
|------|------|
| 热点感知 | 实时热榜 + 热点嫁接建议 + 负面规避 + 兜底话题库 |
| 违禁词检测 | 5 大类别风险词 + 白名单 + 替换建议 + 清单导出 |
| 版式骨架 | 6 种：默认/清单体/对话体/时间线体/对比体/故事体 |
| 视觉组件 | 分隔线6 + 标题装饰5 + 引用块5 + 列表4 + 数据突出4 |
| 设计系统 | 9 套主题 + 深色模式强调色 + 主题生成器（现生成无限套） |
| 节奏密度 | 强装饰组件 ≤5 处，每屏一个视觉焦点 |
| 交付产出 | 公众号内联样式 HTML + 运营建议包 + 产物自检报告 |
| 进阶 | A/B 双版本、封面 8 构图、零成本配图建议、风格记忆、多平台适配 |

---

## 安装

### 方式一：WorkBuddy / 支持技能的客户端
1. 下载本仓库，或 `git clone https://github.com/rzhwsvcw7m-ui/wechat-layout-pro.git`
2. 把 `skills/wechat-layout-pro` 整个文件夹压缩成 zip（确保 zip 内 `wechat-layout-pro/SKILL.md` 结构）
3. 在客户端「导入技能 / 上传技能」选择该 zip

### 方式二：作为 prompt 使用
把 `skills/wechat-layout-pro/SKILL.md` 的内容作为 System Prompt 粘贴到任意支持长 prompt 的 AI 客户端即可使用。

---

## 使用示例

```
hot: weibo
platform: wechat
style: 科技冷感

[粘贴你的文章原文]
```

或直接：
```
帮我排版这篇文章，追今天的热点，出公众号 HTML
[粘贴原文]
```

---

## 免费 vs Pro

| 能力 | 免费版 (`wechat-layout-tuner`) | Pro 版 (`wechat-layout-pro`) |
|------|------|------|
| 配色风格 | 9 套固定 | 9 套 + 主题生成器 |
| 版式骨架 | 1 种 | 6 种 |
| 视觉组件 | 基础 | 全量 |
| 热点感知 | ❌ | ✅ |
| 违禁词检测 | ❌ | ✅ |
| 公众号 HTML | ❌ | ✅ |
| 产物自检 | ❌ | ✅ |
| A/B 双版本 | ❌ | ✅ |
| 封面构图 | 4 种 | 8 种 |
| 多平台 | 微信 | 微信/小红书/知乎/头条 |
| 风格记忆 | ❌ | ✅ |

详见 [PRICING.md](./PRICING.md)。

---

## 目录结构

```
wechat-layout-pro/
├── skills/
│   ├── wechat-layout-tuner/     # 免费版
│   └── wechat-layout-pro/       # Pro 版
│       ├── SKILL.md
│       └── references/
│           ├── hot-api.md
│           ├── banned-words.md
│           └── html-template.md
├── examples/                    # 原文 → 成品 对照
├── PRICING.md
├── LICENSE
├── CHANGELOG.md
└── .gitignore
```

---

## 授权说明

个人学习、非商业使用免费；**商业使用、二次分发、打包转售需获得授权**。详见 [LICENSE](./LICENSE) 与 [PRICING.md](./PRICING.md)。
