# OpenClaw Connect - Project Context

This project is a Flutter application designed to interact with the **OpenClaw** AI service, which provides an OpenAI-compatible chat completion API.

## Project Overview

*   **Purpose:** A chat client for the OpenClaw AI agent.
*   **Technologies:** 
    *   **Flutter/Dart:** Core framework.
    *   **http:** For making network requests.
    *   **markdown_widget:** To render AI-generated markdown content.
*   **Architecture:**
    *   `lib/models/`: Data models for API responses (e.g., `ChatResponse`).
    *   `lib/services/`: API interaction logic (e.g., `OpenclawService`).
    *   `lib/screens/`: UI components (e.g., `ChatScreen`).
    *   `lib/config.dart`: Centralized configuration for API endpoints and tokens.

## Current Development State

*   **Entry Point:** `lib/main.dart` currently contains the default Flutter counter application. It needs to be updated to point to `ChatScreen`.
*   **Chat Interface:** `lib/screens/chat.dart` is currently a skeleton and requires implementation of the message list and input handling.
*   **Service Layer:** `lib/services/openclaw_service.dart` implements a basic POST request. However, the OpenClaw API supports streaming via Server-Sent Events (SSE), which is not yet fully handled in the service.

## Configuration

The application connects to the OpenClaw API using the following parameters defined in `lib/config.dart`:
*   **Endpoint:** `http://10.0.2.2:18789/v1/chat/completions` (Note: `10.0.2.2` is used for accessing localhost from an Android emulator).
*   **Auth Token:** Managed in `lib/config.dart`.

## Building and Running

### Prerequisites
*   Flutter SDK (^3.11.0)
*   An active OpenClaw backend running at the configured endpoint.

### Commands
*   **Run App:** `flutter run`
*   **Build:** `flutter build <platform>`
*   **Test:** `flutter test`
*   **Analyze:** `flutter analyze`

## Development Conventions

*   **Linting:** Follows `package:flutter_lints/flutter.yaml`.
*   **API Interaction:** Uses the `http` package. Future improvements should consider a dedicated SSE client or `dart:io` `HttpClient` for better streaming support.
*   **State Management:** Currently uses standard `StatefulWidget` logic. As complexity grows, consider a more robust state management solution if required.
