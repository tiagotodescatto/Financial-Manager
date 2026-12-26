<div align="center">

# Financial Advisor

**Enter your monthly net salary and get a budget plan based on the 50/30/20 rule.**

<img width="1920" height="1080" alt="Captura de tela 2026-12-26 173455" src="https://github.com/user-attachments/assets/2d226b96-f5c6-4b94-80b9-e839a3d11aba" />

[Report a bug](https://github.com/tiagotodescatto/financial-manager/issues)

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/platform-web-informational)

</div>

---

## What it does

1. **You enter** your monthly net salary, the amount that reaches your account after deductions.
2. **The app splits it** into six categories, with the amount and percentage for each one.
3. **You see the reasoning** behind every category, so the numbers are not a black box.

| Category | Share | Why |
|---|---|---|
| Rent | 27% | Planners usually cap housing at 30% of income |
| Food | 12% | Groceries and everyday meals |
| Other essentials | 11% | Transport, health, bills |
| Leisure | 30% | Wants: dining out, travel, subscriptions |
| Investments | 15% | Long-term growth |
| Emergency fund | 5% | Builds toward 3 to 6 months of expenses |

The split follows the **50/30/20 rule**, popularized by Senator Elizabeth Warren: 50% for needs, 30% for wants, and 20% for savings.

## Features

- Two-screen flow with a smooth animated transition
- Proportional bar showing how the income is divided
- Dark theme with Google Fonts (Inter)

## Built with

- [Flutter](https://flutter.dev) for the interface
- [google_fonts](https://pub.dev/packages/google_fonts) for typography
- [simple_icons](https://pub.dev/packages/simple_icons) for the GitHub logo
- [url_launcher](https://pub.dev/packages/url_launcher) to open external links

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.

```bash
git clone https://github.com/tiagotodescatto/financial-manager.git
cd financial-manager
flutter pub get
flutter run -d chrome
```

To build the web version:

```bash
flutter build web --release --base-href "/financial-manager/"
```

## Changing the percentages

All allocations live in one list, `kAllocations`, in `lib/main.dart`. Change a `percent` value and the interface updates. Keep the total at 100%, or the bar will not fill the full width.

## Disclaimer

This app gives general guidelines based on widely used budgeting rules. It is not personalized financial advice. High debt, variable income, or rent above the recommended range call for a plan made with a qualified professional.

## AI disclosure

AI tools helped with explanations only. The product decisions, the allocation rules, and the final code were written, reviewed and adapted by the author.
