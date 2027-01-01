---
name: mozai-family-comic
description: >-
  Creates multi-platform parenting and family education comic stories starring Mozai (墨仔) and the Ink-Drop Family (墨仔一家). Use this skill whenever the user asks to create a Mozai comic episode, brainstorm parenting comic topics, write story scripts, design storyboards, or generate 3D Pixar-style comic panels for Douyin (抖音图文), Xiaohongshu (小红书), WeChat Image Messages (小绿书), or WeChat Official Accounts (公众号). Follows a strict 4-stage pipeline: Topic Selection -> Story & Multi-Platform Copy -> Storyboard & Prompts -> Image Generation.
---

# 墨仔一家 · 全家爱看亲子教育漫画创作流

本技能以**“墨仔（墨仔一家）”**为核心 IP，打造兼顾**孩子爱看（趣味萌感）+ 爸妈共鸣（育儿痛点/干货）+ 长辈会心一笑（隔代温情）**的爆款亲子教育漫画，一键适配**小红书、微信小绿书、抖音图文、微信公众号**四大平台。

---

## 强制前置硬依赖（Hard Dependencies — 全流程自动检查安装与必调）

> ⚠️ **硬性执行门禁**：每次启动本技能进行**全流程创作（选题 / 正文 / 分镜 / 出图）**之前，**必须**先检查以下 **10 个硬依赖技能**是否全部存在；**若任意 GitHub 托管技能本地缺失，必须先运行 [ensure_dependencies.ps1](./scripts/ensure_dependencies.ps1) 自动下载安装**，然后再通过 `read_file` 加载并让它们参与对应环节的创作与自检（**凡涉及选题策划、正文剧本、标题、对白或多平台文案时，必须强制同时加载并遵循 `/viral-director-copywriter`、`/product-viral-copy` 与 `/zhuque-deai-zh` 的核心规范**）：
>
> | 强依赖技能 | 本地路径 / 缺失时自动安装地址 | 参与全流程的职责 |
> | :--- | :--- | :--- |
> | **`viral-director-copywriter`** | `https://github.com/sdhack/viral-director-copywriter` | **Step 1–3（凡出文案/选题/标题/分镜文案必调）**：加载 [viral-director-copywriter/SKILL.md](../viral-director-copywriter/SKILL.md)（按需调 `references/frameworks-and-hooks.md`、`references/quotes-words-and-qa.md`、`references/writing-creativity-and-ops.md`），执行高频 CEP 场景 + JTBD 阻力 + 最小内核 + 价值正负转换（`- → +`）+ 4U 标题铁律 + 3 套不同触发器黄金开头 + 斯蒂芬·金去 AI 味 5 刀砍 + 事实边界 + 14 项质检与评论区埋点 |
> | **`product-viral-copy`** | `https://github.com/sdhack/product-viral-copy` | **Step 1–3（凡出文案/选题/标题/分镜文案必调）**：加载 [product-viral-copy/SKILL.md](../product-viral-copy/SKILL.md)（按需调 `references/strategy.md`、`references/craft.md`、`references/channels.md` 或 `scripts/cards.py`），执行“任务→阻碍→可证实变化”选一个改变、分开主张与证据、开头两步推进、先定收尾、多平台分别重写、拒绝套路化反转、读者×制作双向验收与年龄/事实边界 |
> | **`persuasion`** | `https://github.com/atpaawej/persuasion` | **Step 1–2**：受众四行心理诊断 → 叙事传输与情绪重构 → **绿灯伦理自检** |
> | **`child-family-psychology`** | `https://github.com/sdhack/mozai-family-comic` (`skills/child-family-psychology`) | **Step 1–2**：墨仔(6岁)/墨妹(3岁)分龄校准 → 双向亲子翻译 → 育儿心理工具锚定 |
> | **`viral-hooks`** | `https://github.com/rediumvex/viral-hooks-skill` | **Step 1 & 3**：用 10 大心理学钩子（Stop-Scroll + Retention）打磨标题与封面首图 |
> | **`carousel-narratives`** | `https://github.com/yaxeen/storytelling-skills` (`skills/carousel-narratives`) | **Step 2–3**：六大叙事杠杆 + Slide Map 滑动节拍表 + 一格一念头（2 秒扫读） |
> | **`claude-cognitive-toolkit`** | `https://github.com/glebis/claude-cognitive-toolkit` | **Step 2**：融入 CBT/DBT 情绪调节（Opposite Action 相反行动 + DEAR MAN 沟通） |
> | **`psychologist-analyst`** | `https://github.com/rysweet/amplihack` (`.claude/skills/psychologist-analyst`) | **Step 1–2**：三代同堂家庭群体动力学分析 + 行为动机与认知偏差校验 |
> | **`devpsych-study-design`** | `https://github.com/brycewang-stanford/Awesome-Journal-Skills` (`Developmental-Psychology-Skills/...`) | **Step 1–2**：发展心理学分龄严谨度把关（避免跨龄行为错位） |
> | **`zhuque-deai-zh`**（本地目录 `yunque-deai-zh`） | `https://github.com/sdhack/yunque-deai-zh` | **Step 1–3（凡出文案/内容必调）**：加载 [yunque-deai-zh/SKILL.md](../yunque-deai-zh/SKILL.md) 协助起稿、对白衔接、多平台文案润色与脱稿去 AI 味自检 |
>
> **条件联动技能**：
> - 涉及长辈/隔代互动时，调用 `renqing-shigu`（[renqing-shigu-skill/SKILL.md](../renqing-shigu-skill/SKILL.md)）把关高情商表达。

