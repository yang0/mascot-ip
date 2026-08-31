# Mascot IP Prompt Templates

v2.1 — Modern Social Default Prompt 工程模板与示例。

---

## 1. Per-Character Prompt Block 模板

每个格子的角色生成描述应包含以下要素，建议按顺序组合：

```
Overall visual direction: [15-30字，谁 + 核心状态/主隐喻 + 整体感觉].
[风格 ID 语言描述] [2D/3D] illustration of an anthropomorphic [主体] mascot character.
Every detail serves the overall visual direction: [核心身体结构、比例与一个主轮廓钩].
[轻量社会身份对应的服装廓形或体态；只用于强化主轴，不提道具、不使用厚重职业制服].
[可选一个辅助细节，仅用于强化主钩].
[五官系统描述，克制表情，服务于主轴].
Natural default pose that expresses [核心状态]. Both arms visible and hands empty. Full body visible.
[主色] + [强调色] + [可选中性色], no more than 4 colors total.
[high-key specific color] solid color background.
Outline: [deep chromatic color or soft dark gray], never heavy black-dominant. Shadow: one light layer or none. Black area under 20% of the character.
Simple, cohesive, one visual idea, not a concept-art collage. No props, no backpack, no text, no accessories in hands, no vintage paper grain, no dirty yellow cast, no moody low-key lighting, no unrelated glow, transparency, geometric shards, complex material, exaggerated costume, or extra limbs.
```

## 1.1 Modern High-Key Baseline（每张默认海选板必加）

```
Modern social-media mascot board, bright high-key lighting, clean flat color blocks, crisp readable silhouette, light and screenshot-friendly.
At least 16 of 25 cells use white or high-value pastel solid backgrounds; maximum 4 dark-background cells.
Use vibrant but controlled colors, distribute hues across the board, and keep negative space clean.
Avoid gray haze, sepia/yellow cast, dirty paper texture, retro print filter, moody studio lighting, heavy black outlines, heavy drop shadows, and uniform handmade-clay/felt material.
```

---

## 2. 风格语言快速查表

从 `STYLE_LIBRARY.md` 抽取风格后，将风格描述的关键词直接输入 prompt。

| 风格 ID | prompt 开头语言示例 |
|---------|----------------|
| J001 | `loose black ink line drawing, 2D black and white manga style, minimal shading, large flat white areas, pure black fill accents,` |
| J004 | `2D yonkoma manga character, bold black outline, flat color fills, 2-5 colors, strong silhouette hook,` |
| J005 | `loose digital sketch style, quick brushstroke lines, 1-3 flat colors, unfinished edges, spontaneous feel,` |
| J013 | `2D LINE sticker style, clear thick outlines, flat colors, high small-size readability, action-extensible structure,` |
| J017 | `Risograph print style, 2-3 spot colors, visible dot grain texture, slight registration offset, cream paper background,` |
| J021 | `stop-motion clay animation style, visible surface texture, handmade joint feel, slightly awkward pose, pure color background,` |
| J022 | `3D felt/fiber texture character, knitted material quality, matte surface, exaggerated caricature proportions,` |
| J025 | `soft sculpture 3D style, matte rubber material, exaggerated caricature features, handmade sculpture feel,` |
| C001 | `casual hand-drawn doodle style, natural black line, cream background, 2-4 bright flat colors, slightly imperfect proportions,` |
| C003 | `adult Chinese web comic style, hand-drawn black line, subtle roughness, 2-3 flat colors, body language-focused,` |
| C009 | `indie editorial illustration style, restrained black line, low-saturation cool tones, paper grain texture, magazine feel,` |
| C013 | `minimal modern illustration, cold gray and blue-purple palette with one accent color, digital worker body language,` |
| C020 | `Chinese folk commercial cartoon style, slightly garish high-saturation colors, bold black outline, direct flat fill, slightly rustic but precise,` |

---

## 3. 完整示例——单格角色 Prompt

### 示例 A：章鱼 × 项目经理（M008 现代网络漫画）

```
Overall visual direction: an octopus project manager gathering every task close, busy but never chaotic.
Bright modern webcomic, clean deep-teal outline, one light cel shadow.
Round body with eight short arms curving inward, creating one compact “gathering” silhouette.
Simple short-sleeve shirt outline and one lowered shoulder reinforce contained pressure; no other design feature.
Flat calm oval eyes, tiny straight mouth, natural slightly-forward stance. Both visible arms empty. Full body visible.
Teal + coral + warm white palette. Pale mint solid background.
Simple, cohesive, one visual idea. No glow, fragments, extra gestures, props, backpack, or vintage texture.
```

### 示例 B：仙人掌 × 客服（M002 彩色手绘涂鸦）

```
Overall visual direction: a cactus customer-support worker who stays soft inside a prickly exterior.
Bright colored-doodle style with a deep-green natural outline and no heavy shadow.
One rounded cactus body with a single noticeably longer top spine as the primary silhouette hook.
Plain short-sleeve shirt contour only; the wide, patient stance reinforces calm restraint.
Half-closed narrow eyes and a small closed mouth. Both arms empty. Full body visible.
Cactus green + cream + dusty coral palette. High-key warm-white solid background.
Simple, cohesive, one visual idea. No headset, sweat marks, glow, extra spikes, props, backpack, or text.
```

