# Pinterest Clone

A Flutter application that replicates the core functionality and design of Pinterest, using the Pixabay API for content.

## Overview

This project demonstrates a production-quality Flutter architecture using Riverpod for state management and Dio for networking. It features a masonry grid layout, infinite scrolling, and a dark theme UI matching provided Figma designs.

## Implemented Features

*   **Bottom Navigation**: Custom navigation bar with 4 tabs (Home, Boards, Messages, Profile) and a central floating action button.
*   **Explore & For You Feed**: Dual-tab home screen displaying a 2-column masonry grid of images from Pixabay.
*   **Infinite Scrolling**: Automatically loads more content when the user scrolls near the bottom of the feed.
*   **Boards Screen**: Displays a grid of board cards with multi-image collages and metadata.
*   **Board Detail**: A detailed view of a board with collaborators, sub-board categories, and a pin grid.
*   **Pin Detail**: Full-screen view of a pin with a hero transition, sponsor information, action buttons, and related pins.
*   **UI/UX**: Custom styling, dark mode (`#0F0F0F`), skeleton loading states, and custom icons.

## Tech Stack

*   **Framework**: Flutter (Dart 3)
*   **State Management**: Riverpod (v2) - using `StateNotifier`
*   **Networking**: Dio with interceptors
*   **API**: Pixabay API
*   **Layout**: `flutter_staggered_grid_view` (Masonry)
*   **Image Caching**: `cached_network_image`

## Architecture

The project follows a clean, layered architecture:

```
lib/
├── core/           # Shared resources (constants, network config)
├── data/           # Data layer (API, models, repositories)
└── features/       # Feature-based organization (feed, boards, etc.)
    ├── domain/     # State management and business logic
    └── presentation/ # UI widgets and screens
```

### Key Decisions

*   **State Management**: Riverpod was chosen for its testability and compile-time safety. `StateNotifier` manages the feed state (pagination, loading, data).
*   **Pagination**: The `FeedNotifier` handles pagination logic, ensuring no duplicate requests and managing the `page` index.
*   **Design Tokens**: All colors, sizes, and text styles are centralized in `lib/core/constants/styles.dart` to ensure consistency.

## Setup & Running

1.  **Get a Pixabay API Key**: Sign up at [Pixabay](https://pixabay.com/api/docs/) to get your free API key.

2.  **Run the App**:
    Inject the API key using `--dart-define`:

    ```bash
    flutter run --dart-define=PIXABAY_API_KEY=YOUR_ACTUAL_API_KEY
    ```

    *Note: Replace `YOUR_ACTUAL_API_KEY` with your key.*

## Design Implementation

*   The app uses a custom icon font (`AppIcons`) to match the Figma designs exactly.
*   The UI is strictly Dark Mode.
*   Components like the "Masonry Grid" and "Board Cards" are built to pixel-perfect specifications relative to the provided mockups.

## Limitations

*   **Search & Filters**: The search bar and filter chips in the Boards screen are UI-only.
*   **User Actions**: Like, Save, and Share buttons are visual only and do not persist state to a backend.
*   **Sub-boards**: The sub-boards in the Board Detail screen are mock data.

## Future Improvements

*   Implement actual search functionality against the Pixabay API.
*   Add local storage (Hive/SQLite) to save "pinned" images.
*   Add unit and widget tests for critical flows.
*   Implement a real authentication flow.