创作前同时按需查阅本技能参考文档：
- 角色设定与 3D 视觉锚点：[ip-bible.md](./references/ip-bible.md)
- 对标赛道爆款方法论与平台规格：[viral-playbook.md](./references/viral-playbook.md)
- 心理学双引擎创作框架（含 GitHub 叙事杠杆）：[psychology-framework.md](./references/psychology-framework.md)
- **官方最新版纯米白底人物总参考卡（首选主垫图）**：`resources/family_reference.jpg`（纯米白底「墨仔一家」6 人标准年龄段身高比例合影卡，无草地杂背景、天然锁定 6 人真实身高梯队与 3D 亮黑墨滴质感）。
- 各角色独立 5 视图参考图（用于侧面/背面服饰细节校验，或按本格出场角色裁剪单人正面图合成定制白底垫图）：
  - 墨仔：`resources/characters/mozai.jpg`
  - 墨妹：`resources/characters/momei.jpg`
  - 墨爸：`resources/characters/mopa.jpg`
  - 墨妈：`resources/characters/moma.jpg`
  - 墨爷爷：`resources/characters/grandpa.jpg`
  - 墨奶奶：`resources/characters/grandma.jpg`

---

## 标准四步工作流（严格按顺序推进）

除非用户明确要求“全自动直接出完”，否则每完成一个核心阶段可简要向用户确认方向，确保每集故事都有新意、不撞梗。

### 第一步：爆款选题策划（Topic Selection · 双价值 × 最小内核 × 高频 CEP）

> 🔥 **爆款底层铁律（融合 `/viral-director-copywriter` 与 `/product-viral-copy`，做父母的“互联网嘴替”，拒绝自嗨日记与套路化复述）**：小红书/抖音高赞亲子漫画的本质不是科普教科书，而是**在高频生活进入点（CEP）里精准捕获可观察的育儿冲突，并用“任务 → 阻碍 → 可证实变化”给出立即可抄的解法**。每集必须同时满足以下硬门禁：
> - **先选一个改变 & 分开主张与证据**：先看清谁在带娃/做决定、原办法卡在哪（旧吼法/旧催法为何失灵）、新办法会不会给家长添麻烦；把“育儿主张”与“证据（起始状态 → 实际动作 → 孩子/大人的可读变化）”分开，不靠空话和绝对承诺说服人。
> - **实用价值（有用 → 驱动“收藏” → 算法判定高质量）**：看完立刻能解决某个具体育儿/家庭痛点，给出可直接抄作业的微动作或话术，并写清**适用娃龄与边界条件**（绝不把 6 岁有效的方法夸大成全年龄段通吃）。
> - **情绪价值（有情绪 → 驱动“转发” → 算法判定强传播力）**：反“负面恐惧症”，必须有清晰的**价值负荷正负转换（`- → +`）**与真实细节（崩溃自责、猪队友反差、先扎心后被治愈），让人极度认同“这就是我家”；**严禁平铺直叙的自嗨式流水账日记，也严禁每集套用同一种问句或固定反转模板**。
> - **真实性与事实边界（最高红线）**：内部严格区分已证实事实、可观察证据、家长动机假设与未知项；虚构家庭剧情不得冒充真实新闻当事人或用户亲测，严禁虚构专家、数据、排名与“一定有效/彻底治好”等绝对效果承诺。

1. **先查日历，再查热点（每次新选题、直接出稿、重选题均必做）**
   - **定发布窗口**。读取真实本地日期，以用户指定的发布日期和受众地区优先。未指定时按当天、中国大陆受众、北京时间策划，写明假设。查看前后 7 天及未来 30 天的重要节点，兼顾季节与当地天气、节气与节日、周末及调休、开学放假与期末、家庭出行和作息。用当年日历、官方通知或当地校历核实，区分节日当天和放假安排，避免把某地降雪、某校放假写成全国情况。
   - **查真实讨论**。使用可用联网搜索，分别查「节点＋亲子生活」和「近期家长讨论＋具体场景」。先看近 72 小时，再扩至近 7 天。优先查看小红书、抖音、微博等公开话题原帖或榜单，并参考权威媒体和官方信息。打开原文，核对发布日、事件发生日和相关性。记录检索日、来源名、日期、可点击原文链接与能证实的事实。单条帖子只称个案，只有可核实榜单才能写排名。旧闻翻炒、未证实传言、未成年人隐私与悲剧不借势。
   - **把时机写进冲突**。三个方案各有具体的当下生活场景，尽量分别从季节变化、节日或日程节点、近期热议切入。有可信相关讨论时，至少一案借势，优先作为主推。写清「最近大家在聊什么 → 墨仔一家今天碰上什么麻烦 → 家长能试哪句话」。删掉节日名、热词和装饰后，如果整篇可以原样挪到任何月份，重写起因或反转。比如冬至包饺子，墨仔捏的歪饺子被大人逐个返工，他拿筷子在面皮上盖章，怕下锅后找不到自己包的那只。
   - **核对时效**。提前策划的节日稿注明预热、当天或节后适用期。未来热点无法预知，发布前复查。联网受限、用户要求离线或找不到贴切热点时，注明「热点未核实」或「未找到相关热议」，改用可信的当季生活节点继续出稿，禁止编造热搜、热度或来源。
2. **从五大选题矩阵中轮换切入，并强制拓展“非居家”真实场景**（详见 [viral-playbook.md](./references/viral-playbook.md)）：
   - 五大矩阵：鸡飞狗跳日常 / 隔代育儿碰撞 / 二胎兄妹名场面 / 童言无忌科普脑洞 / 情绪自愈与高质量陪伴。
   - **场景多样化硬性要求（严禁长期宅家）**：故事不能老发生在家里（客厅/卧室/餐桌），必须积极拓展**户外与社会真实场景**（如：超市/便利店、公园/游乐场、地铁/公交车、高铁车厢、医院/牙科诊所、菜市场、幼儿园/学校门口、餐厅、图书馆/书店、周末郊游/冰雪乐园等），每集选题须明确标注**核心发生场景（高频 CEP）**，避免连续多集局限于室内。
