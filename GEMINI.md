# OpenClaw Connect - Project Context

## Project Overview
`openclaw_connect` is a Flutter application that provides a chat interface for the **OpenClaw** API. It allows users to interact with an AI agent using a streaming chat interface.

### Main Technologies
- **Flutter & Dart**: Cross-platform UI framework.
- **HTTP (SSE)**: Uses the `http` package to consume Server-Sent Events (SSE) for real-time response streaming.
- **Markdown**: Employs `markdown_widget` to render assistant responses with rich text formatting.
- **Material 3**: Follows modern Material Design principles.

## Architecture
- **`lib/main.dart`**: Application entry point and theme configuration.
- **`lib/config.dart`**: Contains API connection settings:
  - `openClawEndpoint`: The URL of the OpenClaw completion service (defaults to `http://10.0.2.2:18789/v1/chat/completions` for Android emulator access).
  - `openClawAuthToken`: Authentication token for the API.
- **`lib/services/openclaw_service.dart`**: Logic for communicating with the OpenClaw API, including stream handling and JSON parsing.
- **`lib/models/chat_model.dart`**: Data structures representing the OpenClaw API responses (choices, deltas, etc.).
- **`lib/screens/chat.dart`**: The primary UI, handling message history, user input, and displaying chat bubbles.

## Building and Running
To build and run the project, use the standard Flutter commands:

- **Install Dependencies**: `flutter pub get`
- **Run the App**: `flutter run`
- **Run Tests**: `flutter test`
- **Static Analysis**: `flutter analyze`

## Development Conventions
- **Code Style**: Follows `package:flutter_lints` recommendations.
- **Separation of Concerns**: Business logic is kept in `services/`, while UI logic resides in `screens/`.
- **API History**: The chat screen maintains local history and sends it with each request to the server to maintain context.
- **Async Handling**: Heavily utilizes Dart `Stream`s for processing incoming data chunks from the server.

## Key Files
- `lib/config.dart`: **IMPORTANT** - Update the endpoint and token here for different environments.
- `lib/services/openclaw_service.dart`: Core networking logic.
- `lib/screens/chat.dart`: Main UI implementation.
