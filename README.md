<div align="center">

# NewsCloud

**A Flutter app for reading top US headlines by category.**

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

[![CI](https://github.com/nada-elasasy/NewsApp/actions/workflows/ci.yml/badge.svg)](https://github.com/nada-elasasy/NewsApp/actions/workflows/ci.yml)

<img src="screenshots/home.png" width="220" alt="Home" />
<img src="screenshots/business.png" width="220" alt="Business" />
<img src="screenshots/entertainment.png" width="220" alt="Entertainment" />

</div>

## Features

| | Feature | Details |
| --- | --- | --- |
| 🗂️ | **Categories** | Business, entertainment, general, health, science, sports and technology. |
| 📰 | **Headlines** | Image, title and description for each article. |
| 🔗 | **Full article** | Tap a story to open it in the browser. |
| 🔄 | **Pull to refresh** | Reload the latest headlines. |
| ⚠️ | **Clear states** | Loading, empty and error views with retry. |

## Tech stack

Flutter, Dart, Dio, url_launcher, [NewsAPI](https://newsapi.org)

## Project structure

```
lib/
├── model/      # Data models
├── services/   # API calls
├── views/      # Screens
├── widgets/    # Reusable widgets
└── main.dart
```

## Getting started

1. Get a free API key from [newsapi.org](https://newsapi.org).
2. Create `env.json` in the project root:

```json
{ "NEWS_API_KEY": "your_key_here" }
```

3. Run:

```bash
git clone https://github.com/nada-elasasy/NewsApp.git
cd NewsApp
flutter pub get
flutter run --dart-define-from-file=env.json
```

## Author

**Nada Mohamed El-Asasy**

- GitHub: [nada-elasasy](https://github.com/nada-elasasy)
- LinkedIn: [Nada Mohamed](https://www.linkedin.com/in/nada-mohammed-174917388)