3. **输出 3 个备选选题方案**（默认聚焦“普适解痛吸引目标家长而非同行自嗨”，且 3 案切入视角/反转结构互不雷同），每个方案包含：
   - **时机与依据**：每案列出建议发布日期范围、地区、为什么此刻发、热点或节点依据（带日期与链接）、剧情切口和过期后的替换角度。按时效、家庭共鸣、可操作性与新鲜度排序，说明首选理由。依据存入 `01_选题与文案.md` 的编辑区。
   - **一句话候选最小内核（`/viral-director-copywriter` × `/product-viral-copy` 硬标配）**：`给【具体家长人群与娃龄边界】在【高频生活 CEP 场景】解决【具体痛点（原办法卡在哪）】，用【起始状态 → 实际微动作/替代话术 → 肉眼可见的可读变化】让人相信并想照做。`
   - **暂定爆款标题**（符合 4U 原则与 System 1 低负荷抓眼；用具体场景/动作/数字击败空泛形容词；**严禁瞎标题、空洞双关语、纯否定空话；公众号备选标题不用提问钩子**）
   - **双价值爆款设计（硬性指标）**：
     - *情绪价值（为什么让人转发？）*：戳中哪种强烈情绪（替家长说出不敢说的心声/极度认同/破防感动/搞笑吐槽）与清晰的 `- → +` 价值负荷转换？
     - *实用价值（为什么让人收藏？）*：看完立刻能拿去用的 **1 个具体解法/微动作/替代话术**是什么？适用哪一阶段孩子、有什么边界条件？
   - **心理学双引擎设计**（参考 [psychology-framework.md](./references/psychology-framework.md)）：
     - *传播心理机制*：用的是叙事传输、情绪重构还是群体归属？（必须通过“不贩卖焦虑、不制造恶意对立”的绿灯检验）
     - *亲子心理内核*：本集暗含的儿童/家庭心理学知识点（如破裂与修复、情绪命名、有限选择权、隔代高情商沟通等）
   - **出场角色**（明确从墨仔、墨妹、墨爸、墨妈、墨爷爷、墨奶奶中选角，并注明墨仔一家专属视觉/性格记忆点，防止“换别家 IP 也照常成立”）
   - **故事一句话反转 & 最后收口记忆点**（起承转合中的“转”是什么，以及读完后家长能向另一半/家族群复述哪一幕或哪句话）
4. 等待用户选定 1 个选题（若用户未指定或要求直接创作，默认选最具爆款潜力的方案 1）。

---

### 第二步：正文剧本与多平台文案（Story & Copy）

> ✍️ **三技能强制调用与编辑留档协议（`/viral-director-copywriter` × `/product-viral-copy` × `/zhuque-deai-zh`）**：每次产出任何文案（选题、标题、剧本对白、导语、多平台正文、顶栏儿童向文案、结尾小记、互动埋点或改稿）前，**必须实际调用 `read_file` 加载以下三技能（缺失时先跑 [ensure_dependencies.ps1](./scripts/ensure_dependencies.ps1) 从 GitHub 自动安装），缺一不得交稿**：
> 1. **`/viral-director-copywriter`**（`https://github.com/sdhack/viral-director-copywriter`）：严守**事实边界**（不编造亲测/专家/排名/绝对疗效）；提炼最小内核与高频 CEP；**反“负面恐惧症”**，做足 **`- → +` 价值负荷正负转换**；产出 3 套不同心理触发器黄金开头与 4U 标题；执行 **斯蒂芬·金去 AI 味 5 刀砍**（①砍空泛副词换精准动词 ②砍被动语态 ③砍学究术语，禁用赋能/抓手/范式/底层逻辑 ④二稿减重 10% ⑤出声朗读），对白短句 **≤ 20 字/句**，金句全篇只点睛 1–2 次不堆砌；先定**最后 5 秒收口**，严禁“缺乏思想的总结句”；交付前内部过 `references/quotes-words-and-qa.md` 14 项质检。
> 2. **`/product-viral-copy`**（`https://github.com/sdhack/product-viral-copy`）：先选一个改变（原办法卡在哪、新办法会添什么麻烦），按 **“任务 → 阻碍 → 可证实变化”** 推进；**开头分两步**（先用可辨认细节抓注意，再给值得继续看的具体赌注/判据并尽早兑现答案）；**分开主张与证据**，回应家长最可能担心的顾虑与**适用娃龄边界**；**多平台必须分别按平台语境重写**（绝不把同一段文案机械粘贴到四个平台）；需要难题诊断或反查时按需调用 `scripts/cards.py` 取方法卡自检，**内部推演（选书/卡号/分析过程）不外泄给读者**，直接交付干净可用成稿。
> 3. **`/zhuque-deai-zh`**（`https://github.com/sdhack/yunque-deai-zh`）：跟住具体动作与选择、人物接话自然不重复、去掉可平移的泛泛夸奖/机械对仗/空洞段末感悟；公众号与小绿书可编辑正文不用分号、结尾互动至多一问、不自行添加求赞求关注。
> - **编辑区调用留档（必写，不进成稿正文）**：在 `01_选题与文案.md` 的编辑留档区写入简短「三技能协同核验」条目，分别写明本篇实际调用并落实了 `viral-director-copywriter`、`product-viral-copy` 与 `zhuque-deai-zh` 的哪项具体动作、以及改稿/自检修正了什么（严禁只挂技能名空走过场）。

围绕选定选题，死磕**情绪价值（让人想转发）**与**实用价值（让人想收藏）**，坚持**育儿正能量与贴近真实生活的强共鸣方向**（从每天真实发生的带娃小事切入，不贩卖焦虑、不刻意制造家庭对立，用温暖、幽默、有边界又有爱的方式化解冲突）。运用**叙事传输（用故事代替说教）**与**情绪重构（先接住痛点再温柔反转）**，撰写**“两步式强钩子开篇 → 旧办法遇阻与情绪冲突放大（`-`） → 温情反转与可证实变化（`+`）+ 可抄作业微动作落地 → 可复述尾声彩蛋”**的完整故事，要求**口语化、有生活烟火气、有明确观点、去 AI 味、不掉书袋、绝不写无观点的自嗨流水账**（心理学与编导原理留在内部构思里，台前只给戳中人心的生活对话与立刻能用的“人话解法”）。

