<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/brand/logo-light.svg">
  <img src="docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

แกะวิดีโอทีละช็อต ว่าถ่ายจริง ทำด้วย AI หรือเขียนโค้ด แล้วบอกวิธีทำตาม

[ภาษาไทย](#ภาษาไทย) | [English](#english) | [中文](i18n/README_zh.md) | [日本語](i18n/README_ja.md) | [한국어](i18n/README_ko.md) | [Tiếng Việt](i18n/README_vi.md) | [Español](i18n/README_es.md) | [Português](i18n/README_pt.md) | [Français](i18n/README_fr.md) | [Deutsch](i18n/README_de.md) | [Русский](i18n/README_ru.md) | [Türkçe](i18n/README_tr.md) | [বাংলা](i18n/README_bn.md)

<img src="docs/cases/demo.gif" width="440" alt="ซ้าย: คลิป TikTok ต้นฉบับที่ถ่ายด้วยมือถือ ขวา: คลิปที่ทำใหม่ด้วย AI โดยเปลี่ยนสินค้า">

</div>

> repo นี้เป็นฉบับที่ Nok ปรับใช้เอง ต่อยอดจาก [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) (Apache 2.0)
> งานหลักทั้งหมดเป็นของผู้พัฒนาต้นฉบับ ดูส่วนที่เราแก้ได้ที่หัวข้อ [ฉบับนี้ต่างจากต้นฉบับยังไง](#ฉบับนี้ต่างจากต้นฉบับยังไง)

## ภาษาไทย

### มันทำอะไร

ส่งวิดีโออ้างอิงเข้าไปหนึ่งคลิป rea-video จะตัดเป็นช็อต แยกเสียง แล้วตอบทีละช็อตว่า

- ภาพทำมายังไง: ถ่ายจริง, AI, อวตารลิปซิงก์, 3D, แอนิเมชัน, โค้ด/เทมเพลต หรืออัดหน้าจอ
- ถ้าถ่ายจริง: ใช้กี่เซ็ต กี่มุมกล้อง เฟรมแบบไหน กล้องเคลื่อนยังไง จัดไฟและเกรดสียังไง
- ถ้าเป็น AI: หลักฐานที่บอกว่าเป็น AI, prompt ที่แกะย้อนกลับของแต่ละช็อต และควรใช้โมเดลไหน
- ข้อความบนจอ: ซับทีละบรรทัดพร้อมเวลาเริ่มและจบ (ส่งออกเป็น SRT / ASS ได้), สติกเกอร์, ภาพซ้อนภาพ
- การตัดต่อ: ตัดตรงไหน เร็วแค่ไหน ลงจังหวะเพลงไหม
- เสียง: เสียงคนหรือเสียง AI, เพลง AI หรือเพลงคลัง, BPM และเสียงเอฟเฟกต์แต่ละตัวลงตรงเหตุการณ์ไหน
- ของที่ต้องเตรียมเอง: คลิปอัดหน้าจอ ภาพสินค้า สกรีนช็อต

คลิปมายากลจะหาจังหวะเฉลยให้ทีละเฟรมพร้อมคลิปสโลว์ และถ้าขอ ก็ดึงจุดพลิก จุดพีค และจุดหลุดออกมาให้ด้วย

ผลลัพธ์มีสองอย่าง

- **รายงาน** (`report.html` หรือ PDF) ไว้ให้คนอ่าน แบ่งเป็นส่วนแกะคลิปกับส่วนแผนทำตาม
- **[VIDEO.md](https://videomd.github.io/videomd/)** ไว้ให้ AI อ่าน จัดเป็นชั้น ๆ ทำให้ AI อ่านเฉพาะส่วนที่คำถามต้องใช้และเปลือง token น้อยลง

rea-video ไม่ได้เรนเดอร์วิดีโอให้ มันบอกว่าต้นฉบับทำมายังไงและควรทำตามด้วยวิธีไหน

### ตัวอย่างจากงานจริงของเรา

<table><tr>
<td width="150" valign="top"><a href="docs/cases/gelato_shihtzu/report_en.md"><img src="docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="สตอรีบอร์ดคลิปชิห์สุในตู้เจลาโต"></a></td>
<td valign="top">
<b>ชิห์สุในตู้เจลาโต</b> · 8 วินาที · แนวตั้ง 9:16 · 1 ช็อต<br>
ผลตัดสิน: วิดีโอ AI 100% ความมั่นใจ 84% (เครื่องมือวัด + โมเดลอ่านภาพ + agent ตรวจทาน)<br>
หลักฐานที่ใช้: ลายน้ำรูปดาวของ Gemini/Veo ที่มุมขวาล่างตลอดคลิป, ตัวหนังสือบนซองโคนเป็นอักษรมั่ว และที่ตักไอศกรีมตักพุงหมาออกมาเป็นลูกไอศกรีมแล้วกลายเป็นลูกหมา ซึ่งเป็นไปไม่ได้จริง<br>
แผนทำตาม: เจนครั้งเดียวด้วยเฟรมแรกกับเฟรมสุดท้าย ไม่ต้องตัดต่อ เพลงประกอบ 99 BPM แนวเพลงคลัง<br>
<a href="docs/cases/gelato_shihtzu/report_en.md">อ่านรายงานเต็ม</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">คลิปต้นฉบับ</a> (ของ @ozzutheshihtzu ไม่ได้อยู่ใน repo นี้)
</td>
</tr></table>

ตัวอย่างชุดเดิมของผู้พัฒนาต้นฉบับ (คลิปผสม, 3D, โฆษณาสินค้า, MV, แกะกล่อง) อยู่ที่ [docs/en/cases.md](docs/en/cases.md)

### เริ่มใช้

ต้องมี ffmpeg และ Python 3.10 ขึ้นไป

ทางที่ง่ายที่สุดคือสั่ง agent (Claude Code, Codex หรือตัวอื่นที่รันคำสั่งได้) ว่า

```text
ติดตั้ง https://github.com/nokkanato/rea-video แล้วแกะวิดีโอนี้ให้หน่อย: /path/to/video.mp4
```

หรือติดตั้งเอง

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

สคริปต์ติดตั้งจะลง CLI และลิงก์ skill เข้าโฟลเดอร์ของ agent ที่ใช้กันทั่วไป

จะลงเป็น plugin ของ agent ก็ได้

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

### แกะคลิปด้วยคำสั่งเดียว

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir` ถ้าไม่ใส่จะเป็น `./out/<ชื่อคลิป>` และ `lang` ถ้าไม่ใส่จะเป็น `en`
- ขั้นแรกรัน `rea-video decompose` ถ้าตั้ง key ของโมเดลที่ดูวิดีโอได้ไว้ก็จะใช้ ถ้าไม่มีก็ยังรันได้ แค่ป้ายกำกับช็อตจะหยาบกว่า
- ขั้นที่สองส่งงานตรวจทานให้ agent CLI ตามลำดับ `agy` → `gemini` → `claude` → `codex` ตัวไหนล้มก็ไปตัวถัดไป เลือกเองได้ด้วย `REA_REVIEWER=`
- ถ้าไม่มี agent CLI เลย (หรือตั้ง `REA_REVIEWER=none`) สคริปต์จะหยุดหลัง decompose แล้วพิมพ์ขั้นตอนตรวจทานให้ทำต่อเอง
- Claude กับ Codex ฟังเสียงไม่ได้ ผลด้านเสียงของสองตัวนี้จึงมาจากการวิเคราะห์ของ rea-video ส่วน agy กับ Gemini ฟังไฟล์เสียงที่แยกแล้วได้

### ตั้งค่า key (ไม่บังคับ)

```bash
cp .env.example .env
```

เปิด `.env` แล้วกรอกอย่างใดอย่างหนึ่ง

- `GEMINI_API_KEY` ขอ key ฟรีได้ที่ https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL` สำหรับ endpoint แบบ OpenAI-compatible ตัวไหนก็ได้ที่รับภาพ

`.env` อยู่ใน `.gitignore` แล้ว ห้าม commit ห้ามแปะ key ลงแชต และห้ามใส่ key ในบรรทัดคำสั่ง

### ความแม่น

ตัวเลขจากชุดทดสอบของผู้พัฒนาต้นฉบับ วัดการตัดสินว่าช็อตทำมายังไง ถ่วงน้ำหนักตามความยาวช็อต

| | ไฟล์ต้นฉบับ (holdout) | คลิปที่ถูกบีบอัดซ้ำจากแพลตฟอร์ม |
|---|---|---|
| เครื่องมืออย่างเดียว (ออฟไลน์ ฟรี) | 99.6% / 98.9% | 88.6% |
| + โมเดลที่ดูวิดีโอได้ (Gemini) | 99.6% / 99.8% | 99.6% |
| + agent ตรวจด้วยตา | 99.6% / 99.8% | 100% |

คลิปที่โหลดจาก TikTok หรือแพลตฟอร์มอื่นถูกบีบอัดซ้ำ หลักฐานจาก noise ของเซนเซอร์จึงหายไป ต้องมีการดูด้วยตา (โมเดลหรือ agent) ถึงจะกลับไปเกิน 99% รายละเอียดและวิธีทำซ้ำอยู่ที่ [eval/RESULTS.md](eval/RESULTS.md)

### ฉบับนี้ต่างจากต้นฉบับยังไง

- เพิ่ม [scripts/rea-agy.sh](scripts/rea-agy.sh): แกะคลิปแล้วส่งให้ agent ตรวจทานในคำสั่งเดียว พร้อมลำดับสำรองเมื่อ agent ตัวหนึ่งล้ม
- รันได้โดยไม่ต้องมี key และไม่ต้องมี Gemini หรือ agy
- เพิ่ม [.env.example](.env.example) และกติกาเรื่อง key ใน [AGENTS.md](AGENTS.md)
- README นี้เขียนใหม่ เป็นภาษาไทยก่อนแล้วตามด้วยอังกฤษ และเพิ่มตัวอย่างจากงานของเราเอง

README ภาษาอื่นใน `i18n/` แปลจาก README นี้ และชี้มาที่ repo นี้

### เอกสาร

- [docs/en/workflow.md](docs/en/workflow.md): ขั้นตอนทั้งหมดตั้งแต่ติดตั้งจนถึงแผนทำตาม
- [docs/en/what-it-detects.md](docs/en/what-it-detects.md): ทุกอย่างที่ตรวจได้
- [docs/en/replicate.md](docs/en/replicate.md): ทำตามจากรายงานยังไง
- [docs/en/cases.md](docs/en/cases.md): ตัวอย่างการแกะคลิปแต่ละแบบ
- [docs/en/cli.md](docs/en/cli.md): วิธีใช้ CLI
- [docs/en/videomd.md](docs/en/videomd.md): รูปแบบ VIDEO.md

เอกสารและรายงานมีภาษาอังกฤษกับจีน สลับเป็นอังกฤษด้วย `rea-video prefs lang en`

### ใช้ให้ถูก

rea-video มีไว้เรียนรู้โครงสร้าง จังหวะ และเทคนิคของวิดีโอ แล้วทำใหม่ด้วยวัตถุดิบที่เรามีสิทธิ์ใช้ อย่านำฟุตเทจ เพลง ตัวละคร หรือใบหน้าของคนอื่นไปใช้ซ้ำ และทำตามกติกาของแพลตฟอร์มเรื่องการติดป้ายเนื้อหา AI

### เครดิตและสัญญาอนุญาต

- ต้นฉบับ: [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) ลิขสิทธิ์ 2026 JuneYaooo สัญญาอนุญาต Apache 2.0 ดู [LICENSE](LICENSE) และ [NOTICE](NOTICE)
- แนวคิดมาจาก [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- การแยกเสียงใช้ [UVR MDX-Net](https://github.com/TRvlvr/model_repo) และ [BandIt v2](https://github.com/kwatcharasupat/bandit-v2) (น้ำหนักโมเดล CC BY-SA 4.0) โมเดลทั้งสองจะถูกดาวน์โหลดตอนใช้ครั้งแรกและไม่ได้อยู่ใน repo นี้

---

## English

> This is Nok's working copy, built on [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) (Apache 2.0).
> The core work belongs to the original author. Our changes are listed under [What this copy changes](#what-this-copy-changes).

### What it does

Give it one reference video. rea-video cuts it into shots, splits the audio, and answers shot by shot:

- How the picture was made: live footage, AI, lip-synced avatar, 3D, animation, code/template or screen recording
- For live footage: how many setups and camera positions, the framing, camera moves, lighting and grade
- For AI: the evidence, a reverse-engineered prompt per shot, and which model to use
- On-screen text: each caption line with start and end times (exports to SRT / ASS), stickers, picture-in-picture
- Editing: where the cuts are, how fast, and whether they hit the beat
- Audio: human or AI voice, AI or library music, BPM, and which picture event each sound effect lands on
- What you must supply yourself: screen recordings, product photos, screenshots

For magic videos it finds the reveal of each trick frame by frame with a slow-motion clip, and on request it pulls out twists, climaxes and goofs.

Each breakdown gives two outputs:

- **Report** (`report.html` or PDF) for people, split into a breakdown part and a remake part
- **[VIDEO.md](https://videomd.github.io/videomd/)** for your AI, laid out in levels so it reads only what a question needs and uses fewer tokens

rea-video does not render a video. It tells you how the original was made and how to remake it.

### An example from our own work

<table><tr>
<td width="150" valign="top"><a href="docs/cases/gelato_shihtzu/report_en.md"><img src="docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="Storyboard of the Shih Tzu gelato clip"></a></td>
<td valign="top">
<b>Shih Tzu in a gelato freezer</b> · 8 s · vertical 9:16 · 1 shot<br>
Verdict: 100% AI-generated video, 84% confidence (tool measurements + vision model + agent review)<br>
Evidence: a Gemini/Veo sparkle watermark in the bottom-right corner through the whole clip, garbled text on the cone sleeve, and a scoop that lifts the dog's belly out as an ice-cream ball that turns into a puppy, which cannot happen in reality<br>
Remake plan: one generation from a first and a last frame, no editing, with a 99 BPM library-style music bed<br>
<a href="docs/cases/gelato_shihtzu/report_en.md">Full report</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">Original clip</a> (by @ozzutheshihtzu, not in this repo)
</td>
</tr></table>

The original author's examples (mixed media, 3D, product promo, music video, unboxing) are in [docs/en/cases.md](docs/en/cases.md).

### Quick start

You need ffmpeg and Python 3.10+.

The easiest way is to tell an agent (Claude Code, Codex, or any agent that can run commands):

```text
Install https://github.com/nokkanato/rea-video, then break down this video: /path/to/video.mp4
```

Or install it yourself:

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

The install script sets up the CLI and links the skill into the usual agent folders.

You can also add it as an agent plugin:

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

### One-command breakdown

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir` defaults to `./out/<clip name>` and `lang` defaults to `en`
- Step one runs `rea-video decompose`. It uses a video-capable model if a key is set; without one it still runs, with rougher shot labels
- Step two hands the review to an agent CLI in the order `agy` → `gemini` → `claude` → `codex`, moving on when one fails. Pick one with `REA_REVIEWER=`
- With no agent CLI (or `REA_REVIEWER=none`) the script stops after decompose and prints the review steps
- Claude and Codex cannot hear audio, so their audio verdict comes from rea-video's analysis. agy and Gemini can listen to the separated stems

### Keys (optional)

```bash
cp .env.example .env
```

Open `.env` and fill one option:

- `GEMINI_API_KEY`, free at https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL` for any OpenAI-compatible endpoint that accepts images

`.env` is gitignored. Never commit it, paste a key into chat, or put a key on a command line.

### Accuracy

Figures from the original author's test sets, for the how-it-was-made call, weighted by shot duration:

| | Original files (holdout) | Re-encoded platform downloads |
|---|---|---|
| Tools only (offline, free) | 99.6% / 98.9% | 88.6% |
| + vision model (Gemini) | 99.6% / 99.8% | 99.6% |
| + agent visual review | 99.6% / 99.8% | 100% |

Videos downloaded from TikTok and similar platforms have been recompressed, which wipes out the sensor-noise evidence, so a visual check (model or agent) is needed to get back above 99%. Numbers and how to reproduce them: [eval/RESULTS.md](eval/RESULTS.md).

### What this copy changes

- Adds [scripts/rea-agy.sh](scripts/rea-agy.sh): decompose plus agent review in one command, with a fallback order when an agent fails
- Runs without any key, and without Gemini or agy
- Adds [.env.example](.env.example) and key-handling rules in [AGENTS.md](AGENTS.md)
- This README is rewritten, Thai first and English second, with an example from our own work

The other READMEs in `i18n/` are translations of this one and point to this repo.

### Docs

- [docs/en/workflow.md](docs/en/workflow.md): the full path from install to remake plan
- [docs/en/what-it-detects.md](docs/en/what-it-detects.md): everything it detects
- [docs/en/replicate.md](docs/en/replicate.md): how to remake from the report
- [docs/en/cases.md](docs/en/cases.md): details on each example
- [docs/en/cli.md](docs/en/cli.md): CLI usage
- [docs/en/videomd.md](docs/en/videomd.md): the VIDEO.md format

Docs and reports come in English and Chinese. Switch to English with `rea-video prefs lang en`.

### Use it properly

rea-video is for learning a video's structure, pacing and techniques, then remaking it with material you have the rights to. Don't reuse other people's footage, music, characters or likeness, and follow platform rules on labelling AI content.

### Credits and licence

- Original: [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), copyright 2026 JuneYaooo, Apache 2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE)
- Inspired by [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- Sound separation uses [UVR MDX-Net](https://github.com/TRvlvr/model_repo) and [BandIt v2](https://github.com/kwatcharasupat/bandit-v2) (weights CC BY-SA 4.0). Both models are downloaded on first use and are not part of this repo