### 示例 C：融化冰淇淋 × 加班族（M024 新潮简笔角色）

```
Overall visual direction: a melting ice-cream office worker trying to stay upright at the end of a long day.
Fresh simple author style, clean soft-brown line and one light flat shadow.
The body gently droops to one side as the single primary silhouette hook; thin legs brace the weight.
No clothing layer; the resigned posture alone carries the office-worker state.
One lower-set half-closed eye and a tiny downturned mouth. Both arms empty. Full body visible.
Pale yellow + cream + coral accent palette. Bright pale-blue solid background.
Simple, cohesive, one visual idea. No puddle, glow, second material, props, backpack, or text.
```

---

## 4. 25-Grid Board Master Prompt Structure

25 格海选板的整体指令模板：

```
Create a 5x5 grid of 25 unique original mascot IP character designs.
Each grid cell contains one character, numbered 01-25 (small clear number in corner, does not overlap character).
All characters are full-body visible, no cropping. Characters occupy 65-80% of cell height.
No characters interact across grid cells. Each cell has its own solid color background.
All characters have both arms visible, hands completely empty, no props, no backpack.

Modern visual baseline:
- bright high-key lighting, clean backgrounds, crisp silhouettes, light shadow only
- at least 16 high-value light background cells; maximum 4 dark-background cells
- no global gray haze, dirty yellow cast, retro paper texture, heavy black outlines, or moody lighting

Grid layout: 5 columns x 5 rows, equal-size cells, 1:1 total canvas ratio.

Character diversity requirements:
- 25 completely different characters (different species/subjects, different professions, different body structures)
- No two characters share the same visual style
- No unified face template across characters
- Mix of animals, plants, foods, objects, abstract creatures
- Mix of professions spanning at least 5 different industries
- Varied head-to-body ratios from very chibi to near-adult proportions
- Varied silhouettes clearly distinguishable even at thumbnail size
- Different default actions, face systems, and head-body ratios; do not reuse raised index-finger poses
- Abstract source objects such as yarn balls, paperclips, cubes, keys, and wind-up mechanisms: maximum 2 from the same class across the entire board
- Modern Core / Light-3D styles dominate; legacy retro styles may appear in only 1-4 non-adjacent cells
- Before describing any cell, write one 15-30 character overall visual direction for it. Choose either a real social-personality axis or a single creative-metaphor axis, never both as competing ideas.
- Every cell has exactly one primary silhouette hook and at most one supporting detail; all visible choices must be a natural consequence of its overall visual direction.
- Do not make concept-art collages: do not combine glow, transparency, geometric shards, complex material, exaggerated costume, and unusual limb topology on one character.

[Then describe each character 01-25 individually using the Per-Character Block template, including overall visual direction, natural pose, primary hook, optional supporting detail, visual exclusions, background brightness, main color, accent color, outline limit, and shadow limit]
```

---

## 5. 选定角色后的单角色放大 Prompt

```
[Inherit exact style language from grid entry style ID]
[Inherit all DNA elements: overall visual direction, body structure, face system, costume silhouette, primary hook, optional supporting detail, visual exclusions]
Single character, centered composition, full body clearly visible.
Slightly more detailed than grid version, same visual language and proportions.
[Same solid color background as grid entry]
Hands empty. No props. No text. No backpack. Preserve one cohesive visual idea; do not add new design features.
```

---

## 6. 动作延展 Prompt 模板

```
[Style language from DNA card] [2D/3D] illustration of [character name], [brief DNA description].
Character performing action: [specific action description - e.g., "pointing firmly to the right with one arm extended"].
[If scene prop needed]: holding [item] in right/left hand as temporary scene prop.
Same overall visual direction, costume, primary hook, optional supporting detail, and face structure as established design. The action must feel like the character's natural state, not a new design concept.
Full body visible. [Same background color from DNA card]. Hands otherwise empty.
```

---

## 7. 表情包扩展 Prompt 模板

9宫格表情包：

```
9-panel expression/reaction sheet for [character name].
[Style language from DNA card].
[Brief character DNA: body type, costume, key memory hooks].
Panels arranged 3x3. Each panel shows same character in different emotional state or reaction.
States: neutral / slight approval / mild confusion / quiet surprise / resigned acceptance / subtle enthusiasm / focused concentration / gentle awkwardness / composed determination.
Same costume, same memory hooks, same body structure in all panels.
No props. No text labels. [Background color] background in all panels.
```

---

## 8. 文章配图 Prompt 模板

```
[Style language from DNA card] [2D/3D] illustration of [character name].
[Brief character DNA description].
Character in context: [scene description - describe posture and action without background objects].
Character emotional state: [state matching article tone].
[Optional if needed]: holding [scene prop] as temporary prop.
Single character, balanced composition with clear negative space [left/right/top/bottom] for text placement.
[Solid color background].
Full body visible. Same DNA - same costume, same hooks.
```