> 🔥 **爆款文案五大硬指标（高点击 · 高完播 · 高互动 · 双向验收）**：
> - **两步式强钩子（高点击率 CTR）**：首图与前两格先抛可辨认的生活异常/冲突细节停滑，再给具体赌注或判据留存，并尽早用剧情兑现开头承诺；拒绝平铺直叙与空洞悬念。
> - **强节奏与 `- → +` 转换（高完播率）**：15 张图（28–32 幕）每 2–3 张必须有 1 次情绪转折、动作推进、神补刀或旧办法失灵的新变化，让读者一口气滑到底不划走；反模板化，避免每集同一种套路。
> - **克制点睛金句（高转发）**：每篇提炼 **1–2 句可截图转发的扎心/暖心短金句**（≤ 18 字/句，具体有画面感、无爹味说教、不堆砌），自然融入旁白与收口。
> - **可证实微动作与边界（高收藏）**：给出 **1–2 个可直接抄作业的微动作或替代话术**（“别说 X，改说 Y”），在剧情中展示**起始状态 → 实际动作 → 可读变化**，并顺带点明**适用娃龄/边界**（如“对 6 岁娃给任务管用，3 岁娃先用感官转移”），回答读者心里那句“我家娃不吃这套怎么办”。
> - **读者 × 制作双向验收（交付前内部自检）**：
>   - *读者视角*：看完能复述那个具体办法吗？最担心的顾虑和年龄边界讲清了吗？
>   - *制作/IP 视角*：第一格能 1 秒看懂主体与冲突吗？结尾和开头承诺闭环了吗？把墨仔一家换成别家 IP 后，还剩哪些专属视觉与人物记忆点（头顶小叶/小花反应、墨爸缓冲、墨妹神补刀）？

输出结构：
1. **核心故事分幕梗概**：默认采用 **3:4 上下双格分屏**，撰写 **28–32 幕（对应 14–16 张上下双格图，每篇约 15 张）**；若用户明确指定单格竖版，则至少 15–18 幕。每幕写清画面发生的动作、人物对话和旁白，对话要短小精悍（≤ 20 字/句）、适合气泡排版，拒绝单一场景硬水。
2. **多平台适配文案包**（**严禁同一段文案机械复制粘贴**，四平台须按各自算法与阅读习惯**分别重写**；首图或前两页呈现节点带来的具体麻烦，四平台标题、导语或标签自然呼应，避免无关热词堆砌；事实性热点保留出处，虚构家庭情节不得冒充新闻当事人经历）：
   - **小红书 / 微信小绿书**（紧盯 **CES + WILL 种草值：停留/收藏/截图/搜索**）：
     - **4U 爆款标题（3 个备选，≤20字）**：用具体场景/动作/数字直击痛点，禁瞎标题、空洞双关语与纯否定空话（小绿书同步遵守 `/zhuque-deai-zh` 不用提问钩子）。
     - **三段式短正文（180–300字，经 5 刀砍去 AI 味）**：① **第一句直接抛可辨认痛点现场**（绝不铺垫废话）→ ② **旧办法卡壳 + 1 个可抄作业的“人话微动作”与娃龄边界** → ③ **1 句点睛收口 + 1 个自然低门槛互动问句**（小绿书可编辑正文不用分号、不求赞求关注）。
     - **REO 长尾搜索标签 + 评论区埋点（2–3 条）**：5–8 个精准标签（含 `#墨仔一家` `#亲子漫画` 与具体场景长尾词）+ 预设评论区置顶/引导讨论话术（如二选一投票或具象经历接龙）。
   - **抖音图文**（紧盯 **2s 跳出 / 5s 完播 / 收藏 / 复访**）：3 套不同心理触发器的前 3 秒钩子首图文案（标推荐）+ 轻快有节奏的翻页短句（≤ 15 字/句）+ 适配 BGM 情绪建议。
   - **微信公众号**：头条/次条标题备选（3 个，不用提问钩子）+ **手动摘要（≤ 50 字，直击冲突与收获）** + 正文导语与结尾“墨妈/墨爸育儿小记”（150–300 字暖心收口，不用分号、结尾互动至多一问、无空洞感悟；如需排版 HTML 可提示配合 `gzh-design` 技能）。
3. **独立纯净发布稿 `03_发布标题与正文.md`（每集硬性标配，方便直接复制发布）**：单独列出可直接粘贴到四大平台（**微信公众号 / 小红书 / 微信小绿书 / 抖音图文**）后台发布的**标题备选 + 摘要 + 纯净发布正文 + 标签 + 评论区置顶互动**。**严禁**在该文件中混入编辑区推演、选题依据链接、三技能核验记录、分幕梗概、分镜说明或生图提示词，保证打开即可一键复制发布。

---

### 第三步：逐格分镜与生图提示词（Storyboard & Prompts）

遵循 `yaxeen/storytelling-skills` 的 **Carousel Slide Map** 与**一格一念头（2 秒扫读）**原则，**默认采用「3:4 上下双格分屏」版式**，每篇产出 **15 张左右 3:4 竖版图片（硬性下限 ≥ 14 张，推荐 14–16 张，即 28–32 个剧情节拍）**。采用“一套核心漫画 + 平台微调层”策略，无需为不同平台重画多套图。

