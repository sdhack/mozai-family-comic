# 墨仔一家 IP 设定圣经（IP Bible）

## 1. 全局画风锚点（Visual Style）

- **核心风格**：温暖治愈的儿童水粉绘本插画风（Uniform Soft Warm Gouache Children's Picture Book Illustration）+ 光滑可爱的 3D 墨滴角色质感（**严禁混用彩铅颗粒词，防止整套图画风在颗粒感与厚涂感之间摇摆**）。
- **材质与光影**：干净柔和的暖调水粉绘本笔触背景，搭配圆润光滑、带有柔和质感高光的亮黑色水滴/墨滴角色；大而有神的卡通眼睛；画面色彩明快温馨、柔和治愈。同场戏须通过“**本格出场角色独立 5 视图 + 本场首图场景基准图**”多图垫图，锁死角色正/侧/背面特征与房间布局、壁画、灯具、色温。
- **体型轮廓与一致性铁律（Silhouette, Scale & 5-View Reference Lock）**：
  - **独立 5 视图按需垫图（已废弃旧版单张全家福人物卡）**：每位角色均配备独立的 `正面 / 左45度 / 侧面 / 右45度 / 背面` 5 视图参考卡（存放于 `resources/characters/`）。生成任意分镜时，**只传入本格实际出场角色的 5 视图**，既从源头消除全家福串人问题，又保证任意角度（尤其是侧面与背面服饰细节）严格一致。
  - **严格单体连续水滴轮廓（严禁雪人/葫芦/两节体态）**：所有角色身体必须是**上下一体、宽圆底部平滑连续向上收尖成小卷芽的经典水滴/墨滴造型**，**绝不能出现任何腰部收窄、颈部凹陷、分成上下两球堆叠的雪人/葫芦/花生/梨形体态**（哪怕在弯腰、坐姿、拥抱或戴围兜/围裙/领带/披肩时，也必须保持单一水滴轮廓不被勒出两节）。
  - **独立 5 视图“等大陷阱”预警与年龄段身高体型尺度铁律（Age-Based Height & Volume Scale — 严禁画成同身高）**：
    - ⚠️ **核心防呆提醒**：由于 6 位角色的独立 5 视图在各自画布中都是单人满画幅等大展示，生图模型极易误以为全家人一样高、一样大！**因此凡是 2 人及以上同框，提示词中必须显式声明 `IGNORE the uniform canvas size of the separate 5-view reference sheets; strictly render realistic age-appropriate height and body-size differences`**，并严格执行下方 **6 人年龄段身高与体积尺度表**（等比缩放整体体量，不仅要身高有差，胖瘦体积也要同步成比例，严禁大人拉成细长条或小孩吹成大气球）：
    - **家族 6 人年龄段身高与体型梯队（以墨爸 = `100%` 为基准）**：
      1. **墨爸（约 35 岁·成年男性）**：**`100%`（1.00x，全家族最高最宽厚）** — 挺拔魁梧的成年大水滴体型，比墨妈高约半头。
      2. **墨爷爷（约 65 岁·长辈男性）**：**`92%–95%`（约 0.93x）** — 比墨爸略矮一点、体型更敦实圆润（符合长辈年龄特征），木拐杖齐腰高。
      3. **墨妈（约 33 岁·成年女性）**：**`88%–90%`（约 0.88x）** — 成年女性标准身高，比墨爸略矮半头、轮廓更柔和，高度约为墨仔的 **1.7x–1.8x**。
      4. **墨奶奶（约 63 岁·长辈女性）**：**`83%–85%`（约 0.84x）** — 比墨妈与墨爷爷略矮、体型最慈祥圆润，明显高于两个孩子。
      5. **墨仔（6 岁·儿童哥哥）**：**`50%–55%`（约 0.52x）** — 约为墨爸身高的一半，头顶（不含叶子）约到墨爸腰部 / 墨妈腰胸之间；整体体积约为大人的 `1/4–1/3`，明显比大人小一圈，但明显比墨妹高大。
      6. **墨妹（3 岁·幼童妹妹）**：**`35%–38%`（约 0.36x，全家族最小最萌）** — 约为墨仔身高的 `2/3`、约为墨爸的 `1/3`，头顶（不含叶子）仅到墨仔肩膀 / 墨妈大腿中部；整体体积迷你娇小。
    - **严禁透视倒挂**：绝不允许因为把孩子摆在近景、大人摆在远景，而导致画面最终视觉上出现“墨仔/墨妹和大人差不多大、甚至比妈妈/奶奶还大”的错觉。
  - 每次生图提示词必须包含 `strictly matching the provided individual 5-view character reference sheets (front, left 45°, side, right 45°, back)`、`IGNORE the uniform canvas size of the separate 5-view reference sheets; strictly render realistic age-appropriate height and body-size differences`、`strictly unified single-piece continuous teardrop silhouette (wide rounded bottom tapering smoothly to a pointed curl top), ZERO waist constriction, ZERO neck indentation, NO snowman stacked-balls shape, NO gourd or peanut two-segment body` 以及本格出场角色间的精确相对身高比与地面接触点（`feet planted firmly on the floor/chair`）。
