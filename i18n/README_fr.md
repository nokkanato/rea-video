<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

Décortiquez une vidéo plan par plan : filmée, générée par IA ou codée, et comment la refaire.

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | [中文](README_zh.md) | [日本語](README_ja.md) | [한국어](README_ko.md) | [Tiếng Việt](README_vi.md) | [Español](README_es.md) | [Português](README_pt.md) | Français | [Deutsch](README_de.md) | [Русский](README_ru.md) | [Türkçe](README_tr.md) | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="À gauche : le clip TikTok original, filmé au téléphone. À droite : le clip refait avec l'IA, avec un autre produit">

</div>

> Ceci est la copie de travail de Nok, basée sur [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) (Apache 2.0).
> L'essentiel du travail revient à l'auteur d'origine. Nos modifications sont listées dans [Ce que change cette copie](#ce-que-change-cette-copie).

## Ce que fait l'outil

Donnez-lui une vidéo de référence. rea-video la découpe en plans, sépare l'audio et répond plan par plan :

- Comment l'image a été faite : prise de vue réelle, IA, avatar en synchronisation labiale, 3D, animation, code/template ou capture d'écran vidéo
- Pour une prise de vue réelle : le nombre d'installations et de positions de caméra, le cadrage, les mouvements de caméra, l'éclairage et l'étalonnage
- Pour l'IA : les indices, un prompt reconstitué pour chaque plan et le modèle à utiliser
- Texte à l'écran : chaque ligne de sous-titre avec son début et sa fin (export en SRT / ASS), stickers, image dans l'image
- Montage : où se trouvent les coupes, à quel rythme, et si elles tombent sur le temps
- Audio : voix humaine ou IA, musique IA ou de banque sonore, BPM, et l'événement à l'image sur lequel tombe chaque effet sonore
- Ce que vous devez fournir vous-même : enregistrements d'écran, photos de produit, captures d'écran

Pour les vidéos de magie, il repère image par image le moment qui révèle chaque tour, avec un clip au ralenti. Sur demande, il extrait aussi les retournements, les moments forts et les ratés.

Chaque analyse produit deux résultats :

