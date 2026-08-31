# Character DNA Card

v2.2 — 角色 DNA 档案模板。角色选定后建立，作为后续所有延展创作的唯一参考。

---

## 1. 用途

角色从海选板选定后，必须建立一张完整的 DNA 卡。当用户要求放大、动作延展、表情包、文章配图时，始终以此卡为准，不得重新设计核心元素。

---

## 2. DNA 卡字段说明

| 字段 | 说明 | 锁定性 |
|------|------|--------|
| 编号 | 海选板中的格子编号（01-25） | 🔒 永久 |
| 视觉真源 | 海选板文件、画布尺寸、格子裁图路径、SHA-256 | 🔒 永久 |
| 角色名称 | 原创名字，参考命名规则 | 🔒 确定后锁定 |
| 主体类别 | 动物/植物/食物/物品/抽象生物... | 🔒 永久 |
| 身体拓扑 | 头型、身体结构、四肢比例、特殊结构 | 🔒 永久 |
| 头身比 | 1:1 / 1:2 / 1:3 / 1:4 等 | 🔒 永久 |
| 五官系统 | 眼型、嘴型、鼻型、脸型、五官密度 | 🔒 永久 |
| 职业身份 | 社会职业 | 🔒 永久 |
| 人格关键词 | 3-5 个性格描述词 | 🔒 永久 |
| 整体视觉指导 | 15-30 字：谁 + 核心状态/主隐喻 + 整体感觉 | 🔒 永久 |
| 服装系统 | 基础服装廓形描述，永久配件 | 🔒 核心件锁定 |
| 主钩 | 从整体视觉指导自然推出的唯一核心轮廓钩 | 🔒 永久 |
| 辅助细节 | 可选，仅用于强化主钩 | 🔒 永久 |
| 主隐喻 | 角色的唯一主隐喻；真人格主轴时可写“无” | 🔒 永久 |
| 视觉禁区 | 与主轴冲突、后续不得加入的元素 | 🔒 永久 |
| 视觉风格 | 风格 ID + 风格名称 | 🔒 永久 |
| 主色板 | 2-4 种主色 + 常用背景色 | 🔒 永久 |
| Prompt 语言片段 | 可直接使用的风格语言快取 | 🔒 永久 |
| 可变属性 | 动作、表情、临时道具、场景 | 🔓 可扩展 |

---

## 3. DNA 卡模板

复制以下模板，填入具体信息：

```
=== CHARACTER DNA CARD ===

编号：[01-25]
视觉真源：board_id=[追加]；board=[追加]；canvas=[追加]；selected-cell=[追加]；SHA-256=[追加]
角色名称：[追加]
主体类别：[追加]

头身比：[追加]
身体拓扑：[追加]
五官系统：[追加]

职业身份：[追加]
人格关键词：[追加, 追加, 追加]
整体视觉指导：[15-30字，谁 + 核心状态/主隐喻 + 整体感觉]
服装系统：[追加]

主钩：[追加]
辅助细节：[追加（可选）]

主隐喻：[追加或“无”]
视觉禁区：[不得加入的元素；例如发光碎片、厚重装备、第二套材质语言]
视觉风格：[风格 ID] | [风格名称]
主色板：[颜色 1] + [颜色 2] + [颜色 3] / 常用背景色: [追加]

Prompt 语言片段：
[风格语言] [2D/3D] illustration of an anthropomorphic [TYPE] mascot character. [BODY STRUCTURE]. [COSTUME]. [MEMORY HOOKS]. [FACE SYSTEM]. Both arms visible, hands empty, full body visible. [COLOR PALETTE]. [BACKGROUND COLOR] solid background.

=========================
```

---

## 4. 完整示例

```
=== CHARACTER DNA CARD ===

编号：07
角色名称：触哥
主体类别：章鱼（海洋软体类）

头身比：1:1.5（头部大，身体中等）
身体拓扑：圆形身体，8条短胖手臂从身体两侧对称分布，无明显腿部（直接底部）
五官系统：两个圆点眼、小横山嘴、没有鼻子、脸型整体圆

职业身份：项目经理
人格关键词：多线并行、努力、镇定、稍显笨拙
整体视觉指导：一个努力把所有事情拢在身边的章鱼项目经理，整体忙但不乱。
服装系统：简洁的短袖衬衫轮廓，不加领带或职业道具

主钩：八条短臂自然围向身体，形成“把事情拢住”的圆形轮廓
辅助细节：一侧肩膀略低，表现长期忙碌后的松弛

主隐喻：章鱼的多臂对应多线并行，但视觉只呈现“收拢”，不呈现多重忙乱动作
视觉禁区：不加发光标记、碎片、多个手势、厚重服装或额外材质
视觉风格：J017 | 日系 Risograph 职业角色
主色板：青色 + 鲑鱼粉 + 奶油色 / 常用背景色: 淡奶油白

Prompt 语言片段：
Overall visual direction: an octopus project manager trying to gather every task close, busy but never chaotic. Bright modern 2D mascot illustration. Round body with eight short arms naturally curving inward to form one compact silhouette; one shoulder slightly lower. Simple short-sleeve shirt outline. Flat calm eyes and tiny straight mouth. Both visible arms empty, full body visible. Teal + coral + warm white palette on a high-key pale mint background. One visual idea only; no extra gestures, glow, fragments, props, backpack, or second material language.

=========================
```

---

## 5. DNA 锁定原则

选定角色后，以下属性**永久锁定**，任何后续延展不得更改：

* 主体类别——不能把章鱼换成章鱼寒纳山羊
* 视觉真源——派生图必须以 `selected-cell` 为视觉参考，不能用文字重新解释角色
* 身体拓扑——不能改变头型或身体结构
* 五官系统——不能更换眼型或嘴型
* 视觉风格——不能换风格 ID，新生成必须继承该风格
* 整体视觉指导、主隐喻、主钩与视觉禁区——不得更换或绕开

**可变的**：
* 临时道具（scene props）
* 具体表情（在大类型范围内）
* 动作和姿势
* 场景和背景（不需要始终纯色）
* 季节性服装层次（在基础服装上叠加）
