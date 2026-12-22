<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

Bir videoyu plan plan çözümler: gerçek çekim mi, yapay zekâ mı, kod mu, ve nasıl yeniden yapılır.

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | [中文](README_zh.md) | [日本語](README_ja.md) | [한국어](README_ko.md) | [Tiếng Việt](README_vi.md) | [Español](README_es.md) | [Português](README_pt.md) | [Français](README_fr.md) | [Deutsch](README_de.md) | [Русский](README_ru.md) | Türkçe | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="Sol: telefonla çekilmiş orijinal TikTok klibi. Sağ: yapay zekâyla, ürün değiştirilerek yeniden yapılan klip">

</div>

> Bu, Nok'un [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) (Apache 2.0) üzerine kurduğu çalışma kopyasıdır.
> Asıl emek orijinal geliştiriciye aittir. Bizim değişikliklerimiz [Bu kopyada neler değişti](#bu-kopyada-neler-değişti) bölümünde listelenmiştir.

## Ne yapar

Ona bir referans video verin. rea-video videoyu planlara böler, sesi ayırır ve her plan için şunları yanıtlar:

- Görüntü nasıl yapılmış: gerçek çekim, yapay zekâ, dudak senkronlu avatar, 3D, animasyon, kod/şablon veya ekran kaydı
- Gerçek çekimse: kaç kurulum ve kamera konumu var, kadraj, kamera hareketleri, ışık ve renk düzenlemesi nasıl
- Yapay zekâysa: bunu gösteren kanıtlar, her plan için tersine çıkarılmış prompt ve hangi modelin kullanılacağı
- Ekrandaki yazılar: başlangıç ve bitiş zamanlarıyla her altyazı satırı (SRT / ASS olarak dışa aktarılır), çıkartmalar, resim içinde resim
- Kurgu: kesmeler nerede, ne kadar hızlı ve müziğin vuruşuna oturuyor mu
- Ses: insan sesi mi yapay zekâ sesi mi, yapay zekâ müziği mi kütüphane müziği mi, BPM ve her ses efektinin görüntüdeki hangi olaya denk geldiği
- Sizin hazırlamanız gerekenler: ekran kayıtları, ürün fotoğrafları, ekran görüntüleri

Sihirbazlık videolarında her numaranın çözüldüğü anı kare kare bulur ve ağır çekim klibini verir. İsterseniz ters köşeleri, doruk anlarını ve hataları da çıkarır.

Her çözümleme iki çıktı verir:

- **Rapor** (`report.html` veya PDF): insanlar için, çözümleme ve yeniden yapım olarak iki bölüm
- **[VIDEO.md](https://videomd.github.io/videomd/)**: yapay zekânız için, yalnızca sorunun gerektirdiği kısmı okuyup daha az token harcasın diye katmanlı düzenlenmiş

rea-video video render etmez. Orijinalin nasıl yapıldığını ve nasıl yeniden yapılacağını söyler.

## Kendi işimizden bir örnek

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="Gelato dolabındaki Shih Tzu klibinin storyboard'u"></a></td>
<td valign="top">
<b>Gelato dolabında bir Shih Tzu</b> · 8 sn · dikey 9:16 · 1 plan<br>
Karar: 100% yapay zekâ üretimi video, 84% güven (araç ölçümleri + görüntü modeli + ajan incelemesi)<br>
Kanıt: klip boyunca sağ alt köşede duran Gemini/Veo yıldız filigranı, külah kılıfındaki anlamsız yazı ve köpeğin karnını dondurma topu gibi alan, sonra bu topun yavru köpeğe dönüştüğü kaşık; gerçekte böyle bir şey olamaz<br>
Yeniden yapım planı: ilk ve son kareden tek üretim, kurgu yok, 99 BPM kütüphane tarzı fon müziği<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">Tam rapor</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">Orijinal klip</a> (@ozzutheshihtzu hesabına ait, bu depoda yer almaz)
</td>
</tr></table>

Orijinal geliştiricinin örnekleri (karışık malzeme, 3D, ürün tanıtımı, müzik videosu, kutu açılışı) [docs/en/cases.md](../docs/en/cases.md) dosyasında.

## Hızlı başlangıç

ffmpeg ve Python 3.10+ gerekir.

En kolayı bir ajana (Claude Code, Codex veya komut çalıştırabilen herhangi bir ajan) şunu söylemektir:

```text
https://github.com/nokkanato/rea-video deposunu kur, sonra şu videoyu çözümle: /path/to/video.mp4
```

Ya da kendiniz kurun:

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

Kurulum betiği CLI'yi kurar ve skill'i yaygın ajan klasörlerine bağlar.

Ajan eklentisi olarak da ekleyebilirsiniz:

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## Tek komutla çözümleme

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir` varsayılan olarak `./out/<clip name>`, `lang` ise `en` olur
- İlk adım `rea-video decompose` komutunu çalıştırır. Anahtar tanımlıysa video izleyebilen bir model kullanır; anahtar yoksa yine çalışır, yalnızca plan etiketleri daha kaba olur
- İkinci adım incelemeyi `agy` → `gemini` → `claude` → `codex` sırasıyla bir ajan CLI'sine verir, biri başarısız olursa sıradakine geçer. Belirli birini `REA_REVIEWER=` ile seçebilirsiniz
- Ajan CLI'si yoksa (veya `REA_REVIEWER=none` ise) betik decompose'dan sonra durur ve inceleme adımlarını yazdırır
- Claude ve Codex ses duyamaz, bu yüzden sesle ilgili kararları rea-video'nun analizine dayanır. agy ve Gemini ayrılmış ses kanallarını dinleyebilir

## Anahtarlar (isteğe bağlı)

```bash
cp .env.example .env
```

`.env` dosyasını açıp seçeneklerden birini doldurun:

- `GEMINI_API_KEY`, https://aistudio.google.com/apikey adresinden ücretsiz
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL`, görüntü kabul eden OpenAI uyumlu herhangi bir uç nokta için

`.env` zaten gitignore'da. Onu asla commit etmeyin, anahtarı sohbete yapıştırmayın ve komut satırına yazmayın.

## Doğruluk

Rakamlar orijinal geliştiricinin test setlerinden. Videonun nasıl yapıldığına dair kararı ölçer ve plan süresine göre ağırlıklandırılmıştır:

| | Orijinal dosyalar (holdout) | Platformdan indirilen, yeniden kodlanmış videolar |
|---|---|---|
| Yalnızca araçlar (çevrimdışı, ücretsiz) | 99.6% / 98.9% | 88.6% |
| + görüntü modeli (Gemini) | 99.6% / 99.8% | 99.6% |
| + ajanın gözle incelemesi | 99.6% / 99.8% | 100% |

TikTok ve benzeri platformlardan indirilen videolar yeniden sıkıştırılmıştır. Bu, sensör gürültüsünden gelen kanıtı siler, dolayısıyla yeniden 99% üzerine çıkmak için gözle kontrol (model veya ajan) gerekir. Rakamlar ve nasıl yeniden üretilecekleri: [eval/RESULTS.md](../eval/RESULTS.md).

## Bu kopyada neler değişti

- [scripts/rea-agy.sh](../scripts/rea-agy.sh) eklendi: tek komutta çözümleme ve ajan incelemesi, bir ajan başarısız olursa yedek sırayla
- Hiç anahtar olmadan, Gemini veya agy olmadan da çalışır
- [.env.example](../.env.example) ve [AGENTS.md](../AGENTS.md) içinde anahtar kullanım kuralları eklendi
- Ana README, önce Tayca sonra İngilizce olacak şekilde, kendi işimizden bir örnekle yeniden yazıldı

Bu dosya dahil `i18n/` içindeki README'ler ana README'nin çevirisidir ve bu depoya yönlendirir.

## Belgeler

Aşağıdaki bağlantılardaki belgeler İngilizcedir.

- [docs/en/workflow.md](../docs/en/workflow.md): kurulumdan yeniden yapım planına kadar tüm süreç
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md): tespit ettiği her şey
- [docs/en/replicate.md](../docs/en/replicate.md): rapordan yola çıkarak nasıl yeniden yapılır
- [docs/en/cases.md](../docs/en/cases.md): her örneğin ayrıntıları
- [docs/en/cli.md](../docs/en/cli.md): CLI kullanımı
- [docs/en/videomd.md](../docs/en/videomd.md): VIDEO.md biçimi

Belgeler ve raporlar İngilizce ve Çince olarak sunulur. İngilizceye geçmek için: `rea-video prefs lang en`.

## Doğru kullanın

rea-video, bir videonun yapısını, temposunu ve tekniklerini öğrenmek, sonra onu kullanım hakkına sahip olduğunuz malzemeyle yeniden yapmak içindir. Başkalarının görüntülerini, müziğini, karakterlerini veya yüzünü kullanmayın ve yapay zekâ içeriğinin etiketlenmesiyle ilgili platform kurallarına uyun.

## Emeği geçenler ve lisans

- Orijinal: [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), telif hakkı 2026 JuneYaooo, Apache 2.0. Bkz. [LICENSE](../LICENSE) ve [NOTICE](../NOTICE)
- Esin kaynağı: [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- Ses ayırma için [UVR MDX-Net](https://github.com/TRvlvr/model_repo) ve [BandIt v2](https://github.com/kwatcharasupat/bandit-v2) (ağırlıklar CC BY-SA 4.0) kullanılır. İki model de ilk kullanımda indirilir ve bu deponun parçası değildir