- **Rapport** (`report.html` ou PDF) pour les humains, divisé en une partie analyse et une partie recréation
- **[VIDEO.md](https://videomd.github.io/videomd/)** pour votre IA, organisé par niveaux afin qu'elle ne lise que ce dont la question a besoin et consomme moins de tokens

rea-video ne génère pas de vidéo. Il vous dit comment l'original a été fait et comment le refaire.

## Un exemple tiré de notre propre travail

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="Storyboard du clip du shih tzu dans la glace"></a></td>
<td valign="top">
<b>Un shih tzu dans un bac à glaces</b> · 8 s · vertical 9:16 · 1 plan<br>
Verdict : vidéo 100% générée par IA, confiance de 84% (mesures des outils + modèle de vision + relecture par l'agent)<br>
Indices : un filigrane Gemini/Veo en forme d'étincelle dans le coin inférieur droit pendant tout le clip, un texte illisible sur l'emballage du cornet, et une cuillère qui prélève le ventre du chien comme une boule de glace, laquelle se transforme en chiot, ce qui est impossible en réalité<br>
Plan de recréation : une seule génération à partir d'une première et d'une dernière image, sans montage, avec un fond musical de type banque sonore à 99 BPM<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">Rapport complet</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">Clip original</a> (par @ozzutheshihtzu, absent de ce dépôt)
</td>
</tr></table>

Les exemples de l'auteur d'origine (techniques mixtes, 3D, promotion de produit, clip musical, unboxing) se trouvent dans [docs/en/cases.md](../docs/en/cases.md).

## Démarrage rapide

Il vous faut ffmpeg et Python 3.10+.

Le plus simple est de le demander à un agent (Claude Code, Codex ou tout agent capable d'exécuter des commandes) :

```text
Installe https://github.com/nokkanato/rea-video, puis analyse cette vidéo : /path/to/video.mp4
```

Ou installez-le vous-même :

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

Le script d'installation met en place la CLI et crée les liens vers la skill dans les dossiers habituels des agents.

Vous pouvez aussi l'ajouter comme plugin d'agent :

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## Analyse en une seule commande

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- Par défaut, `outdir` vaut `./out/<clip name>` et `lang` vaut `en`
- La première étape lance `rea-video decompose`. Elle utilise un modèle capable de lire la vidéo si une clé est configurée ; sans clé, elle fonctionne quand même, avec des étiquettes de plan moins précises
- La deuxième étape confie la relecture à une CLI d'agent dans l'ordre `agy` → `gemini` → `claude` → `codex`, en passant à la suivante en cas d'échec. Choisissez-en une avec `REA_REVIEWER=`
- Sans CLI d'agent (ou avec `REA_REVIEWER=none`), le script s'arrête après decompose et affiche les étapes de relecture
- Claude et Codex ne peuvent pas écouter l'audio, leur verdict sonore vient donc de l'analyse de rea-video. agy et Gemini peuvent écouter les pistes séparées

## Clés (facultatif)

```bash
cp .env.example .env
```

Ouvrez `.env` et remplissez l'une des options :

- `GEMINI_API_KEY`, gratuite sur https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL` pour tout endpoint compatible OpenAI qui accepte les images

`.env` est dans le `.gitignore`. Ne le committez jamais, ne collez pas de clé dans un chat et n'en mettez pas dans une ligne de commande.

## Précision

Chiffres issus des jeux de test de l'auteur d'origine, pour le verdict sur la façon dont chaque plan a été fait, pondérés par la durée du plan :

| | Fichiers originaux (holdout) | Téléchargements de plateformes, réencodés |
|---|---|---|
| Outils seuls (hors ligne, gratuit) | 99.6% / 98.9% | 88.6% |
| + modèle de vision (Gemini) | 99.6% / 99.8% | 99.6% |
| + relecture visuelle par l'agent | 99.6% / 99.8% | 100% |

Les vidéos téléchargées depuis TikTok et des plateformes similaires ont été recompressées, ce qui efface les indices liés au bruit du capteur. Une vérification visuelle (modèle ou agent) est donc nécessaire pour repasser au-dessus de 99%. Les chiffres et la façon de les reproduire sont dans [eval/RESULTS.md](../eval/RESULTS.md).

## Ce que change cette copie

- Ajoute [scripts/rea-agy.sh](../scripts/rea-agy.sh) : decompose et relecture par l'agent en une seule commande, avec un ordre de repli quand un agent échoue
- Fonctionne sans aucune clé, et sans Gemini ni agy
- Ajoute [.env.example](../.env.example) et des règles de gestion des clés dans [AGENTS.md](../AGENTS.md)
- Ce README est réécrit, en thaï d'abord puis en anglais, avec un exemple tiré de notre propre travail

Les autres README du dossier `i18n/` sont des traductions de celui-ci et renvoient à ce dépôt.

## Documentation

Les documents liés ci-dessous sont en anglais.

- [docs/en/workflow.md](../docs/en/workflow.md) : le parcours complet, de l'installation au plan de recréation
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md) : tout ce que l'outil détecte
- [docs/en/replicate.md](../docs/en/replicate.md) : comment refaire une vidéo à partir du rapport
- [docs/en/cases.md](../docs/en/cases.md) : le détail de chaque exemple
- [docs/en/cli.md](../docs/en/cli.md) : utilisation de la CLI
- [docs/en/videomd.md](../docs/en/videomd.md) : le format VIDEO.md

La documentation et les rapports existent en anglais et en chinois. Passez à l'anglais avec `rea-video prefs lang en`.

## Bien l'utiliser

rea-video sert à apprendre la structure, le rythme et les techniques d'une vidéo, puis à la refaire avec du contenu dont vous avez les droits. Ne réutilisez pas les images, la musique, les personnages ou l'apparence d'autres personnes, et respectez les règles des plateformes sur le signalement des contenus IA.

## Crédits et licence

- Original : [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), copyright 2026 JuneYaooo, Apache 2.0. Voir [LICENSE](../LICENSE) et [NOTICE](../NOTICE)
- Inspiré de [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- La séparation du son utilise [UVR MDX-Net](https://github.com/TRvlvr/model_repo) et [BandIt v2](https://github.com/kwatcharasupat/bandit-v2) (poids CC BY-SA 4.0). Les deux modèles sont téléchargés à la première utilisation et ne font pas partie de ce dépôt
