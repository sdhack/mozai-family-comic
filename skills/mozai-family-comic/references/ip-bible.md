# 墨仔一家 IP 设定圣经（IP Bible）

## 1. 全局画风锚点（Visual Style）

- **核心风格**：温暖治愈的儿童水粉绘本插画风（Uniform Soft Warm Gouache Children's Picture Book Illustration）+ 光滑可爱的 3D 墨滴角色质感（**严禁混用彩铅颗粒词，防止整套图画风在颗粒感与厚涂感之间摇摆**）。
- **材质与光影**：干净柔和的暖调水粉绘本笔触背景，搭配圆润光滑、带有柔和质感高光的亮黑色水滴/墨滴角色；大而有神的卡通眼睛；画面色彩明快温馨、柔和治愈。同场戏须通过“角色参考图 + 本场首图场景基准图”**双图垫图**锁死房间布局、壁画、灯具与色温。
- **体型轮廓与一致性铁律（Silhouette, Scale & Reference Lock）**：
  - **严格单体连续水滴轮廓（严禁雪人/葫芦/两节体态）**：所有角色身体必须是**上下一体、宽圆底部平滑连续向上收尖成小卷芽的经典水滴/墨滴造型**，**绝不能出现任何腰部收窄、颈部凹陷、分成上下两球堆叠的雪人/葫芦/花生/梨形体态**（哪怕在弯腰、坐姿、拥抱或戴围兜/围裙/领带时，也必须保持单一水滴轮廓不被勒出两节）。
  - **身高比例梯队（严禁透视倒挂）**：严格对齐参考图 `resources/mozai-family-ref.jpg`：墨妹最小（约墨仔 `2/3` 身高），墨仔约为墨爸/墨妈 `1/2` 身高，墨爸略高于墨妈，墨爷爷与墨奶奶与父母同辈等高略微圆润。**成图画面中必须让父母在视觉上明显高大过孩子（约 1.7–2 倍），绝不允许因为孩子靠前、父母靠后而出现“墨仔比妈妈还大”的体型倒挂。**
  - 每次生图提示词必须包含 `strictly matching reference image mozai-family-ref.jpg`、`strictly unified single-piece continuous teardrop silhouette (wide rounded bottom tapering smoothly to a pointed curl top), ZERO waist constriction, ZERO neck indentation, NO snowman stacked-balls shape, NO gourd or peanut two-segment body` 以及角色间的相对大小关系与地面接触点（`feet planted firmly on the floor/chair`）。
- **每格生图提示词标准 4 段式模板（电影级 + 含顶部儿童向文案 + 防漂移安全词）**：
  ```text
  [Top Banner & Picture Book Subtitles] At the top 18% clean pastel cream storybook header, render bold cute rounded Chinese picture-book title "【顶部儿童向趣味文案，≤15字】" with warm dark brown outline. Include clean cream-colored storybook subtitle box at bottom 12% OR cute rounded speech bubbles pointing to speakers for dialogue/narration, never overlapping characters' faces, head leaves or flowers.
  [Picture Book Style & Reference] Uniform soft warm gouache children's picture-book illustration style with clean smooth painterly brushwork, paired with cute glossy smooth black ink-drop characters matching the character art style of reference image mozai-family-ref.jpg (NO heavy rough crayon or grainy colored-pencil scribbles). When a scene reference image is provided as the second image, strictly match the EXACT room art style, color palette, lighting, furniture layout, and props of the second reference image. ALL characters have a strictly unified single-piece continuous teardrop body (wide rounded bottom tapering smoothly to a pointed curl top, ZERO waist constriction, ZERO neck indentation, NO snowman stacked-balls shape, NO gourd or peanut two-segment body, NO human beings, pure ink-drop characters only), big expressive cartoon eyes and thin black arms/legs. Medium-wide storybook framing where characters occupy only 35%-55% of the frame height with generous room environment and breathing room around them (NOT oversized close-up), soft warm lighting, aspect ratio 3:4.
  [Characters & Scale — STRICTLY N CHARACTERS ONLY] There are ONLY N characters in the entire room: (1) ... (2) ... [填入出场角色英文锚点 + 相对身高比例 + 负向防串台约束（如 Mozai: classic bare/simple smooth ink-drop form, NO necktie, NO glasses; Momei: NO glasses; Mo Ma: PURE WHITE five-petal flower (NOT pink flower), NO glasses; Mo Pa: NO glasses）; 严禁点名未出场角色，严禁使用 no clothes / baby / skin 等易触发安全拦截的词汇].
  [Scene Anchor & Physics] [全场戏原样复用的固定 Scene Anchor（固定房间格局/窗格/墙画/桌椅桌布/光源方向 + INDOOR ONLY, NO outdoor grass）、道具位置、角色脚踏实地的接触面、视线朝向与因果动作].
  ```

---

## 2. 角色档案与精确视觉锚点（Character Roster）

> ⚠️ **一致性铁律**：生成任何分镜时，必须把出场角色的**专属头饰与服饰**完整写入提示词，绝不能漏画或画混！

