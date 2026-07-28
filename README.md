# Movie Booking & Trailer App

A modern, features-rich Flutter application for browsing upcoming movies, viewing trailers, searching, selecting tickets, and viewing seat mappings. Powered by the TMDB API.

---

## Key Features

- **Movie Listing**: Grid and list views of currently upcoming movies.
- **Detailed Movie Views**: Visual presentation of movie details, genres, duration, release dates, and backdrops.
- **YouTube Trailer Playback**: Smooth, interactive video trailer playback integrated directly inside the app.
- **Seat Mapping**: High-fidelity custom seat selection screen for choosing seats in a theater.
- **Ticket Selection**: Intuitive interface for choosing different ticket types.
- **Smart Search**: Real-time filtering and search capability across movies using TMDB.

---

## Getting Started & Secret Configuration

To prevent sensitive API credentials from being committed to source control, this project uses compile-time environment variables loaded via `--dart-define-from-file`.

### Prerequisite Setup

1. Copy the template secrets file to create your own configuration file:
   ```bash
   cp secrets.json.example secrets.json
   ```
2. Open `secrets.json` and replace the placeholder values with your actual TMDB credentials:
   ```json
   {
     "TMDB_API_KEY": "YOUR_TMDB_API_KEY_HERE",
     "TMDB_ACCESS_TOKEN": "YOUR_TMDB_ACCESS_TOKEN_HERE"
   }
   ```
   *Note: `secrets.json` is ignored by Git and will never be committed.*

### Running the App

#### Via VS Code (Recommended)
Launch configurations are already set up for you. Simply open the project in VS Code, go to the **Run and Debug** view, and select:
- **`movie_app (Debug)`** (or press F5)

#### Via CLI
Run the application by passing the configuration file explicitly:
```bash
flutter run --dart-define-from-file=secrets.json
```

#### Building the App (Release/Production)
To build the Android APK or iOS App Bundle with the configuration:
```bash
# Android
flutter build apk --dart-define-from-file=secrets.json

# iOS
flutter build ipa --dart-define-from-file=secrets.json
```
