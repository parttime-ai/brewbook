# BrewBook

A Flutter application for coffee tasting sessions, built with precision to match the HTML designs from Figma.

## Project Structure

```
lib/
  core/
    constants/     # App-wide constants
    theme/        # Design system and theme (app_theme.dart)
    utils/        # Utility functions
    widgets/      # Reusable UI components
  features/
    auth/         # Authentication feature
    home/         # Home page feature
    session/      # Session management feature
    tasting/      # Coffee tasting feature
  l10n/          # Localization files
  main.dart      # App entry point
```

## Design System

All design tokens are extracted from HTML files in `concept/` folder and centralized in `lib/theme/app_theme.dart`.

### Colors
- **Primary**: `#6B4F3A` (Coffee brown)
- **Secondary**: `#C9A27A` (Light copper)
- **Accent**: `#C65D3E` (Reddish-brown)
- **Background**: `#F6F2EC` (Beige)
- **Card**: `#FFFFFF` (White)

### Typography
- **Sans**: Nunito (weights: 300, 400, 500, 600, 700, 800)
- **Serif**: Cormorant Garamond (for headings)
- **Mono**: JetBrains Mono (for codes)

### Spacing & Radius
- Border radius: `12px`
- Consistent spacing scale (4, 8, 16, 24, 32, 48)

## Architecture

Follows clean architecture pattern as defined in `architecture/brewbook_architecture.mermaid`:
- **Domain Layer**: Entities, repositories (interfaces), use cases
- **Data Layer**: Models, data sources, repository implementations
- **Presentation Layer**: BLoC, pages, widgets

## Navigation

Navigation flow is defined in `architecture/navigation.md`. Implemented using `go_router`.

### Key Screens
1. **Landing Page** (`landing_page.html`) - Splash screen
2. **Start Page** (`start_page.html`) - Authentication entry
3. **Registration** (`registration.html`) - Sign up
4. **Login** (`registered.html`) - Sign in
5. **Home** (`home_page.html`) - Main hub
6. **Create Session** (`create_session.html`) - Session setup
7. **Coffee Tasting** (`coffee_tasting.html`) - Tasting interface
8. **Results** (`tasting_result.html`) - Session results

## Getting Started

1. Install Flutter dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

## Development Guidelines

- Always reference HTML files in `concept/` as source of truth
- Extract design tokens to `app_theme.dart`
- Use reusable components from `core/widgets/`
- Follow navigation flow in `navigation.md`
- Implement architecture as per Mermaid diagram

## References

- **UI Designs**: `concept/*.html`
- **Architecture**: `architecture/brewbook_architecture.mermaid`
- **Navigation**: `architecture/navigation.md`
- **Icons**: `icons/`