**默认 3:4 上下双格分屏节拍表（14–16 张图片 / 28–32 格，每篇约 15 张，禁止少于 14 张）**：
- **Page 1（Slide 1–2 · 大字报 Hook 首图 + Stakes 痛点起兴）**：`TOP PANEL` **默认采用大字报融合封面形式**——超大号、高对比 3D 立体两行大字报（占上半格约 50% 视觉面积，奶油白+亮金黄+粗深棕立体描边）并与主角头饰/动作前后叠层融合，底部配 1 句悬念导语，让话题一眼抓人；`BOTTOM PANEL` 交代日常背景与冲突起因（“这就是我家”）。
- **Page 2–6（Slide 3–12 · 冲突发酵与群像神补刀）**：常规应对失灵、萌娃/长辈/路人介入放大喜剧张力、反应特写拆格，每格只放 1 个核心念头。
- **Page 7–11（Slide 13–22 · 预期违背与温情反转）**：打破常规预期，用孩子或长辈视角切换带来破防与温柔和解。
- **Page 12–13（Slide 23–26 · 心理微动作落地）**：把本集核心心理学工具拆成“操作前对比 + 1 句人话版微动作/话术”上下两格及实操反馈（决定收藏率）。
- **Page 14–15+（Slide 27–30+ · Payoff 尾声彩蛋与 CTA，N ≥ 14，推荐 15 张）**：首尾呼应的暖心收尾 + 家庭搞笑小彩蛋 + 评论区互动提问。

> **版式默认铁律（默认 3:4 上下双格分屏）**：
> - **默认模式 · 3:4 上下双格分屏**：每篇必须 **15 张左右** 3:4 竖版图片（硬性下限 ≥ 14 张，推荐 **14–16 张**，即 **28–32 个剧情节拍**），每张图分为 `TOP PANEL`（上半格）与 `BOTTOM PANEL`（下半格）、中间以干净奶油白边横条隔开（`clean horizontal cream-white gutter separating TOP PANEL and BOTTOM PANEL`）；**每张图提示词均须保留完整的不可简写角色硬锁（叶数、配饰、2手2脚、单体水滴轮廓、年龄段身高差）**，并分别标明上下两格各自出场的角色与动作，防止跨格漂移。
> - **备选模式 · 单格竖版**：仅当用户明确指定“单格出图”时使用，产出 15–18 张 3:4 独立画面（每张 1 格）。
以结构化表格或分镜卡输出每一格（Panel 1 ~ Panel N）：
- **景别与电影级分镜构图（控占比·留呼吸感）**：拒绝呆板平面摆拍，也**严禁人物贴脸过大占满画幅**。除极少数情绪特写格外，默认以**28mm–35mm 中全景/全景**为主，**角色主体仅占画面高度的 35%–55%（留足四周场景环境与呼吸感）**；按剧情情绪调度**低角度仰拍**、**过肩双人镜头**、**微倾斜 Dutch Angle**，搭配前景虚化纵深（foreground bokeh）、丁达尔体积光（volumetric sunbeams）与轮廓光（rim lighting）。
- **出场角色、精确特征与剧情同步表情锁（Story-Synced Expression Lock — 严禁“全员笑场”）**：
  - 必须严格核对 [ip-bible.md](./references/ip-bible.md) 中的头顶叶子/花朵/蝴蝶结、眼镜、领带、围裙、披肩、围兜等标志性配饰，**严禁张冠李戴**。
  - **强绑定剧情情绪与面部微表情（覆盖 5 视图默认微笑）**：由于 6 张独立 5 视图参考卡上的角色均为微笑表情，提示词中**严禁只写抽象情绪词（如 `angry` / `sad`）**，必须在每格（及上下双格各自的 `TOP PANEL` / `BOTTOM PANEL`）中显式描写**眉毛角度 + 眼型/泪光 + 嘴型 + 情绪符号**，并在非开心剧情中强制加上 **`NOT smiling, NOT cheerful, OVERRIDE the smiling expression in the 5-view reference sheet`**（例如：生气抓狂写 `furrowed V-shaped eyebrows, glaring eyes, tight frown or shouting mouth, cartoon steam puffs, NOT smiling`；委屈想哭写 `drooping inner-raised eyebrows, glistening teary eyes, quivering downturned mouth, NOT smiling`；心虚慌张写 `wide startled eyes, sweat drop, awkward wavy mouth, NOT smiling`），彻底杜绝“台词在哭/骂人、脸却在笑场”的违和感。
- **画面大字 / 顶部儿童向文案 / 气泡对白**（同样遵循 `/zhuque-deai-zh` 口语自然与去 AI 味标准）：
  - **每张图顶部必含“儿童喜欢的趣味文案”**：简短有画面感、带童趣比喻/拟声词/萌系小悬念（**≤ 12–15 字**，如“小叶子冒烟啦！噗噗噗！”、“肚肚装不下啦，明天再吃！”），让 3–6 岁孩子看图也能听懂、爱看，同时家长秒懂情绪痛点。
  - **气泡对白**：每格不超过 2 句简短口语，保证手机端 2 秒扫读。
