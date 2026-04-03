# AI News Web

Flutter web client for the private `ai-news-system` repository.

## Current Scope

- article feed
- article detail page
- grounded `/ask` panel
- local feedback draft chips

## Local Run

```bash
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

## Build

```bash
flutter build web --dart-define=API_BASE_URL=http://localhost:8000
```
