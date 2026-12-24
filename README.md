# News App 📰

A Flutter news app that shows the top US headlines by category, fetched from NewsAPI.

## Features 🚀
- 🗂️ Browse news by category: business, entertainment, general, health, science, sports and technology
- 📰 News cards with image, title and description
- ⏳ Loading indicator while articles are loading
- ⚠️ Error message with a Retry button when a request fails
- 🔐 API key kept out of the code and read from a local file

## Screenshots 📸
<img src="screenshots/home.png" width="250"> <img src="screenshots/business.png" width="250"> <img src="screenshots/sports.png" width="250">

## Built With 🛠️
- Flutter & Dart
- Dio (HTTP requests)
- NewsAPI

## Getting Started 💻
1. Get a free API key from [newsapi.org](https://newsapi.org).
2. Create a file named env.json in the project root:
JSON
{ "NEWS_API_KEY": "your_key_here" }
3. Install and run:
Shell
git clone https://github.com/nada-elasasy/NewsApp
cd NewsApp
flutter pub get
flutter run —dart-define-from-file=env.json

<<<<<<< HEAD
## Author ✍️
Nada Mohamed El-Asasy
- GitHub: [nada-elasasy](https://github.com/nada-elasasy)
- LinkedIn: [Nada Mohamed](https://www.linkedin.com/in/nada-mohammed-174917388)
=======
>>>>>>> d200a5c216968ae92ca6bebf9aebc972df986fa0
