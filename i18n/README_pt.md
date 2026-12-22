<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

Analise um vídeo plano a plano: se foi filmado, gerado por IA ou feito com código, e como refazê-lo.

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | [中文](README_zh.md) | [日本語](README_ja.md) | [한국어](README_ko.md) | [Tiếng Việt](README_vi.md) | [Español](README_es.md) | Português | [Français](README_fr.md) | [Deutsch](README_de.md) | [Русский](README_ru.md) | [Türkçe](README_tr.md) | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="Esquerda: o clipe original do TikTok, filmado com celular. Direita: o clipe refeito com IA, com outro produto">

</div>

> Esta é a cópia de trabalho de Nok, baseada em [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video) (Apache 2.0).
> O trabalho principal é do autor original. Nossas mudanças estão em [O que esta cópia muda](#o-que-esta-cópia-muda).

## O que ele faz

Envie um vídeo de referência. O rea-video divide o vídeo em planos, separa o áudio e responde plano a plano:

- Como a imagem foi feita: filmagem real, IA, avatar com sincronia labial, 3D, animação, código/template ou gravação de tela
- Se for filmagem real: quantos sets e posições de câmera, o enquadramento, os movimentos de câmera, a iluminação e a correção de cor
- Se for IA: as evidências, um prompt reconstruído para cada plano e qual modelo usar
- Texto na tela: cada linha de legenda com início e fim (exporta para SRT / ASS), stickers, picture-in-picture
- Edição: onde estão os cortes, em que velocidade e se eles caem na batida
- Áudio: voz humana ou de IA, música de IA ou de biblioteca, BPM e em qual evento da imagem cada efeito sonoro cai
- O que você precisa providenciar: gravações de tela, fotos de produto, capturas de tela

Em vídeos de mágica, ele encontra quadro a quadro o momento que revela cada truque, com um clipe em câmera lenta. Se você pedir, também separa reviravoltas, clímax e erros de gravação.

Cada análise gera dois resultados:

- **Relatório** (`report.html` ou PDF) para pessoas, dividido em uma parte de análise e outra de recriação
- **[VIDEO.md](https://videomd.github.io/videomd/)** para a sua IA, organizado em níveis para que ela leia só o que a pergunta exige e gaste menos tokens

O rea-video não renderiza vídeo. Ele diz como o original foi feito e como refazê-lo.

## Um exemplo do nosso próprio trabalho

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="Storyboard do clipe do shih tzu no gelato"></a></td>
<td valign="top">
<b>Shih tzu em um freezer de gelato</b> · 8 s · vertical 9:16 · 1 plano<br>
Veredito: vídeo 100% gerado por IA, 84% de confiança (medições das ferramentas + modelo de visão + revisão do agente)<br>
Evidências: uma marca d'água do Gemini/Veo em forma de brilho no canto inferior direito durante todo o clipe, texto sem sentido na embalagem da casquinha e uma colher que tira a barriga do cachorro como uma bola de sorvete que vira um filhote, o que é impossível na realidade<br>
Plano de recriação: uma única geração a partir do primeiro e do último quadro, sem edição, com uma trilha de fundo no estilo de biblioteca a 99 BPM<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">Relatório completo</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">Clipe original</a> (de @ozzutheshihtzu, não incluído neste repo)
</td>
</tr></table>

Os exemplos do autor original (mídia mista, 3D, promoção de produto, videoclipe, unboxing) estão em [docs/en/cases.md](../docs/en/cases.md).

## Início rápido

Você precisa de ffmpeg e Python 3.10+.

O jeito mais fácil é pedir a um agente (Claude Code, Codex ou qualquer outro que execute comandos):

```text
Instale https://github.com/nokkanato/rea-video e depois analise este vídeo: /path/to/video.mp4
```

Ou instale você mesmo:

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

O script de instalação configura a CLI e cria links da skill nas pastas usuais dos agentes.

Você também pode adicioná-lo como plugin do agente:

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## Análise com um único comando

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- O padrão de `outdir` é `./out/<clip name>` e o de `lang` é `en`
- A primeira etapa executa `rea-video decompose`. Ela usa um modelo que aceita vídeo se houver uma chave configurada; sem chave também funciona, mas com rótulos de plano menos precisos
- A segunda etapa passa a revisão para uma CLI de agente na ordem `agy` → `gemini` → `claude` → `codex`, seguindo para a próxima quando uma falha. Escolha uma com `REA_REVIEWER=`
- Sem nenhuma CLI de agente (ou com `REA_REVIEWER=none`), o script para depois do decompose e imprime as etapas da revisão
- Claude e Codex não conseguem ouvir áudio, então o veredito deles sobre o som vem da análise do rea-video. agy e Gemini conseguem ouvir as faixas separadas

## Chaves (opcional)

```bash
cp .env.example .env
```

Abra o `.env` e preencha uma das opções:

- `GEMINI_API_KEY`, grátis em https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL` para qualquer endpoint compatível com OpenAI que aceite imagens

O `.env` está no `.gitignore`. Nunca faça commit dele, não cole uma chave em um chat nem a coloque na linha de comando.

## Precisão

Números dos conjuntos de teste do autor original para o veredito de como cada plano foi feito, ponderados pela duração do plano:

| | Arquivos originais (holdout) | Downloads de plataformas, recodificados |
|---|---|---|
| Só ferramentas (offline, grátis) | 99.6% / 98.9% | 88.6% |
| + modelo de visão (Gemini) | 99.6% / 99.8% | 99.6% |
| + revisão visual do agente | 99.6% / 99.8% | 100% |

Vídeos baixados do TikTok e de plataformas parecidas foram comprimidos de novo, o que apaga as evidências do ruído do sensor. Por isso é preciso uma checagem visual (modelo ou agente) para voltar a passar de 99%. Os números e como reproduzi-los estão em [eval/RESULTS.md](../eval/RESULTS.md).

## O que esta cópia muda

- Adiciona [scripts/rea-agy.sh](../scripts/rea-agy.sh): decompose e revisão do agente em um só comando, com uma ordem de reserva para quando um agente falha
- Funciona sem nenhuma chave e sem Gemini ou agy
- Adiciona [.env.example](../.env.example) e regras para lidar com chaves em [AGENTS.md](../AGENTS.md)
- Este README foi reescrito, primeiro em tailandês e depois em inglês, com um exemplo do nosso próprio trabalho

Os outros READMEs em `i18n/` são traduções deste e apontam para este repo.

## Documentação

Os documentos com link abaixo estão em inglês.

- [docs/en/workflow.md](../docs/en/workflow.md): o caminho completo, da instalação ao plano de recriação
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md): tudo o que ele detecta
- [docs/en/replicate.md](../docs/en/replicate.md): como refazer um vídeo a partir do relatório
- [docs/en/cases.md](../docs/en/cases.md): detalhes de cada exemplo
- [docs/en/cli.md](../docs/en/cli.md): uso da CLI
- [docs/en/videomd.md](../docs/en/videomd.md): o formato VIDEO.md

A documentação e os relatórios estão disponíveis em inglês e chinês. Mude para inglês com `rea-video prefs lang en`.

## Use do jeito certo

O rea-video serve para aprender a estrutura, o ritmo e as técnicas de um vídeo e depois refazê-lo com material que você tem o direito de usar. Não reutilize filmagens, músicas, personagens ou a imagem de outras pessoas, e siga as regras das plataformas sobre a identificação de conteúdo feito com IA.

## Créditos e licença

- Original: [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), copyright 2026 JuneYaooo, Apache 2.0. Veja [LICENSE](../LICENSE) e [NOTICE](../NOTICE)
- Inspirado em [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- A separação de som usa [UVR MDX-Net](https://github.com/TRvlvr/model_repo) e [BandIt v2](https://github.com/kwatcharasupat/bandit-v2) (pesos CC BY-SA 4.0). Os dois modelos são baixados no primeiro uso e não fazem parte deste repo
