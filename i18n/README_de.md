<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

Zerlegt ein Video Einstellung für Einstellung: gefilmt, KI-generiert oder programmiert, und wie man es nachbaut.

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | [中文](README_zh.md) | [日本語](README_ja.md) | [한국어](README_ko.md) | [Tiếng Việt](README_vi.md) | [Español](README_es.md) | [Português](README_pt.md) | [Français](README_fr.md) | Deutsch | [Русский](README_ru.md) | [Türkçe](README_tr.md) | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="Links: der originale TikTok-Clip, mit dem Handy gefilmt. Rechts: der mit KI nachgebaute Clip mit einem anderen Produkt">

</div>

> Dies ist die Arbeitskopie von Nok, aufgebaut auf [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) (Apache 2.0).
> Die Kernarbeit stammt vom ursprünglichen Autor. Unsere Änderungen stehen unter [Was diese Kopie ändert](#was-diese-kopie-ändert).

## Was es macht

Gib ein Referenzvideo hinein. rea-video schneidet es in Einstellungen, trennt den Ton auf und beantwortet für jede Einstellung:

- Wie das Bild entstanden ist: Realaufnahme, KI, lippensynchroner Avatar, 3D, Animation, Code/Template oder Bildschirmaufnahme
- Bei Realaufnahmen: wie viele Sets und Kamerapositionen, Bildausschnitt, Kamerabewegungen, Licht und Farbkorrektur
- Bei KI: die Belege, ein rekonstruierter Prompt pro Einstellung und welches Modell sich eignet
- Text im Bild: jede Untertitelzeile mit Start- und Endzeit (Export als SRT / ASS), Sticker, Bild-in-Bild
- Schnitt: wo die Schnitte liegen, wie schnell sie sind und ob sie auf dem Beat sitzen
- Ton: menschliche oder KI-Stimme, KI- oder Archivmusik, BPM und auf welches Bildereignis jeder Soundeffekt fällt
- Was du selbst beisteuern musst: Bildschirmaufnahmen, Produktfotos, Screenshots

Bei Zaubervideos findet es Bild für Bild den Moment, der den jeweiligen Trick verrät, samt Zeitlupenclip. Auf Wunsch holt es auch Wendungen, Höhepunkte und Patzer heraus.

Jede Analyse liefert zwei Ergebnisse:

- **Bericht** (`report.html` oder PDF) für Menschen, aufgeteilt in einen Analyseteil und einen Nachbauteil
- **[VIDEO.md](https://videomd.github.io/videomd/)** für deine KI, in Ebenen gegliedert, damit sie nur liest, was eine Frage braucht, und weniger Tokens verbraucht

rea-video rendert kein Video. Es sagt dir, wie das Original gemacht wurde und wie du es nachbaust.

## Ein Beispiel aus unserer eigenen Arbeit

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="Storyboard des Gelato-Clips mit dem Shih Tzu"></a></td>
<td valign="top">
<b>Shih Tzu in einer Eistheke</b> · 8 s · Hochformat 9:16 · 1 Einstellung<br>
Urteil: zu 100% KI-generiertes Video, 84% Konfidenz (Messwerte der Tools + Vision-Modell + Prüfung durch den Agenten)<br>
Belege: ein funkelförmiges Gemini/Veo-Wasserzeichen unten rechts während des ganzen Clips, unleserlicher Text auf der Waffelhülle und ein Portionierer, der den Bauch des Hundes als Eiskugel heraushebt, die sich in einen Welpen verwandelt, was in Wirklichkeit unmöglich ist<br>
Nachbauplan: eine einzige Generierung aus einem ersten und einem letzten Bild, kein Schnitt, dazu ein Musikbett im Stil von Archivmusik mit 99 BPM<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">Vollständiger Bericht</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">Originalclip</a> (von @ozzutheshihtzu, nicht in diesem Repo)
</td>
</tr></table>

Die Beispiele des ursprünglichen Autors (Mischformen, 3D, Produktwerbung, Musikvideo, Unboxing) stehen in [docs/en/cases.md](../docs/en/cases.md).

## Schnellstart

Du brauchst ffmpeg und Python 3.10+.

Am einfachsten sagst du es einem Agenten (Claude Code, Codex oder jedem anderen, der Befehle ausführen kann):

```text
Installiere https://github.com/nokkanato/rea-video und analysiere dann dieses Video: /path/to/video.mp4
```

Oder installiere es selbst:

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

Das Installationsskript richtet die CLI ein und verlinkt den Skill in die üblichen Agentenordner.

Du kannst es auch als Agenten-Plugin hinzufügen:

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## Analyse mit einem Befehl

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir` ist standardmäßig `./out/<clip name>` und `lang` standardmäßig `en`
- Schritt eins führt `rea-video decompose` aus. Ist ein Schlüssel gesetzt, nutzt es ein videofähiges Modell; ohne Schlüssel läuft es trotzdem, nur mit gröberen Labels für die Einstellungen
- Schritt zwei übergibt die Prüfung an eine Agenten-CLI in der Reihenfolge `agy` → `gemini` → `claude` → `codex` und geht zur nächsten, wenn eine scheitert. Mit `REA_REVIEWER=` wählst du eine aus
- Ohne Agenten-CLI (oder mit `REA_REVIEWER=none`) stoppt das Skript nach decompose und gibt die Prüfschritte aus
- Claude und Codex können keinen Ton hören, ihr Urteil zum Ton stammt daher aus der Analyse von rea-video. agy und Gemini können sich die getrennten Tonspuren anhören

## Schlüssel (optional)

```bash
cp .env.example .env
```

Öffne `.env` und fülle eine der Optionen aus:

- `GEMINI_API_KEY`, kostenlos unter https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL` für jeden OpenAI-kompatiblen Endpunkt, der Bilder annimmt

`.env` steht in der `.gitignore`. Committe die Datei nie, füge keinen Schlüssel in einen Chat ein und schreibe keinen in eine Befehlszeile.

## Genauigkeit

Zahlen aus den Testsätzen des ursprünglichen Autors für das Urteil, wie eine Einstellung gemacht wurde, gewichtet nach ihrer Dauer:

| | Originaldateien (Holdout) | Neu kodierte Plattform-Downloads |
|---|---|---|
| Nur Tools (offline, kostenlos) | 99.6% / 98.9% | 88.6% |
| + Vision-Modell (Gemini) | 99.6% / 99.8% | 99.6% |
| + Sichtprüfung durch den Agenten | 99.6% / 99.8% | 100% |

Von TikTok und ähnlichen Plattformen heruntergeladene Videos wurden neu komprimiert, und dabei gehen die Belege aus dem Sensorrauschen verloren. Deshalb braucht es eine Sichtprüfung (Modell oder Agent), um wieder über 99% zu kommen. Die Zahlen und wie man sie reproduziert: [eval/RESULTS.md](../eval/RESULTS.md).

## Was diese Kopie ändert

- Ergänzt [scripts/rea-agy.sh](../scripts/rea-agy.sh): decompose und Prüfung durch den Agenten in einem Befehl, mit einer Ausweichreihenfolge, falls ein Agent scheitert
- Läuft ganz ohne Schlüssel und ohne Gemini oder agy
- Ergänzt [.env.example](../.env.example) und Regeln zum Umgang mit Schlüsseln in [AGENTS.md](../AGENTS.md)
- Dieses README ist neu geschrieben, zuerst Thailändisch, dann Englisch, mit einem Beispiel aus unserer eigenen Arbeit

Die anderen READMEs in `i18n/` sind Übersetzungen von diesem und verweisen auf dieses Repo.

## Dokumentation

Die verlinkten Dokumente sind auf Englisch.

- [docs/en/workflow.md](../docs/en/workflow.md): der gesamte Weg von der Installation bis zum Nachbauplan
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md): alles, was es erkennt
- [docs/en/replicate.md](../docs/en/replicate.md): wie man anhand des Berichts nachbaut
- [docs/en/cases.md](../docs/en/cases.md): Details zu jedem Beispiel
- [docs/en/cli.md](../docs/en/cli.md): Verwendung der CLI
- [docs/en/videomd.md](../docs/en/videomd.md): das Format VIDEO.md

Dokumentation und Berichte gibt es auf Englisch und Chinesisch. Mit `rea-video prefs lang en` stellst du auf Englisch um.

## Richtig verwenden

rea-video ist dafür da, Aufbau, Tempo und Techniken eines Videos zu lernen und es dann mit Material nachzubauen, an dem du die Rechte hast. Verwende keine Aufnahmen, Musik, Figuren oder Abbilder anderer Menschen, und halte dich an die Regeln der Plattformen zur Kennzeichnung von KI-Inhalten.

## Credits und Lizenz

- Original: [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), Copyright 2026 JuneYaooo, Apache 2.0. Siehe [LICENSE](../LICENSE) und [NOTICE](../NOTICE)
- Inspiriert von [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- Die Tontrennung nutzt [UVR MDX-Net](https://github.com/TRvlvr/model_repo) und [BandIt v2](https://github.com/kwatcharasupat/bandit-v2) (Gewichte CC BY-SA 4.0). Beide Modelle werden bei der ersten Nutzung heruntergeladen und sind nicht Teil dieses Repos
