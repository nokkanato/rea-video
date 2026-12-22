<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

Analiza un vídeo plano a plano: si está grabado, generado con IA o hecho con código, y cómo rehacerlo.

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | [中文](README_zh.md) | [日本語](README_ja.md) | [한국어](README_ko.md) | [Tiếng Việt](README_vi.md) | Español | [Português](README_pt.md) | [Français](README_fr.md) | [Deutsch](README_de.md) | [Русский](README_ru.md) | [Türkçe](README_tr.md) | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="Izquierda: el clip original de TikTok, grabado con un móvil. Derecha: el clip rehecho con IA, con otro producto">

</div>

> Esta es la copia de trabajo de Nok, basada en [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) (Apache 2.0).
> El trabajo principal es del autor original. Nuestros cambios están en [Qué cambia esta copia](#qué-cambia-esta-copia).

## Qué hace

Dale un vídeo de referencia. rea-video lo divide en planos, separa el audio y responde plano a plano:

- Cómo se hizo la imagen: grabación real, IA, avatar con sincronización labial, 3D, animación, código/plantilla o grabación de pantalla
- Si es grabación real: cuántos montajes de escena y posiciones de cámara hay, el encuadre, los movimientos de cámara, la iluminación y el etalonaje
- Si es IA: las pruebas, un prompt reconstruido para cada plano y qué modelo usar
- Texto en pantalla: cada línea de subtítulo con su inicio y su fin (se exporta a SRT / ASS), stickers, imagen dentro de imagen
- Montaje: dónde están los cortes, a qué ritmo van y si caen en el compás de la música
- Audio: voz humana o de IA, música de IA o de librería, BPM y con qué evento de la imagen coincide cada efecto de sonido
- Lo que tienes que aportar tú: grabaciones de pantalla, fotos de producto, capturas

En los vídeos de magia localiza fotograma a fotograma el momento que revela cada truco, con un clip a cámara lenta. Si se lo pides, también extrae giros, clímax y fallos.

Cada análisis genera dos resultados:

- **Informe** (`report.html` o PDF) para personas, dividido en una parte de análisis y otra de recreación
- **[VIDEO.md](https://videomd.github.io/videomd/)** para tu IA, organizado por niveles para que lea solo lo que cada pregunta necesita y gaste menos tokens

rea-video no renderiza vídeo. Te dice cómo se hizo el original y cómo rehacerlo.

## Un ejemplo de nuestro propio trabajo

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="Storyboard del clip del shih tzu en el gelato"></a></td>
<td valign="top">
<b>Shih tzu en una vitrina de gelato</b> · 8 s · vertical 9:16 · 1 plano<br>
Veredicto: vídeo 100% generado con IA, 84% de confianza (mediciones de las herramientas + modelo de visión + revisión del agente)<br>
Pruebas: una marca de agua de Gemini/Veo en forma de destello en la esquina inferior derecha durante todo el clip, texto ilegible en el envoltorio del cono y una cuchara que saca la barriga del perro como una bola de helado que se convierte en cachorro, algo imposible en la realidad<br>
Plan de recreación: una sola generación a partir de un primer y un último fotograma, sin montaje, con una base musical tipo librería a 99 BPM<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">Informe completo</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">Clip original</a> (de @ozzutheshihtzu, no incluido en este repo)
</td>
</tr></table>

Los ejemplos del autor original (técnicas mixtas, 3D, promoción de producto, videoclip, unboxing) están en [docs/en/cases.md](../docs/en/cases.md).

## Inicio rápido

Necesitas ffmpeg y Python 3.10+.

Lo más fácil es pedírselo a un agente (Claude Code, Codex o cualquiera que pueda ejecutar comandos):

```text
Instala https://github.com/nokkanato/rea-video y luego analiza este vídeo: /path/to/video.mp4
```

O instálalo tú:

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

El script de instalación configura la CLI y enlaza la skill en las carpetas habituales de los agentes.

También puedes añadirlo como plugin del agente:

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## Análisis con un solo comando

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir` es por defecto `./out/<clip name>` y `lang` es por defecto `en`
- El primer paso ejecuta `rea-video decompose`. Usa un modelo que admite vídeo si hay una clave configurada; sin ella también funciona, pero las etiquetas de los planos son menos precisas
- El segundo paso pasa la revisión a una CLI de agente en el orden `agy` → `gemini` → `claude` → `codex`, y salta a la siguiente si una falla. Elige una con `REA_REVIEWER=`
- Si no hay ninguna CLI de agente (o con `REA_REVIEWER=none`), el script se detiene después de decompose e imprime los pasos de la revisión
- Claude y Codex no pueden oír audio, así que su veredicto sobre el sonido sale del análisis de rea-video. agy y Gemini pueden escuchar las pistas separadas

## Claves (opcional)

```bash
cp .env.example .env
```

Abre `.env` y rellena una de las opciones:

- `GEMINI_API_KEY`, gratis en https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL` para cualquier endpoint compatible con OpenAI que acepte imágenes

`.env` está en `.gitignore`. No lo incluyas nunca en un commit, no pegues una clave en un chat ni la escribas en la línea de comandos.

## Precisión

Cifras de los conjuntos de prueba del autor original para el veredicto sobre cómo se hizo cada plano, ponderadas por la duración del plano:

| | Archivos originales (holdout) | Descargas de plataformas, recodificadas |
|---|---|---|
| Solo herramientas (sin conexión, gratis) | 99.6% / 98.9% | 88.6% |
| + modelo de visión (Gemini) | 99.6% / 99.8% | 99.6% |
| + revisión visual del agente | 99.6% / 99.8% | 100% |

Los vídeos descargados de TikTok y plataformas parecidas se han vuelto a comprimir, y eso borra las pruebas del ruido del sensor. Por eso hace falta una comprobación visual (modelo o agente) para volver a superar el 99%. Las cifras y cómo reproducirlas están en [eval/RESULTS.md](../eval/RESULTS.md).

## Qué cambia esta copia

- Añade [scripts/rea-agy.sh](../scripts/rea-agy.sh): decompose y revisión del agente en un solo comando, con un orden de reserva por si un agente falla
- Funciona sin ninguna clave y sin Gemini ni agy
- Añade [.env.example](../.env.example) y normas para el manejo de claves en [AGENTS.md](../AGENTS.md)
- Este README está reescrito, primero en tailandés y después en inglés, con un ejemplo de nuestro propio trabajo

Los demás README de `i18n/` son traducciones de este y apuntan a este repo.

## Documentación

Los documentos enlazados están en inglés.

- [docs/en/workflow.md](../docs/en/workflow.md): el recorrido completo, de la instalación al plan de recreación
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md): todo lo que detecta
- [docs/en/replicate.md](../docs/en/replicate.md): cómo rehacer un vídeo a partir del informe
- [docs/en/cases.md](../docs/en/cases.md): detalles de cada ejemplo
- [docs/en/cli.md](../docs/en/cli.md): uso de la CLI
- [docs/en/videomd.md](../docs/en/videomd.md): el formato VIDEO.md

La documentación y los informes están disponibles en inglés y chino. Cambia a inglés con `rea-video prefs lang en`.

## Úsalo bien

rea-video sirve para aprender la estructura, el ritmo y las técnicas de un vídeo y después rehacerlo con material sobre el que tengas derechos. No reutilices grabaciones, música, personajes ni la imagen de otras personas, y respeta las normas de cada plataforma sobre el etiquetado de contenido hecho con IA.

## Créditos y licencia

- Original: [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), copyright 2026 JuneYaooo, Apache 2.0. Consulta [LICENSE](../LICENSE) y [NOTICE](../NOTICE)
- Inspirado en [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- La separación de sonido usa [UVR MDX-Net](https://github.com/TRvlvr/model_repo) y [BandIt v2](https://github.com/kwatcharasupat/bandit-v2) (pesos CC BY-SA 4.0). Ambos modelos se descargan la primera vez que se usan y no forman parte de este repo