- **每格生图提示词标准 4 段式模板（电影级 + 含顶部儿童向文案 + 防漂移安全词）**：
  ```text
  [Top Banner & Picture Book Subtitles] At the top 18% clean pastel cream storybook header, render bold cute rounded Chinese picture-book title "【顶部儿童向趣味文案，≤15字】" with warm dark brown outline. Include clean cream-colored storybook subtitle box at bottom 12% OR cute rounded speech bubbles pointing to speakers for dialogue/narration, never overlapping characters' faces, head leaves or flowers.
  [Picture Book Style & Reference] Uniform soft warm gouache children's picture-book illustration style with clean smooth painterly brushwork, paired with cute glossy smooth black ink-drop characters strictly matching the exact designs (front, 45°, side, and back views) in the provided individual 5-view character reference sheets (NO heavy rough crayon or grainy colored-pencil scribbles). When a scene reference image is provided as the last image, strictly match the EXACT room art style, color palette, lighting, furniture layout, and props of that scene reference image. ALL characters have a strictly unified single-piece continuous teardrop body (wide rounded bottom tapering smoothly to a pointed curl top, ZERO waist constriction, ZERO neck indentation, NO snowman stacked-balls shape, NO gourd or peanut two-segment body, NO human beings, pure ink-drop characters only), big expressive cartoon eyes and thin black arms/legs. Medium-wide storybook framing where characters occupy only 35%-55% of the frame height with generous room environment and breathing room around them (NOT oversized close-up), soft warm lighting, aspect ratio 3:4.
  [Characters & Scale — STRICTLY N CHARACTERS ONLY] IGNORE the uniform canvas size of the separate 5-view reference sheets; strictly render realistic age-appropriate height and body-volume differences (Mo Pa 100% > Grandpa Mo 93% > Mo Ma 88% > Grandma Mo 84% >> Mozai 52% [6yo] > Momei 36% [3yo]). There are ONLY N characters in the entire room: (1) ... (2) ... [填入出场角色完整英文锚点 + 本格角色间的具体参照高度关系（如 Mozai's head reaches Mo Ma's waist; Momei's head reaches Mozai's shoulder）+ 负向防串台约束; 严禁点名未出场角色，严禁使用 no clothes / baby / skin 等易触发安全拦截的词汇].
  [Scene Anchor & Physics] [全场戏原样复用的固定 Scene Anchor（固定房间格局/窗格/墙画/桌椅桌布/光源方向 + INDOOR ONLY, NO outdoor grass）、道具位置、角色脚踏实地的接触面、视线朝向与因果动作].
  ```

---

## 2. 角色档案与精确视觉锚点（Character Roster）

