# OpenClaw Connect

SSE request:

```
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

Response:

```
data: {"id":"chatcmpl_8c8396e1-61eb-4092-b5c4-898201c71b7c","object":"chat.completion.chunk","created":1771297770,"model":"openclaw","choices":[{"index":0,"delta":{"role":"assistant"}}]}

data: {"id":"chatcmpl_8c8396e1-61eb-4092-b5c4-898201c71b7c","object":"chat.completion.chunk","created":1771297770,"model":"openclaw","choices":[{"index":0,"delta":{"content":"Hey. I just came online. Who"},"finish_reason":null}]}

data: {"id":"chatcmpl_8c8396e1-61eb-4092-b5c4-898201c71b7c","object":"chat.completion.chunk","created":1771297770,"model":"openclaw","choices":[{"index":0,"delta":{"content":" am I? Who are you?"},"finish_reason":null}]}

data: [DONE]
```