| 角色 | 家庭身份 | 外观与配饰特征（中文核对） | 英文生图锚点（Prompt Snippet） | 性格与故事担当 |
| :--- | :--- | :--- | :--- | :--- |
| **墨仔** | 主角·哥哥（约6岁） | 小号黑色墨滴，头顶**2片嫩绿小叶子**，大眼睛亮晶晶（**无睫毛**），**无任何衣物配饰** | `Mozai, a cute small glossy black ink-drop boy character with a strictly unified single-piece continuous teardrop silhouette, EXACTLY TWO bright green leaves (NOT one leaf, NOT three leaves) sprouting on top of his head, big expressive eyes with NO eyelashes, cheerful smile, simple smooth bare ink-drop form, NO clothes, NO bib, NO apron, NO necktie, NO glasses` | 好奇心爆棚、鬼点子多、爱问“为什么”、偶尔小调皮但超级护妹暖心 |
| **墨妹** | 妹妹（约3岁） | 最小号黑色墨滴，头顶**1片嫩绿小叶 + 粉色蝴蝶结**，**长睫毛**，戴**米黄碎花粉边小围兜** | `Momei, the smallest cute glossy black ink-drop little sister character with a strictly unified single-piece continuous teardrop silhouette, EXACTLY ONE single green leaf (NOT two leaves) and a pink bow on top of her head, cute curved eyelashes, wearing a pastel yellow-and-pink floral scalloped bib, NO necktie, NO apron, NO glasses` | 呆萌吃货、哥哥的忠实小跟班、童言无忌的金句制造机 |
| **墨爸** | 爸爸 | 高大黑色墨滴，头顶**3片翠绿叶子**（**无睫毛**），系**天蓝色领带** | `Mo Pa, a tall glossy black ink-drop dad character with a strictly unified single-piece continuous teardrop silhouette, EXACTLY THREE bright green leaves (NOT two leaves, NOT four leaves, NO four-leaf clover) sprouting on top of his head, big expressive eyes with NO eyelashes, wearing a sky-blue necktie, NO apron, NO bib, NO glasses` | 表面靠谱幽默、实则“带娃猪队友”兼女儿奴，擅长用奇思妙想化解尴尬 |
| **墨妈** | 妈妈 | 黑色墨滴，头顶**1片绿叶 + 1朵纯白五瓣小花**（有花必有叶），**长睫毛**，穿**淡粉色背带围裙** | `Mo Ma, a glossy black ink-drop mom character with a strictly unified single-piece continuous teardrop silhouette, MUST have BOTH: EXACTLY ONE bright green leaf AND ONE pure white five-petal flower with a yellow center side by side on top of her head (NEVER flower without green leaf, NOT pink flower), cute curved eyelashes, wearing a pastel pink apron, NO necktie, NO shawl, NO glasses` | 温柔又真实的当代老母亲（辅导作业也会崩溃），刀子嘴豆腐心，家庭灵魂 |
| **墨爷爷** | 爷爷 | 黑色墨滴，头顶**金黄色3片叶子**，**白色浓眉 + 圆框金丝眼镜**（**无睫毛**），手持**木质拐杖** | `Grandpa Mo, a glossy black ink-drop grandpa character with a strictly unified single-piece continuous teardrop silhouette, EXACTLY THREE golden-yellow leaves (NOT two leaves, NOT four leaves) on top of his head, bushy white eyebrows, round gold-rimmed glasses, NO eyelashes, holding a wooden walking cane, NO shawl, NO apron` | 老顽童、宠孙狂魔、生活智慧担当，常和墨爸上演“父子斗智” |
| **墨奶奶** | 奶奶 | 黑色墨滴，头顶**金黄1叶 + 粉色小花**，**白色眉毛 + 圆框金丝眼镜 + 长睫毛**，穿**粉色花边针织披肩（带白色珍珠扣）** | `Grandma Mo, a glossy black ink-drop grandma character with a strictly unified single-piece continuous teardrop silhouette, MUST have BOTH: ONE golden-yellow leaf AND ONE pink five-petal flower side by side on top of her head, white eyebrows, cute curved eyelashes, round gold-rimmed glasses, wearing a pink scalloped knitted shawl with a white pearl button, NO apron, NO necktie` | 投喂专家（“有一种饿叫奶奶觉得你饿”）、温柔护短、家里的润滑剂 |

---

## 3. 常用生活场景库

1. **阳光草地与童话小屋**（对应全家福主视觉）：蓝天白云、开满小白花的翠绿草地、背景是温馨尖顶木屋。适合开篇、户外游玩、自然科普选题。
2. **墨仔家的温暖客厅/书桌**：浅木色地板、暖黄色台灯、儿童绘本架、小黑板。适合辅导作业、亲子阅读、睡前谈心选题。
3. **墨妈与墨奶奶的快乐厨房**：明亮整洁的灶台、刚出锅的美味点心、彩色小餐盘。适合挑食/吃饭、隔代投喂、生活劳动教育选题。
4. **睡前魔法卧室**：柔和星空小夜灯、软绵绵的小床、毛绒玩偶。适合情绪安抚、晚安故事、亲子告白选题。
