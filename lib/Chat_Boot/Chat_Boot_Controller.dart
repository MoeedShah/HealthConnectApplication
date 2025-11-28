import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../Util/app_const.dart';
import 'Chat_boot_Model.dart';

class ChatBootController extends GetxController {
  var aiChatList = <ChatBootOpenApi>[].obs;
  final TextEditingController textController = TextEditingController();

  Future<void> chatBootOpenAi({
    required String text,
  }) async {
    AppConst.showProgress();

    try {
      final response = await postMethod(
        url: ApiUrl.openApiChatBoot,
        body: {"text": text},
      );

      AppConst.hideProgress();
/////
      if (response == null) return;

      // Add user message
      aiChatList.add(ChatBootOpenApi(text: text, isMe: true));

      // Parse and add AI response
      final chatResponse = chatBootOpenApiFromJson(response.body);
      aiChatList.add(chatResponse);

      textController.clear();
      update();
    } catch (e) {
      AppConst.hideProgress();
      showWhiteSnackbar("Error", e.toString());
    }
  }

  Future<http.Response?> postMethod({
    required String url,
    required Map<String, String> body,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        return response;
      } else {
        print("Error ${response.statusCode}: ${response.body}");
        return null;
      }
    } catch (e) {
      print("Post error: $e");
      return null;
    }
  }
}

class ApiUrl {
  static const String baseUrl = 'https://titanspet.pk';
  static const String apiPFX = '/api';

  /// ChatBoot Openapi Pages URL
  static const String openApiChatBoot = '$baseUrl$apiPFX/general-chat';
}