- **生图提示词（中英双语，必须直接内嵌顶部文案与四重校验）**：
  每条提示词必须按以下 **4 段式结构** 编写，缺一不可：
  1. **3:4 上下双格分屏、顶部文案与绘本字幕/气泡直出指令（Split-Panel Top Captions & Picture-Book Subtitles）**：
     - 默认在单张 `3:4` 画布中划分为 `TOP PANEL`（上半格）与 `BOTTOM PANEL`（下半格），中间以干净的奶油白色横向分割条隔开（`2-panel vertical split comic layout in 3:4 aspect ratio, divided into TOP PANEL and BOTTOM PANEL by a clean horizontal cream-white gutter`）。
     - 上、下半格各自的顶部约 `15%` 干净奶油色绘本横幅区域直接渲染该格精确中文标题（大号圆润卡通手写体、高对比暖棕色描边、绝不遮挡角色头顶叶子/花朵）。
     - **画面内嵌绘本字幕/气泡**：旁白/金句格在该格底部柔和奶油色绘本字幕条中清晰渲染中文旁白；对话格则在对应说话角色上方留白处加入干净的绘本对话气泡，绝不遮挡五官或头饰。
  2. **单一纯化画风与“独立 5 视图按需垫图 + 同场场景基准锁”（防画风摇摆/防串人/防背面变形）**：
     - **纯化画风锁定**：提示词必须使用统一单一画风 `Uniform soft warm gouache children's picture-book illustration style with clean smooth painterly brushwork, paired with smooth glossy black ink-drop characters strictly matching the provided individual 5-view character reference sheets (front, left 45°, side, right 45°, back) (NO heavy rough crayon or grainy colored-pencil scribbles)`，**严禁混用 `colored-pencil` 等容易导致笔触摇摆的颗粒词**。
     - **纯白底标准参考卡垫图与防串位铁律**：调用 `POST https://790053500.com/v1/images/edits` 垫图时，**首选传入纯米白底标准身高合影卡 `resources/family_reference.jpg`**；若本格仅出场部分角色（如 2–4 人）且需极致防串人，可从 `resources/characters/<角色>.jpg` 独立 5 视图中**仅裁剪本格出场角色的单人正面图，按真实年龄段身高比例横排合成单张纯白底参考图**再通过单字段 `-F "image=@..."` 传入。**严禁把多张完整 5 视图直接堆叠进同一张参考图（会导致画面出现 15–20 个重复墨滴，引发模型注意力过载与配饰串位）**；亦严禁使用旧版带草地背景的全家福。
     - **同场戏场景基准链式垫图（Scene-Ref Chaining）**：同一场戏第 1 张基准图（锁死画风、色温、环境布局、道具与光源）生成确认后，同场后续分镜调用 `/v1/images/edits` 时，在传入**本格出场角色独立 5 视图**的基础上，再追加传入本场基准图 `-F "image=@<本场基准图>"`，并在提示词中声明 `Strictly match BOTH the exact character designs from the provided 5-view character reference sheets (front/side/back) AND the EXACT scene art style, color palette, lighting, environment layout, and props of the last scene reference image`。
     - 反人类化锁定：`ALL characters are cute glossy smooth black ink-drop beings, pure ink-drop characters only, NO human beings`，目标比例 `3:4` 或 `9:16`。
  3. **人物一致性、正向人数锁、体态轮廓锁定与安全词铁律**：
     - **正向锁定出场人数（防全家福串人）**：在 `[Characters & Scale]` 开头必须写明 `STRICTLY N CHARACTERS ONLY — There are ONLY N characters in the scene: (1) ... (2) ...`；**严禁在提示词中点名未出场角色或写 `NO grandpa / NO grandma / discard outdoor meadow`**（实测负向点名会反向唤醒参考图中的多余角色与户外草地）。
     - **人物提示词锁（Verbatim Character Prompt Lock — 严禁缩写或省略）**：每一格的英文提示词中，**必须将 [ip-bible.md](./references/ip-bible.md) 角色表里的完整 `英文生图锚点` 逐字原样复制（Verbatim Copy-Paste）**到 `[Characters & Scale]` 中，**严禁从第 2 格起偷懒缩写成“Mozai (2 leaves)”或省略配饰/负向约束**（如墨爸/墨爷爷必须保留 `NO eyelashes`，墨妈/墨妹必须保留 `cute curved eyelashes`，墨妈必须保留 `MUST have BOTH: ONE pure white five-petal flower with a yellow center AND TWO bright green leaves...` 及 `criss-cross back straps`，墨爷爷必须是 `EXACTLY TWO golden-yellow leaves`，墨奶奶必须是 `ONE pink five-petal flower AND TWO golden-yellow leaves`），确保每张图人物形象细节 100% 一致。
     - **体态轮廓、手脚数量与年龄段身高体型尺度铁律（严禁雪人/葫芦体态，严禁多手多脚也严禁少手少脚，严禁把独立 5 视图画成一样高）**：所有角色必须严格保持参考图中的**单体连续水滴轮廓**（宽圆底部平滑无间断地向上收尖，**绝对禁止出现任何腰部/颈部收窄、上下两球堆叠的雪人/葫芦/花生/梨形体态**）。同时，因为 6 张独立 5 视图在各自画布中为等大展示，**凡多角色同框必须显式写明忽略参考图等大画布、严格按年龄段拉开身高与体量差距**：`IGNORE the uniform canvas size of the separate 5-view reference sheets; strictly render realistic age-appropriate height and body-volume differences: Mo Pa (100%, tallest broad adult dad) > Grandpa Mo (93%, slightly shorter stout elder male) > Mo Ma (88%, adult mom, half a head shorter than Mo Pa) > Grandma Mo (84%, slightly shorter rounded elder female) >> Mozai (52%, 6yo boy reaching an adult's waist/lower chest) > Momei (36%, 3yo toddler, smallest in family, ~2/3 of Mozai's height reaching Mozai's shoulder / adult's mid-thigh); NEVER place kids in closer foreground than adults so kids never look equal to or bigger than adults`。英文提示词中同时必须锁定：`strictly unified single-piece continuous teardrop body (wide rounded bottom tapering smoothly to a pointed curl top), ZERO waist constriction, ZERO neck indentation, NO snowman stacked-balls shape, NO gourd or peanut two-segment body, EXACTLY TWO arms/hands (one left, one right) and TWO legs/feet (one left, one right) per character — NEVER extra arms/hands/legs/feet, NEVER missing arms/hands/legs/feet, strictly matching reference silhouette`。
     - **生图安全词规范**：英文提示词中若触发图生图安全审核误拦截（`content_policy_violation`），将 `bare ink-drop form` 与 `NO clothes` 替换为 `simple smooth ink-drop form`，将 `baby` / `skin` 替换为 `little sister` / `glossy ink-drop surface`，并将拉扯动作词（如 `tugging`）改为温和交互词（如 `pointing happily / calling out to`）。
  4. **物理性、场景与文案强一致锁（Scene-Copy Alignment）及空间逻辑**：
      - **场景与文案 100% 强一致锁**：每一格（含上下双格的 `TOP PANEL` 与 `BOTTOM PANEL`）的画面场景、背景道具与天气/时段，必须与该格的顶部文案、旁白及对话气泡严格吻合（例如文案写超市货架、公园滑梯、地铁车厢或医院候诊区，画面就必须真实呈现对应场景，**严禁文案在外面、画面却偷懒锁在家里客厅**）。
      - **同场戏固定场景锚点（Scene Anchor Lock）**：同一场戏必须在脚本开头先写死 1 段固定 `Scene Anchor` 英文短句（根据本场实际发生地锁定室内房间布局 **或** 超市/公园/地铁/医院/餐厅等户外与公共场景的建筑、道具、地面与光源），**本场戏每一格提示词原样复用该 `Scene Anchor`**，严禁前一格方木桌无桌布、后一格变圆桌格子布；**仅当本场戏确实发生在室内时**才加 `INDOOR ... ONLY, NO outdoor grass or meadow`，若发生在户外/公共场所则严禁套用室内客厅锚点；若剧情发生跨地点转场（如从家里到公园），必须切换对应的 `Scene Anchor`。
     - **同场戏固定场景锚点（Scene Anchor Lock）**：同一场戏必须在脚本开头先写死 1 段固定 `Scene Anchor` 英文短句（锁定固定房间布局、窗格位置、墙面挂画、餐桌样式与桌布、光源方向），**本场戏每一格提示词原样复用该 `Scene Anchor`**，严禁前一格方木桌无桌布、后一格变圆桌格子布；室内戏必加 `INDOOR ... ONLY, NO outdoor grass or meadow`。
     - **人物画幅占比上限**：在提示词中显式声明 `medium-wide framing, characters occupy only 35%-55% of the frame height with generous room environment and breathing room around them`，避免角色过大挤爆画面。
     - **脚踏实地、因果与视线连贯**：写明每个角色的物理支撑点（如 `standing firmly on wooden floor` / `sitting solidly on dining chair`），视线朝向对话对象（`looking at...`），昼夜光线与道具状态前后一致。

