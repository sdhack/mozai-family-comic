# 墨仔一家（Mozai Family Comic）· 多平台亲子教育漫画 IP 创作技能

![墨仔一家](assets/墨仔一家.jpg)

以**“墨仔（墨仔一家）”**为核心 IP 的 AI 漫画创作工作流（Agent Skill），专为**孩子爱看 + 爸妈共鸣 + 长辈会心一笑**的亲子教育图文打造，一键适配 **小红书、微信小绿书、抖音图文、微信公众号** 四大平台。

---

## 一、 角色全家福（IP 设定）

| 角色 | 身份 | 标志性视觉特征 | 性格担当 |
| :--- | :--- | :--- | :--- |
| **墨仔** | 主角·哥哥（约6岁） | 亮黑小墨滴、头顶**两片嫩绿小叶子**、无衣物配饰 | 好奇心爆棚、鬼点子多、护妹暖男 |
| **墨妹** | 妹妹（约3岁） | 最小号墨滴、头顶**两片绿叶 + 粉色蝴蝶结**、**黄白小围兜** | 呆萌吃货、哥哥小跟班、童言金句王 |
| **墨爸** | 爸爸 | 高大墨滴、头顶**三片翠绿叶子**、**天蓝色领带** | 幽默感、带娃“猪队友”兼女儿奴 |
| **墨妈** | 妈妈 | 墨滴、头顶**绿芽 + 白色小花**、**白色围裙** | 真实老母亲、刀子嘴豆腐心、家庭灵魂 |
| **墨爷爷** | 爷爷 | 墨滴、头顶**金黄三片叶**、**白眉 + 金丝圆框眼镜**、**木拐杖** | 老顽童、宠孙狂魔、生活智慧担当 |
| **墨奶奶** | 奶奶 | 墨滴、头顶**金黄芽 + 粉色小花**、**金丝眼镜**、**粉色花边披肩** | 投喂专家、温柔护短、家庭润滑剂 |

---

## 二、 四步标准化创作流

1. **选题策划（Topic Selection）**
   - 结合实时爆款检索与五大选题矩阵（鸡飞狗跳日常、隔代育儿碰撞、二胎兄妹名场面、童言无忌科普、情绪自愈与高质量陪伴）。
   - 每集输出 3 个带**心理学双引擎设计**的备选方案。
2. **正文剧本与多平台文案（Story & Copy）**
   - 痛点开篇 → 喜剧放大 → 温情反转/心理干货落地 → 互动彩蛋。
   - 同步输出**小红书 / 微信小绿书 / 抖音图文 / 微信公众号**四平台适配文案。
3. **逐格分镜与生图提示词（Storyboard & Prompts）**
   - 遵循 **Carousel Slide Map** 与 **一格一念头（2 秒扫读）** 原则拆解 4–8 格竖版分镜。
   - 内置 3D Pixar 风格锚点与 6 位角色的精确英文 Prompt，锁定配饰不漂移。
4. **出图与成片交付（Image Generation）**
   - 绑定官方全家福参考图，输出统一比例成图并归档至 `episodes/EPxxx_<主题>/`。

---

## 三、 心理学双引擎与强依赖架构

本技能将心理学作为**强制前置依赖（Hard Dependencies）**——每次执行选题策划与正文创作前，必须自动调用以下心理学技能完成校准与伦理自检（详见 [SKILL.md](skills/mozai-family-comic/SKILL.md) 与 [psychology-framework.md](skills/mozai-family-comic/references/psychology-framework.md)）：

- **强依赖 1：`child-family-psychology`（儿童与家庭心理学技能）** — 配套收录于 [skills/child-family-psychology/SKILL.md](skills/child-family-psychology/SKILL.md)
  - 融合 GitHub [`brycewang-stanford/Awesome-Journal-Skills`](https://github.com/brycewang-stanford/Awesome-Journal-Skills)（1.5k+ Stars，`Developmental-Psychology-Skills`）与 [`rysweet/amplihack`](https://github.com/rysweet/amplihack)（76+ Stars，`psychologist-analyst`）的**儿童分龄发展视角**（区分约 6 岁墨仔与约 3 岁墨妹）与**三代同堂家庭群体动力学**。
  - 融合 [`glebis/claude-cognitive-toolkit`](https://github.com/glebis/claude-cognitive-toolkit)（37+ Stars）的 **CBT/DBT 父母情绪调节（Opposite Action 相反行动 + DEAR MAN 温和坚定沟通）**，搭配**双向亲子翻译**与五大育儿心理工具。
- **强依赖 2：`persuasion`（认知与传播心理学）** + GitHub [`rediumvex/viral-hooks-skill`](https://github.com/rediumvex/viral-hooks-skill)（170+ Stars）+ [`yaxeen/storytelling-skills`](https://github.com/yaxeen/storytelling-skills)（47+ Stars）
  - **10 大心理学钩子触发器**：Stop-Scroll（具体数字/否定/提问/清单）+ Retention（自白/故事/情绪）+ 破圈（好奇/反常识/权威）。
  - **六大叙事杠杆 & Carousel Slide Map**：`Slide 1 Hook` → `Slide 2 Stakes` → `Slide 3~N-1 反转推进` → `Slide N Payoff & CTA`。
  - **绿灯伦理自检（Disclosure Test）**：不贩卖育儿焦虑、不制造恶意对立。

---

## 四、 目录结构

```text
.
├── README.md
├── assets/
│   └── 墨仔一家.jpg                                  # 官方角色全家福参考图
└── skills/
    ├── child-family-psychology/
    │   └── SKILL.md                                 # 强依赖：儿童与家庭心理学技能
    └── mozai-family-comic/
        ├── SKILL.md                                 # 技能主工作流（含强依赖门禁）
        ├── scripts/
        │   └── ensure_dependencies.ps1              # 强依赖缺失时自动从 GitHub 下载安装
        ├── references/
        │   ├── ip-bible.md                          # 角色视觉锚点与场景库
        │   ├── viral-playbook.md                    # 爆款对标方法论与四平台尺寸规格
        │   └── psychology-framework.md              # 心理学双引擎创作框架
        └── resources/
            └── mozai-family-ref.jpg                 # 生图一致性参考图
```

---

## 五、 快速使用

将 `skills/` 下的两个技能目录（`mozai-family-comic` 与 `child-family-psychology`）复制到你的 Agent 技能目录（如 `~/.gemini/config/skills/` 或 `.agents/skills/`），然后直接对 AI 说：

- `用 mozai-family-comic 策划第一集`
- `写一集墨仔关于辅导作业/二胎/隔代带娃的漫画`
- `出这一集的分镜和生图提示词`
