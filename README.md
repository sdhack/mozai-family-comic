# 墨仔一家（Mozai Family Comic）· 多平台亲子教育漫画 IP 创作技能

![墨仔一家](assets/墨仔一家.jpg)

以**“墨仔（墨仔一家）”**为核心 IP 的 AI 漫画创作工作流（Agent Skill），专为**孩子爱看 + 爸妈共鸣 + 长辈会心一笑**的亲子教育图文打造，一键适配 **小红书、微信小绿书、抖音图文、微信公众号** 四大平台。

---

## 一、 角色全家福（IP 设定）

| 角色 | 年龄与身高尺度 | 独立 5 视图 | 标志性视觉特征 | 性格担当 |
| :--- | :--- | :--- | :--- | :--- |
| **墨爸** | 爸爸·约35岁（**`100%`** 最高最宽厚） | `mopa.jpg` | 高大墨滴、头顶**三片翠绿叶子**、**天蓝色领带** | 幽默感、带娃“猪队友”兼女儿奴 |
| **墨爷爷** | 爷爷·约65岁（**`93%`** 略矮敦实） | `grandpa.jpg` | 墨滴、头顶**金色双叶**、**白眉 + 金丝圆框眼镜**、**木质拐杖** | 老顽童、宠孙狂魔、生活智慧担当 |
| **墨妈** | 妈妈·约33岁（**`88%`** 比墨爸略矮半头） | `moma.jpg` | 墨滴、头顶**纯白五瓣小花 + 两片绿叶**、**粉色交叉背带围裙** | 真实老母亲、刀子嘴豆腐心、家庭灵魂 |
| **墨奶奶** | 奶奶·约63岁（**`84%`** 略矮圆润） | `grandma.jpg` | 墨滴、头顶**粉色小花 + 两片黄叶**、**金丝眼镜**、**粉色花边针织披肩** | 投喂专家、温柔护短、家庭润滑剂 |
| **墨仔** | 主角·哥哥·6岁（**`52%`** 到大人腰胸间） | `mozai.jpg` | 小号亮黑墨滴、头顶**两片嫩绿小叶子**、无衣物配饰 | 好奇心爆棚、鬼点子多、护妹暖男 |
| **墨妹** | 妹妹·3岁（**`36%`** 全家最小、约墨仔 2/3） | `momei.jpg` | 最小号墨滴、头顶**1片绿叶 + 粉色蝴蝶结**、**米白波点花边围兜** | 呆萌吃货、哥哥小跟班、童言金句王 |

---

## 二、 四步标准化创作流

1. **选题策划（Topic Selection）**
   - 结合实时爆款检索与五大选题矩阵（鸡飞狗跳日常、隔代育儿碰撞、二胎兄妹名场面、童言无忌科普、情绪自愈与高质量陪伴）。
   - 每集输出 3 个带**心理学双引擎设计**的备选方案。
2. **正文剧本与多平台文案（Story & Copy）**
   - 痛点开篇 → 喜剧放大 → 温情反转/心理干货落地 → 互动彩蛋。
   - 同步输出**小红书 / 微信小绿书 / 抖音图文 / 微信公众号**四平台适配文案。
3. **逐格分镜与生图提示词（Storyboard & Prompts）**
   - 遵循 **Carousel Slide Map** 与 **一格一念头（2 秒扫读）** 原则，拆解 **至少 10 页（推荐 10–12 页）** 竖版分镜，并内置页数硬门禁。
   - 内置 3D Pixar 风格锚点与 6 位角色的精确英文 Prompt，锁定配饰不漂移。
4. **出图与成片交付（Image Generation）**
   - 按每格实际出场角色按需传入对应角色的独立 5 视图参考卡（`resources/characters/*.jpg`），配合同场场景基准图输出统一比例成图并归档至 `episodes/EPxxx_<主题>/`。

---

## 三、 心理学双引擎与 7 大硬依赖自动安装

本技能将以下 **7 个心理学与叙事技能**设为**全流程硬依赖（Hard Dependencies）**——每次创作（选题 / 正文 / 分镜 / 出图）前自动检查，若本地缺失则通过 [ensure_dependencies.ps1](skills/mozai-family-comic/scripts/ensure_dependencies.ps1) 自动从 GitHub 下载安装：

| 硬依赖技能 | 来源仓库 | 全流程参与环节 |
| :--- | :--- | :--- |
| **`child-family-psychology`** | 本仓库 `skills/child-family-psychology` | **Step 1–2**：墨仔(6岁)/墨妹(3岁)分龄校准、双向亲子翻译与育儿工具 |
| **`persuasion`** | [`atpaawej/persuasion`](https://github.com/atpaawej/persuasion) | **Step 1–2**：受众心理四行诊断、情绪重构与绿灯伦理自检 |
| **`viral-hooks`** | [`rediumvex/viral-hooks-skill`](https://github.com/rediumvex/viral-hooks-skill)（170+ Stars） | **Step 1 & 3**：10 大心理学钩子触发器打磨标题与封面 |
| **`carousel-narratives`** | [`yaxeen/storytelling-skills`](https://github.com/yaxeen/storytelling-skills)（47+ Stars） | **Step 2–3**：六大叙事杠杆与滑动图文卡节拍表 |
| **`claude-cognitive-toolkit`** | [`glebis/claude-cognitive-toolkit`](https://github.com/glebis/claude-cognitive-toolkit)（37+ Stars） | **Step 2**：CBT/DBT 情绪调节（Opposite Action + DEAR MAN） |
| **`psychologist-analyst`** | [`rysweet/amplihack`](https://github.com/rysweet/amplihack)（76+ Stars） | **Step 1–2**：三代同堂家庭群体动力学与认知偏差校验 |
| **`devpsych-study-design`** | [`brycewang-stanford/Awesome-Journal-Skills`](https://github.com/brycewang-stanford/Awesome-Journal-Skills)（1.5k+ Stars） | **Step 1–2**：发展心理学分龄严谨度把关 |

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
            └── characters/                          # 各角色独立 5 视图参考卡（按出场角色按需垫图）
                ├── mozai.jpg
                ├── momei.jpg
                ├── mopa.jpg
                ├── moma.jpg
                ├── grandpa.jpg
                └── grandma.jpg
```

---

## 五、 快速使用

将 `skills/` 下的两个技能目录（`mozai-family-comic` 与 `child-family-psychology`）复制到你的 Agent 技能目录（如 `~/.gemini/config/skills/` 或 `.agents/skills/`），然后直接对 AI 说：

- `用 mozai-family-comic 策划第一集`
- `写一集墨仔关于辅导作业/二胎/隔代带娃的漫画`
- `出这一集的分镜和生图提示词`