---

### 第四步：出图与成片交付（Image Generation & Delivery）

1. **视觉一致性策略（按出场角色传入独立 5 视图）**：
   - 调用自定义生图通道 `POST https://790053500.com/v1/images/edits`（`model=gpt-image-2`，Windows PowerShell 使用 `curl.exe`）逐张生成漫画分镜图时，**严格按本格实际出场角色传入对应的独立 5 视图**（`resources/characters/mozai.jpg`、`momei.jpg`、`mopa.jpg`、`moma.jpg`、`grandpa.jpg`、`grandma.jpg`，绝不再使用旧版单张全家福人物卡）；同场第 2 格起同步追加传入本场首张场景基准图，并在提示词中锁定每个墨滴角色的外观特征与相对身高比例。
   - **Windows PowerShell 5.1 防坑与双分支解析**：编写批量出图 `.ps1` 脚本时，**严禁在双引号字符串内出现中文弯引号 `“` `”`**（PowerShell 5.1 会将其误解析为字符串定界符导致语法报错），中文引号统一用 `「` `」` 代替；解析 API 响应时必须同时兼容 `data[0].b64_json` 与 `data[0].url` 两种返回格式，防止写出空文件。
   - **防配饰串位、同地平线比例锁与单图精准局部修复（EP014 实战铁律）**：
     - **单格优先 ≤ 2 人核心对手戏**：使用 6 人合影参考卡垫图时，单格出场 ≥ 3 人极易触发配饰串位（如墨仔串戴墨爸蓝领带/墨妈小粉围裙、墨妹变迷你墨妈），分镜应优先拆分为单格 2 人对手戏，并在墨仔锚点显式加固 `ZERO blue necktie, ZERO pink apron, ZERO bib`，墨妹锚点加固 `ZERO white flower, ZERO pink apron`。
     - **同地平线站位与绝对身高锁**：多大人同框（如墨爷爷 + 墨妈）必须显式写明 `standing on the SAME horizontal ground line, NEARLY EQUAL ADULT HEIGHT (Grandpa Mo slightly taller than Mo Ma — NEVER draw Grandpa smaller than Mo Ma)`；3 岁墨妹必须显式写明 `VERY TINY, only ~38% of adult height reaching adult's knee/mid-thigh`。
     - **单图精准局部修复（Single-Image Surgical Edit）**：当某张图整体构图、比例、文字已达标，仅存在 1 处局部缺陷（如单角色串戴领带、少画叶子或上半格人物错位）时，**直接只传该张成品图本身**（不传 6 人全家福）调用 `/v1/images/edits` 并声明 `Keep EVERYTHING 100% IDENTICAL, ONLY make ONE edit`，避免整图重绘引入新串饰。
   - 若用户希望自己用即梦 / Midjourney 出图，则直接提供可直接复制的完整提示词包、对应角色 5 视图清单与排版尺寸指南。
2. **微信公众号头条封面硬规范（严格 `2.35:1` 大字报融合构图）**：
   - 当用户要求生成公众号封面（`cover.png`）时，**必须输出严格 `2.35:1` 像素比例**（如 `1448×616`、`1536×654` 或 `900×383`），严禁直接交付 `3:2` 或 `16:9` 原图。
   - **大字报左右融合构图铁律（防上下裁切）**：由于 `2.35:1` 画幅极宽扁，**严禁上下堆叠大字+人物**（裁切时必然切头或切字）。必须采用 **「左人物（45%）+ 右超大号 3D 立体大字报（55%）」** 融合构图——大字报分 2–3 行占满右侧高度（奶油白 + 亮金黄高对比配色 + 粗深棕立体描边），左侧墨仔一家与大字边缘通过举手指向、头饰/闪光动效自然交错融合。
   - **两步防裁切工艺**：① 调用 `gpt-image-2`（`size=1536x1024`）时，提示词显式要求将「左人物 + 右大字报」完整排版在**画布正中 `56%` 高度条带内**（顶部 `22%` 留纯蓝天/背景，底部 `22%` 留地面/前景延伸）；② 生成后立即用 Python Pillow 居中精准裁切为严格 `2.35:1`（`th = int(round(w / 2.35))`），并用 `read_file` 目视复检确认零裁字、零裁头饰。
