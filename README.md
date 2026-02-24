
# 🏏 crickbuzz

<p align="center">
  <img src="assets/images/c1.png" width="400"/>
</p>

A Flutter-based cricket application.

---

## 📌 About the Project

**crickbuzz** is a Flutter app built with a modular architecture. It is designed to show cricket data like matches, series, and details in a clean and scalable way.

---

## 🛠️ Project Structure

```
lib/
│
├── app/
│   ├── model/                # Data models
│   │
│   ├── modules/              # Feature-based modules
│   │   ├── home_screen/      # Home UI
│   │   ├── matchdetail/      # Match detail screen
│   │   ├── seriesmatch/      # Series & matches
│   │   └── splash/           # Splash screen
│   │
│   ├── routes/               # Navigation routes
│
├── main.dart                 # App entry point
```

---

## 📁 Assets Structure

```
assets/
└── images/
    ├── c1.png
    ├── c3.png
    ├── home.png
    ├── match.png
    └── score.png
```

---

## 📸 Screenshots

<p align="center">
  <img src="assets/images/home.png" width="250"/>
  <img src="assets/images/match.png" width="250"/>
  <img src="assets/images/score.png" width="250"/>
</p>

---

## 🚀 Features

- 🏏 Cricket Match Listings  
- 📊 Match Details Screen  
- 📅 Series-wise Matches  
- ⚡ Splash Screen  
- 🔁 Clean Navigation (Routes System)  

---

## ▶️ How to Run

1. Install Flutter  

2. Clone project:
```
git clone <https://github.com/dhruvin1112/crickbuzz.git>
```

3. Open folder:
```
cd crickbuzz
```

4. Install dependencies:
```
flutter pub get
```

5. Run app:
```
flutter run
```

---

## ⚙️ Assets Setup

Add this in **pubspec.yaml**:

```yaml
flutter:
  assets:
    - assets/images/
```

Then run:
```
flutter pub get
```

---

## 🤝 Contributing

- Fork repo  
- Create branch  
- Commit changes  
- Push  
- Create PR  

---

## 📄 License

This project is licensed under the MIT License.
