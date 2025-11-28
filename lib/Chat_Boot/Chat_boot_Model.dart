import 'dart:convert';

ChatBootOpenApi chatBootOpenApiFromJson(String str) =>
    ChatBootOpenApi.fromJson(json.decode(str));

String chatBootOpenApiToJson(ChatBootOpenApi data) =>
    json.encode(data.toJson());

class ChatBootOpenApi {
  String? text;
  bool? isMe;

  ChatBootOpenApi({
    this.text,
    this.isMe = false,
  });

  factory ChatBootOpenApi.fromJson(Map<String, dynamic> json) =>
      ChatBootOpenApi(
        text: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "data": text,
      };
}
