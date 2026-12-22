<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

영상을 샷 단위로 분석합니다. 실사 촬영인지, AI 생성인지, 코드로 만들었는지, 그리고 어떻게 다시 만드는지까지.

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | [中文](README_zh.md) | [日本語](README_ja.md) | 한국어 | [Tiếng Việt](README_vi.md) | [Español](README_es.md) | [Português](README_pt.md) | [Français](README_fr.md) | [Deutsch](README_de.md) | [Русский](README_ru.md) | [Türkçe](README_tr.md) | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="왼쪽: 휴대폰으로 찍은 원본 TikTok 영상, 오른쪽: 제품을 바꿔 AI로 다시 만든 영상">

</div>

> 이 저장소는 Nok이 직접 쓰려고 손본 사본이며, [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video)(Apache 2.0)를 기반으로 합니다.
> 핵심 작업은 원작자의 것입니다. 우리가 바꾼 내용은 [이 사본에서 바뀐 점](#이-사본에서-바뀐-점)에 정리했습니다.

## 하는 일

참고 영상 하나를 넣으면 rea-video가 샷으로 나누고 오디오를 분리한 뒤, 샷마다 다음을 알려 줍니다.

- 화면을 만든 방식: 실사 촬영, AI, 립싱크 아바타, 3D, 애니메이션, 코드/템플릿, 화면 녹화
- 실사라면: 세트와 카메라 위치의 수, 프레이밍, 카메라 움직임, 조명과 색보정
- AI라면: 그렇게 판단한 근거, 샷마다 역으로 추정한 프롬프트, 사용할 모델
- 화면 속 텍스트: 자막 한 줄마다 시작과 끝 시간(SRT / ASS로 내보내기 가능), 스티커, 화면 속 화면
- 편집: 컷 위치, 속도, 비트에 맞는지 여부
- 오디오: 사람 목소리인지 AI 목소리인지, AI 음악인지 라이브러리 음악인지, BPM, 각 효과음이 화면의 어떤 사건에 맞춰지는지
- 직접 준비해야 할 것: 화면 녹화, 제품 사진, 스크린샷

마술 영상에서는 각 트릭이 드러나는 순간을 프레임 단위로 찾아 슬로모션 클립과 함께 보여 주고, 요청하면 반전, 클라이맥스, 옥에 티도 뽑아 줍니다.

분석할 때마다 결과물이 두 가지 나옵니다.

- **리포트**(`report.html` 또는 PDF): 사람이 읽는 용도이며, 분석 부분과 리메이크 부분으로 나뉩니다
- **[VIDEO.md](https://videomd.github.io/videomd/)**: AI가 읽는 용도이며, 단계별로 구성되어 질문에 필요한 부분만 읽고 토큰을 덜 씁니다

rea-video는 영상을 렌더링하지 않습니다. 원본이 어떻게 만들어졌고 어떻게 다시 만들면 되는지 알려 줍니다.

## 우리 작업에서 나온 예시

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="시추 젤라토 영상의 스토리보드"></a></td>
<td valign="top">
<b>젤라토 냉동고 속 시추</b> · 8초 · 세로 9:16 · 1샷<br>
판정: 100% AI 생성 영상, 신뢰도 84%(도구 측정 + 비전 모델 + 에이전트 검토)<br>
근거: 영상 내내 오른쪽 아래에 보이는 Gemini/Veo 반짝이 워터마크, 콘 포장지의 깨진 글자, 그리고 스쿱이 강아지 배를 아이스크림 덩어리처럼 떠내자 그것이 새끼 강아지로 변하는, 현실에서는 불가능한 장면<br>
리메이크 계획: 첫 프레임과 마지막 프레임으로 한 번에 생성, 편집 없음, 99 BPM 라이브러리풍 배경 음악<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">전체 리포트</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">원본 영상</a>(@ozzutheshihtzu 제작, 이 저장소에는 없음)
</td>
</tr></table>

원작자의 예시(혼합 소재, 3D, 제품 홍보, 뮤직비디오, 언박싱)는 [docs/en/cases.md](../docs/en/cases.md)에 있습니다.

## 빠른 시작

ffmpeg와 Python 3.10+가 필요합니다.

가장 쉬운 방법은 에이전트(Claude Code, Codex 또는 명령을 실행할 수 있는 다른 에이전트)에게 이렇게 말하는 것입니다.

```text
https://github.com/nokkanato/rea-video 를 설치한 다음 이 영상을 분석해 줘: /path/to/video.mp4
```

직접 설치할 수도 있습니다.

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

설치 스크립트는 CLI를 설정하고, 흔히 쓰는 에이전트 폴더에 스킬을 연결합니다.

에이전트 플러그인으로 추가할 수도 있습니다.

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## 명령 하나로 분석하기

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir`의 기본값은 `./out/<clip name>`, `lang`의 기본값은 `en`입니다
- 1단계에서는 `rea-video decompose`를 실행합니다. 키가 설정되어 있으면 영상을 볼 수 있는 모델을 쓰고, 없어도 실행되지만 샷 라벨이 더 거칠어집니다
- 2단계에서는 `agy` → `gemini` → `claude` → `codex` 순서로 에이전트 CLI에 검토를 맡기고, 하나가 실패하면 다음으로 넘어갑니다. `REA_REVIEWER=`로 직접 고를 수 있습니다
- 에이전트 CLI가 없거나 `REA_REVIEWER=none`이면 스크립트는 decompose 뒤에 멈추고 검토 단계를 출력합니다
- Claude와 Codex는 오디오를 들을 수 없으므로 오디오 판정은 rea-video의 분석에서 나옵니다. agy와 Gemini는 분리된 스템을 들을 수 있습니다

## 키(선택 사항)

```bash
cp .env.example .env
```

`.env`를 열고 둘 중 하나를 채웁니다.

- `GEMINI_API_KEY`: 무료 발급 https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`, `REA_VLM_API_KEY`, `REA_VLM_MODEL`: 이미지를 받는 OpenAI 호환 엔드포인트라면 무엇이든 가능

`.env`는 gitignore에 들어 있습니다. 커밋하지 말고, 키를 채팅에 붙여 넣거나 명령줄에 적지 마세요.

## 정확도

원작자의 테스트 세트에서 나온 수치로, 제작 방식 판정을 샷 길이로 가중한 값입니다.

| | 원본 파일(holdout) | 플랫폼에서 재인코딩된 다운로드 영상 |
|---|---|---|
| 도구만 사용(오프라인, 무료) | 99.6% / 98.9% | 88.6% |
| + 비전 모델(Gemini) | 99.6% / 99.8% | 99.6% |
| + 에이전트 육안 검토 | 99.6% / 99.8% | 100% |

TikTok 같은 플랫폼에서 내려받은 영상은 다시 압축되어 센서 노이즈라는 증거가 사라집니다. 그래서 99% 위로 되돌리려면 눈으로 보는 확인(모델 또는 에이전트)이 필요합니다. 수치와 재현 방법은 [eval/RESULTS.md](../eval/RESULTS.md)에 있습니다.

## 이 사본에서 바뀐 점

- [scripts/rea-agy.sh](../scripts/rea-agy.sh) 추가: 분석과 에이전트 검토를 명령 하나로 실행하고, 에이전트가 실패하면 정해진 순서대로 다음 에이전트로 넘어갑니다
- 키가 없어도, Gemini나 agy가 없어도 실행됩니다
- [.env.example](../.env.example)을 추가하고 [AGENTS.md](../AGENTS.md)에 키 취급 규칙을 넣었습니다
- 메인 README를 태국어 먼저, 영어 다음 순서로 다시 쓰고 우리 작업의 예시를 넣었습니다

`i18n/`에 있는 다른 언어 README는 메인 README를 번역한 것이며 이 저장소를 가리킵니다.

## 문서

- [docs/en/workflow.md](../docs/en/workflow.md): 설치부터 리메이크 계획까지 전체 과정
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md): 감지할 수 있는 모든 것
- [docs/en/replicate.md](../docs/en/replicate.md): 리포트를 보고 다시 만드는 방법
- [docs/en/cases.md](../docs/en/cases.md): 각 예시의 자세한 내용
- [docs/en/cli.md](../docs/en/cli.md): CLI 사용법
- [docs/en/videomd.md](../docs/en/videomd.md): VIDEO.md 형식

링크된 문서는 영어로 되어 있습니다. 문서와 리포트는 영어와 중국어로 제공되며, `rea-video prefs lang en`으로 영어로 바꿀 수 있습니다.

## 올바르게 사용하기

rea-video는 영상의 구조, 호흡, 기법을 배운 뒤 사용 권리가 있는 소재로 다시 만들기 위한 도구입니다. 다른 사람의 영상, 음악, 캐릭터, 초상을 가져다 쓰지 말고, AI 콘텐츠 표시에 관한 플랫폼 규칙을 따르세요.

## 크레딧과 라이선스

- 원본: [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video), copyright 2026 JuneYaooo, Apache 2.0. [LICENSE](../LICENSE)와 [NOTICE](../NOTICE)를 참고하세요
- [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)에서 영감을 받았습니다
- 소리 분리에는 [UVR MDX-Net](https://github.com/TRvlvr/model_repo)과 [BandIt v2](https://github.com/kwatcharasupat/bandit-v2)(가중치 CC BY-SA 4.0)를 사용합니다. 두 모델은 처음 사용할 때 다운로드되며 이 저장소에는 포함되지 않습니다