> ⚠️ **一致性铁律**：生成任何分镜时，必须把出场角色的**专属头饰与服饰**完整写入提示词，绝不能漏画或画混！

| 角色 | 独立 5 视图参考卡 | 年龄与身高尺度 | 外观与配饰特征（中文核对） | 英文生图锚点（Prompt Snippet） | 性格与故事担当 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **墨仔** | `resources/characters/mozai.jpg` | 哥哥·6岁儿童<br>**`52%` 高度**（约墨爸一半、到墨妈腰胸间） | 小号黑色墨滴，头顶卷芽长出**两片嫩绿小叶子**，大眼睛亮晶晶，**无任何衣物配饰** | `Mozai (matching mozai.jpg 5-view sheet, 6-year-old boy scale: ~52% of adult dad height, clearly small child body volume reaching an adult's waist/lower chest, larger than 3yo Momei), a cute small glossy black ink-drop boy character with a strictly unified single-piece continuous teardrop silhouette and curled tip, EXACTLY TWO bright green leaves (NOT one leaf, NOT three leaves) sprouting on top of his head, big expressive dark brown eyes, cheerful smile, simple smooth ink-drop form, NO bib, NO apron, NO necktie, NO glasses` | 好奇心爆棚、鬼点子多、爱问“为什么”、偶尔小调皮但超级护妹暖心 |
| **墨妹** | `resources/characters/momei.jpg` | 妹妹·3岁幼童<br>**`36%` 高度**（全家族最小，约墨仔 `2/3`、到墨妈大腿中部） | 最小号迷你黑色墨滴，头顶卷芽长出**1片嫩绿小叶 + 粉色蝴蝶结**，**长睫毛**，戴**米白色彩色波点花边围兜**（背面系白色小蝴蝶结） | `Momei (matching momei.jpg 5-view sheet, 3-year-old toddler girl scale: ~36% of adult dad height, tiniest and smallest body volume in the entire family, ~2/3 of Mozai's height reaching Mozai's shoulder / adult's mid-thigh), the smallest cute glossy black ink-drop little sister character with a strictly unified single-piece continuous teardrop silhouette and curled tip, EXACTLY ONE single bright green leaf (NOT two leaves) and a cute pink bow at the base of the leaf on top of her head, cute curved eyelashes, wearing a cream-white scalloped bib with pastel colorful polka dots (tied in a small white bow at the back), NO necktie, NO apron, NO glasses` | 呆萌吃货、哥哥的忠实小跟班、童言无忌的金句制造机 |
| **墨爸** | `resources/characters/mopa.jpg` | 爸爸·约35岁成年男性<br>**`100%` 基准高度**（全家族最高最宽厚） | 高大宽厚黑色墨滴，头顶卷芽长出**三片翠绿叶子**（**无睫毛**），系**天蓝色领带**（带绕颈一圈天蓝色领带带） | `Mo Pa (matching mopa.jpg 5-view sheet, tallest adult dad scale: 100% baseline height and largest broad adult body volume, ~half a head taller than Mo Ma and ~2x taller than 6yo Mozai), a tall glossy black ink-drop dad character with a strictly unified single-piece continuous teardrop silhouette and curled tip, EXACTLY THREE bright green leaves (NOT two leaves, NOT four leaves, NO four-leaf clover) sprouting on top of his head, big expressive eyes with NO eyelashes, wearing a sky-blue necktie with a matching sky-blue band wrapping around the body, NO apron, NO bib, NO glasses` | 表面靠谱幽默、实则“带娃猪队友”兼女儿奴，擅长用奇思妙想化解尴尬 |
| **墨妈** | `resources/characters/moma.jpg` | 妈妈·约33岁成年女性<br>**`88%` 高度**（比墨爸略矮半头、明显高于孩子 1.7x） | 成年女性黑色墨滴，头顶卷芽长出**1朵纯白五瓣黄心小花 + 左右2片绿叶**（有花必有双叶），**长睫毛 + 淡腮红**，穿**淡粉色交叉背带围裙**（正面有口袋、背面交叉背带带方扣） | `Mo Ma (matching moma.jpg 5-view sheet, adult mom scale: ~88% of Mo Pa's height, slightly shorter and slimmer than Mo Pa, clearly ~1.7x taller and much larger in body volume than 6yo Mozai), a glossy black ink-drop mom character with a strictly unified single-piece continuous teardrop silhouette and curled tip, MUST have BOTH: ONE pure white five-petal flower with a yellow center AND TWO bright green leaves (one on each side) on top of her head (NEVER flower without green leaves, NOT pink flower), cute curved eyelashes and soft rosy cheeks, wearing a pastel pink apron with a front pocket and criss-cross back straps with a square buckle, NO necktie, NO shawl, NO glasses` | 温柔又真实的当代老母亲（辅导作业也会崩溃），刀子嘴豆腐心，家庭灵魂 |
| **墨爷爷** | `resources/characters/grandpa.jpg` | 爷爷·约65岁长辈男性<br>**`93%` 高度**（略低于墨爸、略显敦实圆润） | 敦实圆润长辈黑色墨滴，头顶卷芽长出**金色双叶（2片金黄叶子）**，**白色浓眉 + 圆框金丝眼镜**（**无睫毛**），手持**木质拐杖** | `Grandpa Mo (matching grandpa.jpg 5-view sheet, elder grandpa scale: ~93% of Mo Pa's height, slightly shorter and gently stouter/rounder than Mo Pa, clearly much taller and larger than the kids), a glossy black ink-drop grandpa character with a strictly unified single-piece continuous teardrop silhouette and curled tip, EXACTLY TWO golden-yellow leaves (NOT one leaf, NOT three leaves) sprouting on top of his head, bushy white eyebrows, round gold-rimmed glasses, NO eyelashes, holding a brown wooden walking cane, NO shawl, NO apron` | 老顽童、宠孙狂魔、生活智慧担当，常和墨爸上演“父子斗智” |
| **墨奶奶** | `resources/characters/grandma.jpg` | 奶奶·约63岁长辈女性<br>**`84%` 高度**（略低于墨妈与墨爷爷、慈祥圆润） | 慈祥圆润长辈黑色墨滴，头顶卷芽长出**1朵粉色五瓣黄心小花 + 两片金黄叶子**，**白色眉毛 + 圆框金丝眼镜**，穿**粉色针织披肩**（带白色扇贝花边与正面白色珍珠扣） | `Grandma Mo (matching grandma.jpg 5-view sheet, elder grandma scale: ~84% of Mo Pa's height, slightly shorter and more warmly rounded than Mo Ma and Grandpa Mo, clearly much taller and larger than the kids), a glossy black ink-drop grandma character with a strictly unified single-piece continuous teardrop silhouette and curled tip, MUST have BOTH: ONE pink five-petal flower with a yellow center AND TWO golden-yellow leaves on top of her head, white eyebrows, round gold-rimmed glasses, wearing a pink knitted shawl with a white scalloped trim and a white pearl button in front, NO apron, NO necktie` | 投喂专家（“有一种饿叫奶奶觉得你饿”）、温柔护短、家里的润滑剂 |

---

## 3. 常用生活场景库

1. **阳光草地与童话小屋**：蓝天白云、开满小白花的翠绿草地、背景是温馨尖顶木屋。适合开篇、户外游玩、自然科普选题。
2. **墨仔家的温暖客厅/书桌**：浅木色地板、暖黄色台灯、儿童绘本架、小黑板。适合辅导作业、亲子阅读、睡前谈心选题。
3. **墨妈与墨奶奶的快乐厨房**：明亮整洁的灶台、刚出锅的美味点心、彩色小餐盘。适合挑食/吃饭、隔代投喂、生活劳动教育选题。
4. **睡前魔法卧室**：柔和星空小夜灯、软绵绵的小床、毛绒玩偶。适合情绪安抚、晚安故事、亲子告白选题。
