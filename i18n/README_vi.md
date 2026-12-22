<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

Phân tích video theo từng cảnh quay: quay thật, tạo bằng AI hay dựng bằng code, và cách làm lại.

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | [中文](README_zh.md) | [日本語](README_ja.md) | [한국어](README_ko.md) | Tiếng Việt | [Español](README_es.md) | [Português](README_pt.md) | [Français](README_fr.md) | [Deutsch](README_de.md) | [Русский](README_ru.md) | [Türkçe](README_tr.md) | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="Trái: clip TikTok gốc quay bằng điện thoại. Phải: bản làm lại bằng AI với sản phẩm khác">

</div>

> Đây là bản Nok tự dùng, xây dựng trên [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) (Apache 2.0).
> Phần cốt lõi là công sức của tác giả gốc. Những gì chúng tôi thay đổi nằm ở mục [Bản này thay đổi những gì](#bản-này-thay-đổi-những-gì).

## Công cụ này làm gì

Đưa vào một video tham khảo, rea-video sẽ cắt thành từng cảnh, tách âm thanh và trả lời cho từng cảnh:

- Hình ảnh được làm bằng cách nào: quay thật, AI, avatar nhép môi, 3D, hoạt hình, code/template hay quay màn hình
- Nếu quay thật: có bao nhiêu bối cảnh và vị trí máy, khung hình, chuyển động máy, ánh sáng và chỉnh màu
- Nếu là AI: bằng chứng, prompt suy ngược cho từng cảnh và nên dùng mô hình nào
- Chữ trên màn hình: từng dòng phụ đề kèm thời điểm bắt đầu và kết thúc (xuất được ra SRT / ASS), sticker, hình trong hình
- Dựng phim: cắt ở đâu, nhanh chậm ra sao, có khớp nhịp nhạc không
- Âm thanh: giọng người hay giọng AI, nhạc AI hay nhạc thư viện, BPM, và mỗi hiệu ứng âm thanh rơi vào sự kiện nào trên hình
- Những thứ bạn phải tự chuẩn bị: video quay màn hình, ảnh sản phẩm, ảnh chụp màn hình

Với video ảo thuật, công cụ tìm khoảnh khắc lộ bí mật của từng trò theo từng khung hình, kèm clip quay chậm. Khi bạn yêu cầu, nó cũng lọc ra những cú lật, cao trào và lỗi lộ trong video.

Mỗi lần phân tích cho ra hai kết quả:

- **Báo cáo** (`report.html` hoặc PDF) cho người đọc, chia thành phần phân tích và phần làm lại
- **[VIDEO.md](https://videomd.github.io/videomd/)** cho AI của bạn, sắp xếp theo từng tầng để AI chỉ đọc phần cần cho câu hỏi và tốn ít token hơn

rea-video không render video. Nó cho bạn biết bản gốc được làm thế nào và nên làm lại ra sao.

## Một ví dụ từ công việc của chúng tôi

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="Storyboard của clip chó Shih Tzu và kem gelato"></a></td>
<td valign="top">
<b>Chó Shih Tzu trong tủ kem gelato</b> · 8 giây · dọc 9:16 · 1 cảnh<br>
Kết luận: video 100% do AI tạo, độ tin cậy 84% (đo bằng công cụ + mô hình thị giác + agent kiểm tra lại)<br>
Bằng chứng: hình mờ ngôi sao lấp lánh của Gemini/Veo ở góc dưới bên phải suốt clip, chữ trên vỏ bọc ốc quế bị méo vô nghĩa, và chiếc muỗng múc bụng chú chó ra thành một viên kem rồi viên kem biến thành chó con, điều không thể xảy ra ngoài đời<br>
Kế hoạch làm lại: tạo một lần từ khung hình đầu và khung hình cuối, không cần dựng, kèm nhạc nền kiểu thư viện 99 BPM<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">Báo cáo đầy đủ</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">Clip gốc</a> (của @ozzutheshihtzu, không có trong repo này)
</td>
</tr></table>

Các ví dụ của tác giả gốc (chất liệu hỗn hợp, 3D, quảng cáo sản phẩm, video ca nhạc, mở hộp) nằm ở [docs/en/cases.md](../docs/en/cases.md).

## Bắt đầu nhanh

Bạn cần ffmpeg và Python 3.10+.

Cách dễ nhất là bảo một agent (Claude Code, Codex hoặc bất kỳ agent nào chạy được lệnh):

```text
Cài đặt https://github.com/nokkanato/rea-video, rồi phân tích video này: /path/to/video.mp4
```

Hoặc tự cài đặt:

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

Script cài đặt sẽ thiết lập CLI và liên kết skill vào các thư mục agent thường dùng.

Bạn cũng có thể thêm nó dưới dạng plugin cho agent:

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## Phân tích bằng một lệnh

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir` mặc định là `./out/<clip name>` và `lang` mặc định là `en`
- Bước một chạy `rea-video decompose`. Nếu đã đặt key, bước này dùng mô hình xem được video; không có key vẫn chạy được, nhưng nhãn cảnh sẽ thô hơn
- Bước hai giao việc kiểm tra lại cho một agent CLI theo thứ tự `agy` → `gemini` → `claude` → `codex`, cái nào lỗi thì chuyển sang cái tiếp theo. Bạn có thể tự chọn bằng `REA_REVIEWER=`
- Nếu không có agent CLI nào (hoặc đặt `REA_REVIEWER=none`), script dừng sau decompose và in ra các bước kiểm tra lại
- Claude và Codex không nghe được âm thanh, nên kết luận về âm thanh của chúng lấy từ phân tích của rea-video. agy và Gemini nghe được các track đã tách

## Key (không bắt buộc)

```bash
cp .env.example .env
```

Mở `.env` và điền một trong hai lựa chọn:

- `GEMINI_API_KEY`, lấy miễn phí tại https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL` cho bất kỳ endpoint tương thích OpenAI nào nhận hình ảnh

`.env` đã nằm trong gitignore. Đừng bao giờ commit file này, dán key vào khung chat hay ghi key trên dòng lệnh.

## Độ chính xác

Số liệu lấy từ các bộ kiểm thử của tác giả gốc, đo việc xác định cách làm ra cảnh quay, có trọng số theo độ dài cảnh:

| | File gốc (holdout) | Video tải từ nền tảng, đã mã hóa lại |
|---|---|---|
| Chỉ dùng công cụ (offline, miễn phí) | 99.6% / 98.9% | 88.6% |
| + mô hình thị giác (Gemini) | 99.6% / 99.8% | 99.6% |
| + agent kiểm tra bằng mắt | 99.6% / 99.8% | 100% |

Video tải từ TikTok và các nền tảng tương tự đã bị nén lại, làm mất bằng chứng từ nhiễu cảm biến, nên cần kiểm tra bằng mắt (mô hình hoặc agent) để trở lại mức trên 99%. Số liệu và cách tái lập: [eval/RESULTS.md](../eval/RESULTS.md).

## Bản này thay đổi những gì

- Thêm [scripts/rea-agy.sh](../scripts/rea-agy.sh): phân tích và cho agent kiểm tra lại chỉ bằng một lệnh, có thứ tự dự phòng khi một agent bị lỗi
- Chạy được mà không cần key nào, cũng không cần Gemini hay agy
- Thêm [.env.example](../.env.example) và quy tắc xử lý key trong [AGENTS.md](../AGENTS.md)
- README chính được viết lại, tiếng Thái trước, tiếng Anh sau, kèm một ví dụ từ công việc của chúng tôi

Các README ngôn ngữ khác trong `i18n/` được dịch từ README chính và trỏ về repo này.

## Tài liệu

- [docs/en/workflow.md](../docs/en/workflow.md): toàn bộ quy trình từ cài đặt đến kế hoạch làm lại
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md): mọi thứ công cụ nhận diện được
- [docs/en/replicate.md](../docs/en/replicate.md): cách làm lại dựa trên báo cáo
- [docs/en/cases.md](../docs/en/cases.md): chi tiết từng ví dụ
- [docs/en/cli.md](../docs/en/cli.md): cách dùng CLI
- [docs/en/videomd.md](../docs/en/videomd.md): định dạng VIDEO.md

Các tài liệu được liên kết ở trên viết bằng tiếng Anh. Tài liệu và báo cáo có bản tiếng Anh và tiếng Trung. Chuyển sang tiếng Anh bằng `rea-video prefs lang en`.

## Sử dụng đúng cách

rea-video dùng để học cấu trúc, nhịp độ và kỹ thuật của một video, rồi làm lại bằng chất liệu bạn có quyền sử dụng. Đừng dùng lại cảnh quay, âm nhạc, nhân vật hay hình ảnh của người khác, và hãy tuân thủ quy định của nền tảng về việc gắn nhãn nội dung AI.

## Ghi công và giấy phép

- Bản gốc: [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), bản quyền 2026 JuneYaooo, Apache 2.0. Xem [LICENSE](../LICENSE) và [NOTICE](../NOTICE)
- Lấy cảm hứng từ [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- Phần tách âm thanh dùng [UVR MDX-Net](https://github.com/TRvlvr/model_repo) và [BandIt v2](https://github.com/kwatcharasupat/bandit-v2) (trọng số CC BY-SA 4.0). Cả hai mô hình được tải về khi dùng lần đầu và không nằm trong repo này
