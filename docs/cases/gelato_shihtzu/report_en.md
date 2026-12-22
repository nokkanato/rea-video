# How this video was made: Shih Tzu gelato scoop (8 s Instagram reel)

> Source clip: [instagram.com/reel/DeBKg82yj_s](https://www.instagram.com/reel/DeBKg82yj_s/) by @ozzutheshihtzu. The clip is not in this repo. This is rea-video's report as written, from a run with tool measurements, a vision model and an agent review. Per-shot frames, the audio plot and stems are left out; only the storyboard sheet is included.

**In one line**: A server scoops a Shih Tzu lying in a gelato freezer like ice cream, and the scoop turns into a puppy in a cone.
**How it was made**: AI-generated video 100%

- 0:08 · vertical 9:16 · 1 shots, 8.2s each on average
- Confidence 84%, based on: tool measurements + AI image reading 1/1 shots + AI assistant reviewed 1 shots

<!--mix-->

![storyboard](storyboard.jpg)

## What makes it work

- **The hook**: Frame 1 (0s) is already the hook: a real-looking dog lying belly-up in a gelato pan, no text needed.
- Real pet + absurd food setting (0s): looks like a real phone photo, so the viewer half-believes it before the AI part starts
- Slow build (1.5-5.5s): the scoop takes its time and the dog stays unbothered, which keeps people watching for the payoff
- Transformation reveal at the end (7.0s): the 'scoop' becomes a mini version of the same dog, a loopable, shareable payoff
- 8s single take = one generation; cheap to make and loops cleanly on Reels

## At a glance: picture, packaging, sound

Any short video splits into three layers: the picture, what is laid on top of it (subtitles, styled text, stickers), and the sound. Remake it one layer at a time.

| Layer | In this video | How to make it | Detail |
|---|---|---|---|
| **Picture** (base) | AI-generated video 1 shot | AI in 1 generation | “Remake it yourself” |
| **Packaging** (on top) | none | — | “Packaging layer” |
| **Sound** | music (99 BPM, stock library music) | music: find a track with the same tempo and mood | “Sound” |

## Content and structure

- format: 其他

**Structure**

| Time | Beat | Copy | Audio |
|---|---|---|---|
| 0.0–2.5s | A Shih Tzu rests inside a gelato freezer tray as a metal ice cream scoop approaches its belly. | — | Gentle, whimsical background tune |
| 2.5–4.8s | The scoop carves out a ball of ice cream textured like the dog's fur. | — | Gentle chime music continues |
| 4.8–7.3s | The scoop is placed onto a waffle cone, lifting to reveal a tiny Shih Tzu puppy inside. | — | Music reaches resolution |

**Narrative line**

Keep this line in a remake: same order, same job at each step, with the point refilled from your own cases, numbers and material, so it is more than a change of subject.

| Time | Shots | Job | What it says |
|---|---|---|---|
| 0.0–8.2s | #1 | deliver the conclusion | Hook: a real-looking dog lying in a gelato pan; payoff: the 'scoop' of dog becomes a puppy in a cone. |

## Shot list

Picture, Camera and Overlays are what is visible on screen; Made with and Material are the tools' inference, with the basis in the shot-by-shot appendix.

| # | Frames | Time | Length | What it says | Picture | Camera | Overlays | Made with (inferred) | Material (inferred) | Remake |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | (frame not included) | 0:00.0 | 8.2s | deliver the conclusion: Hook: a real-looking dog… | 冰淇淋冷柜中，一只西施犬平躺在金属冰淇淋盒中。一只手持冰淇淋勺从狗肚子上挖出一勺… | smooth move | — | AI-generated video 84% | AI-generated; references for the remake: person / scene reference image | AI generation · G1 |

## Remake it yourself: do it in this order

Copy the method and the rhythm, not the pictures.

1. **Plan the content**: write your script on the narrative line under “Content and structure”
2. **Collect material**: see “What to prepare” below
3. **Generate**: 1 generation, see “AI generation” below
4. **Edit**: see “Edit” below
5. **Sound**: see “Sound”; every effect can be played first
6. **Compare**: watch yours next to the original: shot lengths, subtitle positions, where the music comes in and drops

### What to prepare

- References to shoot or generate from:
  - **person / scene reference image**: shots #1, 8.2s in all

### AI generation

**1 AI video shot → 1 generation unit, 1 Seedance 2.0 call**

- Grouping: AI shots in the same scene joined by hard cuts are generated in one call; ≤15s per call; consecutive hard cuts inside a unit preferably ≤8s, at most 10s; split at dissolves / fades and scene changes
- Audio: the model can generate action sound effects and ambience along with the picture

A video model can take these inputs; each generation unit below lists which ones to feed and where they come from:
- **Text prompt**: always; describes the picture, action and camera
- **First frame**: locks the composition and subject of frame one. Without it this is plain text-to-video and framing changes every time
- **Last frame**: also locks the final frame so the model only fills in between. Suits a single shot with a camera move or action
- **Reference images**: how the product and people look, so they stay the same across shots (`@图片1` in the prompt)
- **Reference video**: copy the action, camera move and rhythm, not the picture (`@视频1`); not every model takes one

One generation per unit. The table lists what to feed the model; open a unit for where each input comes from and the prompt.

| Unit | Shots | Time | Duration | Mode | Feed | Continuity |
|---|---|---|---|---|---|---|
| G1 | #1 | 0.0–8.2s | 8.2s | single shot | first frame + last frame | — |

<details><summary>G1 · shots #1 · 8.2s · first + last frame to video</summary>

| Input | Needed | From | Why |
|---|---|---|---|
| text prompt | yes | see the prompt below | describes picture, action and camera; every other input only constrains it |
| first frame | yes | source frame `shots/shot_001_first.jpg` (to change product, person or style, redraw it with an image model from the first-frame prompt below) | locks composition, shot size and subject position; with text alone every generation frames it differently |
| last frame | worth it | source frame `shots/shot_001_last.jpg`, treated like the first frame | the shot moves; pinning the end frame leaves the model only the in-between, so motion and the final framing stay close to the source |
| reference video | no | — | this unit locks framing with first / last frames; the model takes no reference video alongside them, so put action and camera move in the prompt |

- First-frame image prompt: Vertical 9:16 phone photo, high angle looking down into a gelato display freezer. A fluffy white-and-brown Shih Tzu lies belly-up, paws in the air, inside a stainless steel gelato pan, calm face looking at camera. Left pan: pale yellow lemon sorbet with lemon slices. Right pan: orange mango gelato. Frosted ice along the back glass, soft warm indoor light, natural colours, realistic.

```text
Vertical 9:16; soft frontal light (flat light), soft light (almost no lit / shadow edge), warm (about 3000–4000K), background slightly soft.
Handheld phone, single continuous take, slight drift. A hand enters from the right holding a metal ice-cream scoop and scoops the belly of the Shih Tzu lying in the gelato pan; the dog stays still and unbothered. The scoop lifts out a round scoop of vanilla ice cream with a brown swirl matching the dog's fur. A hand raises a waffle cone in a white paper sleeve into frame, the scoop drops the ball into the cone, then lifts away to reveal a tiny Shih Tzu puppy with a topknot sitting inside the cone, front paws on the rim, looking at camera. The adult dog still lies in the pan behind, softly out of focus. Realistic, natural light, cute.
```

English prompt:

```text
Handheld phone, single continuous take, slight drift. A hand enters from the right holding a metal ice-cream scoop and scoops the belly of the Shih Tzu lying in the gelato pan; the dog stays still and unbothered. The scoop lifts out a round scoop of vanilla ice cream with a brown swirl matching the dog's fur. A hand raises a waffle cone in a white paper sleeve into frame, the scoop drops the ball into the cone, then lifts away to reveal a tiny Shih Tzu puppy with a topknot sitting inside the cone, front paws on the rim, looking at camera. The adult dog still lies in the pan behind, softly out of focus. Realistic, natural light, cute.
```

</details>

### Edit

- Cut in the order and lengths of the shot list
- Approach: no cuts: one 8s generation posted as is
- Rhythm: 0.0 cuts per minute, 8.17s average shot; no live-action shots

## Cast, scenes and props

| Id | Name | Kind | Look | Role | Voice | Shots |
|---|---|---|---|---|---|---|
| A | Ozzu (adult Shih Tzu) | animal | Fluffy white body, brown-and-white head with brown ears, dark eyes, pink belly, lying belly-up with paws up | the 'ice cream' being scooped | none | #1 |
| B | Puppy in cone | animal | Tiny Shih Tzu puppy, brown-and-white head with a topknot, white chest, sitting in a waffle cone with front paws on the rim | the payoff reveal | none | #1 |
| C | Server's hand | other | Adult hand holding a metal ice-cream scoop, later a waffle cone in a white paper sleeve | does the action | none | #1 |

**Scenes**

| Scene | Where | When | Set / light | Shots |
|---|---|---|---|---|
| S1 | gelato shop display freezer (indoor) | daytime | steel gelato pans, lemon sorbet left, mango right, frosted ice on the back glass | #1 |

**Props / products / logos**

- metal ice-cream scoop (shots #1): trigger-release style
- waffle cone in white paper sleeve (shots #1): sleeve text is AI gibberish; replace with a clean or blank sleeve in a remake

## Camera and lighting

- Visual style: Photoreal phone footage, natural warm shop light, no grade, no text overlays.
- Framing: shot size medium close-up 100%; camera angle high angle; subject is the in-focus region (no face; shot size is an estimate)
- Camera: moving camera (gimbal / handheld pan) 100%; typical move pan / track
- Lighting: soft natural shop light (generated) (image reading; pixel measurements in the fold below)
- Grade: natural (close to the original colours); low saturation, normal contrast, normal blacks, overall neutral

<details class="ref"><summary>Per-item measurements and image readings (20)</summary>

| Aspect | Item | Verdict | Sources |
|---|---|---|---|
| Framing | shot size | medium close-up | measured; VLM: 近景; agent review |
| Framing | camera angle | high angle, looking down into the freezer | VLM: 俯拍; agent review |
| Framing | composition | dog centred in the middle pan, pans of colourful gelato either side as frame | VLM: 居中构图，竖屏; agent review |
| Camera | camera support | simulated handheld phone (POV of the server) | measured: moving camera (gimbal / handheld pan); VLM: 他人手持; agent review |
| Camera | lens | phone main camera, wide | VLM: 手机后置主摄; agent review |
| Camera | speed | normal | VLM: 正常; agent review |
| Camera | set-ups / locations | one continuous simulated handheld POV take | VLM: Single continuous shot panning slightly downward from the freezer tray to the waffle cone.; agent review |
| Camera | likely gear | Gemini app / Veo (sparkle watermark), probably image-to-video from a phone photo | VLM: AI video generation prompt / virtual camera; agent review |
| Lighting | location | indoor shop | VLM: 室内冰淇淋店展示柜; agent review |
| Lighting | key light | overhead shop light / freezer light, frontal and soft | VLM: 顶部展示柜冷光灯条; agent review |
| Lighting | soft / hard | soft light (almost no lit / shadow edge) | measured; VLM: 柔光; agent review: soft |
| Lighting | fill | bounce from the steel pans | VLM: 冷柜内壁反射; agent review |
| Lighting | rim / backlight | none | VLM: 边缘弱反光; agent review |
| Lighting | catchlight | small in the dog's eyes | VLM: 点状; agent review |
| Lighting | practicals | none visible | VLM: 冷柜顶部LED灯; agent review |
| Lighting | colour temperature | warm (about 3000–4000K) | measured; VLM: 混合（冷白冷柜光与暖黄色冰淇淋）; agent review: warm-neutral |
| Lighting | lighting set-up | soft frontal light | VLM: 冷柜顶置条形冷光配合环境漫反射; agent review |
| Lighting | overall lighting | soft natural shop light (generated) | VLM: Bright, soft commercial display case lighting with natural ambient fill.; agent review |
| Grade | colour grade | natural (close to the original colours) | measured; VLM: 高饱和鲜亮商业调色; agent review: natural |
| Grade | overall grade | natural, phone look | VLM: Naturalistic, warm color palette matching standard smartphone video capture.; agent review |

</details>

- Note: lighting ratio, soft / hard, colour temperature and shot size are measured on the subject's pixels (the face when there is one, otherwise the in-focus region, which is an estimate); platform transcodes crush the shadows, so hardness and fill read conservative; camera angle, light source, catchlight and rim light follow the image readers. Where measurement and readers disagree, both are listed.

## Packaging layer (subtitles / styled text / stickers / sound-effect hits)

- No overlaid text or stickers detected
- Exports: `packaging/timeline.json` (SRT is the subtitle timeline; ASS carries colour, outline, position and entrance animation, swap in the original font; timeline.json is the full timeline)

Remake: burn subtitles and styled text in with `packaging/overlays.ass` (ffmpeg -vf ass=overlays.ass), or rebuild them from timeline.json in CapCut / Remotion; stickers and GIFs need matching assets (meme / GIF libraries), crops are under packaging/.

## Sound

- loudness -15.6 dBFS, peak -1.7 dBFS; mix: Background music with soft synchronized sound effects mixed on top.
- Sources: Video type: music bed only (no voice) → music: stock library music; SFX: added in post from an SFX library / editor (leaning, to confirm)

**Voice**

- None / very little

**Music**

- Style: Cute, whimsical, lullaby-like; Children / Acoustic Pop; Heartwarming, playful, magical; Music box, Acoustic guitar, Bells; instrumental
- Tempo: 99.4 BPM (or 49.7/198.8); key F major (confidence 0.805); 92% of the duration (0.0–7.5s); ending: ends naturally
- Source: stock library music (stock library music 76%, well-known song 15%, AI-generated music 9%)
  - The music is a bed under the picture: in a regular video the bed usually comes from a stock library (prior)
  - VLM listening judgement: stock library music
  - The music is hard-cut at the end (still at full level when the video stops): typical of a trimmed existing track
  - How to confirm: Check the music tag on the original Douyin / Xiaohongshu / TikTok post: a song title → existing track; "original sound - @creator" → uploaded by the creator (for music videos, usually an AI song)
  - How to confirm: Run it through Shazam / ACRCloud or another song-ID service: a hit means an existing song
- Remake: The original track leans stock library music: search a library by BPM / mood / key for a similar track, or generate a royalty-free track in a similar style with AI

**Sound effects** (0)

- No effects added in the edit were found

**Ambience**

- None; remake: Ambience stock or a video-to-audio model

- Separated stems: `stems/original.wav` (original), `stems/vocals.wav` (dry voice), `stems/music.wav` (music + ambience), `stems/effects.wav` (effects track)
<!--stems-->
- Mix for the remake: Background music with soft synchronized sound effects mixed on top.

## Open questions

- Nothing needs a second look

## Appendix

### Shot by shot

Each shot has two parts: what is visible on screen, and how the tools infer it was made (with the basis); remake prompts last. Folded by default.

<details class="ref"><summary>#1 00:00.000–00:08.167 · AI-generated video</summary>

**Visible on screen** (check against the frames)
- Picture: 冰淇淋冷柜中，一只西施犬平躺在金属冰淇淋盒中。一只手持冰淇淋勺从狗肚子上挖出一勺冰淇淋，随后将勺子倒扣入蛋筒，勺中冰淇淋瞬间变成一只头顶扎蝴蝶结的微型活体小狗。
- Camera / lighting: medium close-up; high angle; simulated handheld phone (POV of the server); soft frontal light (flat light); key light frontal (from the camera side; both sides of the subject about equally bright); lighting ratio about 1.1:1 (0.1 stops); soft light (almost no lit / shadow edge)
- Text on objects in the scene (not subtitles): Duica, Call, MNA
- [VLM] 冰淇淋勺在西施犬腹部挖出冰淇淋，随后勺子变形并变出迷你西施犬幼犬，违背物理现实
- [VLM] 00:03-00:06 狗腹部毛发直接融化转变成冰淇淋质感，存在AI特有的渐变融化物态变化
- [VLM] 00:06 冰淇淋勺反转后直接生成带蝴蝶结的活体小狗放入甜筒中，具有明显的AI视频图生视频逻辑错误与生成形变
- [AI assistant review] Gemini/Veo visible sparkle watermark (4-point star) in the bottom-right corner from 0.5s to the end; same mark through the whole clip, so the whole clip is one generation, not real footage + AI extension
- [AI assistant review] Paper cone sleeve text is garbled ('Dsica Cafe' / 'Duica Callo' / 'MNAF'): classic AI text artifact
- [AI assistant review] Physics gag impossible in reality: the scoop lifts fur/belly as an ice-cream ball (white with brown swirl matching the dog's coat), and the ball becomes a live puppy in the cone
- [AI assistant review] Single continuous take with no cuts; handheld drift is smooth and floaty; the adult dog stays perfectly still while being scooped
- [AI assistant review] First frame looks like a real phone photo of the account's own Shih Tzu (sharp natural fur, real freezer); likely image-to-video from a real photo (the account posts its real dogs)

**How it was made, as inferred by the tools** (inferred, not seen)
- Inference: AI-generated video 82%, live action 8%, film / TV footage 3% (fused)
- Material: AI-generated; references for the remake: person / scene reference image
- Likely tool: Kling
- Basis (tool measurements, not necessarily visible to the eye):
  - Photographic texture: noise σ=0.41, 133 colours, 1% flat blocks

- Remake: Source is AI-generated: use the shot's first and last frames for first/last-frame generation to closely match composition and motion; to change the subject, edit the first frame with an image model first; references for generation: person / scene reference image
  - First-frame image prompt: medium close-up, dog centred in the middle pan, pans of colourful gelato either side as frame. Vertical 9:16 phone photo, high angle looking down into a gelato display freezer. A fluffy white-and-brown Shih Tzu lies belly-up, paws in the air, inside a stainless steel gelato pan, calm face looking at camera. Left pan: pale yellow lemon sorbet with lemon slices. Right pan: orange mango gelato. Frosted ice along the back glass, soft warm indoor light, natural colours, realistic.
  - Video prompt: medium close-up, high angle, dog centred in the middle pan, pans of colourful gelato either side as frame, camera pan / track. Handheld phone, single continuous take, slight drift. A hand enters from the right holding a metal ice-cream scoop and scoops the belly of the Shih Tzu lying in the gelato pan; the dog stays still and unbothered. The scoop lifts out a round scoop of vanilla ice cream with a brown swirl matching the dog's fur. A hand raises a waffle cone in a white paper sleeve into frame, the scoop drops the ball into the cone, then lifts away to reveal a tiny Shih Tzu puppy with a topknot sitting inside the cone, front paws on the rim, looking at camera. The adult dog still lies in the pan behind, softly out of focus. Realistic, natural light, cute.

</details>

### Metadata clues

- Encoder: `Lavf63.1.102`

### Notes

- Deterministic forensics is reliable on motion, whole-frame pan/zoom, rendered texture and 24→30 fps conversion; telling live action from AI from 3D needs image reading (a VLM or an AI assistant's review), and a look at the frames yourself.
- Platform transcoding usually strips metadata; missing metadata proves nothing.
- The full data is in `breakdown.json`; the package for models starts at `VIDEO.md`.
