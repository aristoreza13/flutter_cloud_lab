# Cloud Lab

A Flutter Material 3 dashboard for lab balances, recent activity, and appearance settings.

## Features

- Welcome dashboard with statistics cards and recent transactions
- Activity list with income, expense, and pending filters
- Bottom navigation for Home, Activity, and Settings
- Light, dark, and system theme support
- Responsive layout for compact and wide screens

## Architecture

The app uses a lightweight clean architecture:

- `domain` holds entities, repository contracts, and use cases
- `data` provides the local sample data source and repository implementation
- `presentation` contains screens, reusable widgets, and controllers

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter analyze
flutter test
```
