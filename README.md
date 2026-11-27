# smart_share_card

Zero-dependency Flutter package for rendering crisp, branded PNG share cards built for WhatsApp, Telegram & Instagram Status organic growth:

- **`ScoreShareCard`** — Quiz score challenge card (`quizbaaz`, `SpeakEasy`)
- **`JobAlertShareCard`** — Clean job/exam alert card (`karmopath`)
- **`SummaryShareCard`** — Financial / receipt / monthly summary card (`khoroch-diary`, `spendstory`)
- **`StreakShareCard`** — Daily streak milestone card (`SpeakEasy`, `GrammarBondhu`)
- **`SmartShareCardController.capturePng()`** — Exports `3x` PNG `Uint8List` with zero native plugins
- **`ShareCardCaption`** — Ready-to-use EN & বাংলা captions with your Play Store link

## Install

```yaml
dependencies:
  smart_share_card:
    git:
      url: https://github.com/Keshab1997/smart_share_card.git
      ref: main
```

## Quick Start

```dart
final controller = SmartShareCardController();

SmartShareCardCanvas(
  controller: controller,
  child: const JobAlertShareCard(
    brand: ShareCardBrand(
      appName: 'Karmopath',
      footerCta: 'Download Karmopath on Google Play',
    ),
    postTitle: 'WBPSC Clerkship Recruitment',
    organization: 'Public Service Commission, West Bengal',
    vacancies: '5,000+ Vacancies',
    qualification: 'Madhyamik Pass',
    lastDateText: 'Last Date: 20 Dec 2026',
  ),
);

// Export PNG bytes and hand to share_plus:
final pngBytes = await controller.capturePng();
```
