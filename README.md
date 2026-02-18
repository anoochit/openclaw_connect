# OpenClaw Connect

OpenClaw Connect is a modern, responsive Flutter application that provides a seamless chat interface for the **OpenClaw** AI API. It supports real-time streaming responses via Server-Sent Events (SSE) and renders rich content using Markdown.

![OpenClaw Connect Screenshot](screenshots/screenshot01.png)

## Features

- **Real-time Streaming**: Enjoy fast, incremental responses just like modern AI interfaces.
- **Rich Markdown Support**: Full support for code blocks, tables, lists, and more.
- **Material 3 Design**: Clean, modern UI with a focus on usability.
- **Context-Aware Chat**: Automatically maintains conversation history for coherent interactions.
- **Cross-Platform**: Built with Flutter to run on Android, iOS, Web, and Desktop.

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.11.0 or higher)
- [Dart SDK](https://dart.dev/get-started)
- An active OpenClaw server instance.

### Installation

1.  Clone the repository:
    ```bash
    git clone https://github.com/your-repo/openclaw_connect.git
    cd openclaw_connect
    ```

2.  Install dependencies:
    ```bash
    flutter pub get
    ```

3.  Configure your API settings in `lib/config.dart`:
    ```dart
    const openClawEndpoint = 'http://YOUR_API_IP:18789/v1/chat/completions';
    const openClawAuthToken = 'YOUR_SECRET_TOKEN';
    ```

4.  Run the application:
    ```bash
    flutter run
    ```

## Development

- **Run Tests**: `flutter test`
- **Linting**: `flutter analyze`
- **Format Code**: `dart format .`

## OpenClaw API Integration

The app communicates with the OpenClaw completion service using standard POST requests with SSE streaming.

### Example Request (CLI)
```bash
curl -N http://127.0.0.1:18789/v1/chat/completions \
  -H 'Authorization: Bearer YOUR_TOKEN' \
  -H 'Content-Type: application/json' \
  -H 'x-openclaw-agent-id: main' \
  -d '{
    "model": "openclaw",
    "stream": true,
    "messages": [{"role":"user","content":"hi"}]
  }'
```

### Example Response Stream
```text
data: {"id":"...","object":"chat.completion.chunk","choices":[{"delta":{"content":"Hello!"}}]}
data: [DONE]
```

## License

Distributed under the MIT License. See `LICENSE` for more information.