3. **文件归档规范**：
   - 在当前工作区下建立单集文件夹：`episodes/EP<编号>_<简短主题>/`
   - 保存 `01_选题与文案.md`（含编辑区依据、分幕梗概与核验留档）、`02_分镜脚本与提示词.md`、**`03_发布标题与正文.md`（独立纯净发布稿：仅含各平台标题、摘要、发布正文、标签与评论区置顶话术，零内部推演与提示词杂项）**、头条封面 `cover.png`（严格 `2.35:1`）以及生成的分镜图片 `panel_01.png` ~ `panel_15.png`（或 `panel_0N.png`，**默认 3:4 上下双格分屏 N ≈ 15，硬性下限 N ≥ 14**；若用户指定单格模式则 N ≥ 15）。
4. **成片强制质检清单（六重门禁）**：
   - **时效复核**：交稿前对照计划发布日期检查季节、节日、校历、热议来源和场景。跨日复用时重新核实，过期则更新起因、标题和标签。
   - **双价值与爆款文案门禁（三技能联合验收）**：必须同时检视“情绪价值（让人感动/极度认同/想转发）”与“实用价值（看完立刻能解决痛点/想收藏）”，并核对：
     - 已实际调用并遵循 `/viral-director-copywriter`（`https://github.com/sdhack/viral-director-copywriter`）、`/product-viral-copy`（`https://github.com/sdhack/product-viral-copy`）与 `/zhuque-deai-zh` 完成创作与脱稿去 AI 味自检（斯蒂芬·金 5 刀砍、无空泛副词与学究术语、公众号/小绿书无分号与无提问标题钩子），且在 `01_选题与文案.md` 编辑区留有「三技能协同核验」实际调用记录；
     - 事实边界与娃龄边界清晰（不虚构专家/数据/绝对效果，不把 6 岁办法硬套到 3 岁全龄）；
     - 具备清晰的“最小内核（起始状态 → 实际动作 → 可读变化）”与 `- → +` 价值负荷正负转换、两步式强钩子、每 2–3 张有转折、1–2 句克制短金句、1–2 个可抄作业干货、多平台分别重写（含公众号手动摘要与小红书评论区埋点）；
     - 通过读者 × 制作双向验收（读者能复述办法、顾虑有回应、墨仔一家专属记忆点突出、无内部推演外泄），凡自嗨式日记、无观点流水账或套路化雷同反转一律淘汰重写。
   - **页数硬门禁**：**默认采用 3:4 上下双格分屏**，每篇必须产出 **15 张左右（硬性下限 ≥ 14 张，推荐 14–16 张，即 28–32 个剧情节拍）**；仅当用户明确指定单格竖版时，产出 **至少 15 张**（`panel_01.png` ~ `panel_15.png+`），严禁少于对应下限。
   - **顶部儿童向文案门禁**：每一格生图提示词中必须直接内嵌顶部儿童向中文文案及顶部留白排版指令，且文字清晰不压头饰。
   - **人物一致性、严格两手两脚（不多不少）、零雪人体型与头饰零容忍打回门禁**：全员严格按照 6 张独立 5 视图人物卡生成：**严格只有 2 只手与 2 只脚（既严禁 3 只手/3 只脚等多手多脚，也严禁 1 只手/1 只脚等少手少脚）**；严格保持**单体连续饱满水滴轮廓（宽圆底向上平滑收尖，严禁任何雪人上下两球堆叠、葫芦束腰、颈部凹陷等与 IP 人物 5 视图不一致的体态，出现即重绘）**；**年龄段身高与整体体量必须严格符合家庭 6 人尺度梯队（墨爸 100% > 墨爷爷 93% 略矮敦实 > 墨妈 88% > 墨奶奶 84% 略矮圆润 >> 墨仔 52% 六岁儿童到大人腰胸间 > 墨妹 36% 三岁幼童最小约墨仔 2/3），严禁因独立 5 视图等大而把全家画成一样高，更严禁孩子比大人大或妹妹比哥哥大**；每张图生成后必须逐个核对头饰数量、颜色与前后视图细节：**墨仔=2片绿叶（无衣物、不戴眼镜）**；**墨妹=1片绿叶+粉色蝴蝶结+米白彩色波点花边围兜（背面系蝴蝶结、不戴眼镜）**；**墨爸=3片绿叶+天蓝领带及绕颈蓝带（不戴眼镜）**；**墨妈=1朵纯白五瓣黄心花+左右2片绿叶+淡粉正面口袋交叉背带围裙（背面交叉带带方扣、有花必有双叶、花必须纯白、不戴眼镜）**；**墨爷爷=金色双叶（2片金黄叶）+白色浓眉+圆框金丝眼镜+木质拐杖**；**墨奶奶=粉色五瓣小花+两片金黄叶+白色眉毛+圆框金丝眼镜+粉色白色花边针织披肩（带白色珍珠扣）**。**只要发现任意角色身高体量违背年龄段尺度（如大人小孩一样高、墨仔比妈妈大）、少 1 片叶、多 1 片叶、有花无叶、花朵变色或背面服饰错位，必须立即对该张图执行局部重绘修复，绝不带瑕疵交付。**
   - **物理、场景与文案一致性、表情剧情呼应与画幅占比门禁**：同场戏所有分镜复用同一固定 `Scene Anchor`（环境、道具、桌布、光源前后一致），**且每格画面场景必须与该格文案/对话 100% 吻合（严禁文案写户外/公共场所、画面却画在家里）**；人物占比控制在 **35%–55%** 留足环境空间（不贴脸占满）；无悬空/穿模，视线朝向与昼夜光线连贯；**每格人物的眉毛、眼神、嘴型必须与当格剧情和台词情绪严格呼应（生气/委屈/慌张格绝不允许出现违和的“默认微笑/笑场”，发现即重绘）**。
   - **安全区门禁**：封面核心主体与文字处于画面中央安全区，避免被公众号/小绿书裁切。
   - **独立发布稿门禁**：单集目录下必须单独生成 `03_发布标题与正文.md`，仅保留可直接复制发布的各平台标题、摘要、纯净正文、标签与评论区互动，严禁混入编辑依据、三技能核验日志、分幕梗概或生图提示词。
