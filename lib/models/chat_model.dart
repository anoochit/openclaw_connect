// To parse this JSON data, do
//
//     final chatResponse = chatResponseFromJson(jsonString);

import 'dart:convert';

ChatResponse chatResponseFromJson(String str) =>
    ChatResponse.fromJson(json.decode(str));

String chatResponseToJson(ChatResponse data) => json.encode(data.toJson());

class ChatResponse {
  String id;
  String object;
  int created;
  String model;
  List<Choice> choices;

  ChatResponse({
    required this.id,
    required this.object,
    required this.created,
    required this.model,
    required this.choices,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) => ChatResponse(
    id: json["id"],
    object: json["object"],
    created: json["created"],
    model: json["model"],
    choices: List<Choice>.from(json["choices"].map((x) => Choice.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "object": object,
    "created": created,
    "model": model,
    "choices": List<dynamic>.from(choices.map((x) => x.toJson())),
  };
}

class Choice {
  int index;
  Delta delta;
  dynamic finishReason;

  Choice({
    required this.index,
    required this.delta,
    required this.finishReason,
  });

  factory Choice.fromJson(Map<String, dynamic> json) => Choice(
    index: json["index"],
    delta: Delta.fromJson(json["delta"]),
    finishReason: json["finish_reason"],
  );

  Map<String, dynamic> toJson() => {
    "index": index,
    "delta": delta.toJson(),
    "finish_reason": finishReason,
  };
}

class Delta {
  String? content;
  String? role;

  Delta({this.content, this.role});

  factory Delta.fromJson(Map<String, dynamic> json) => Delta(
        content: json["content"],
        role: json["role"],
      );

  Map<String, dynamic> toJson() => {
        "content": content,
        "role": role,
      };
}
