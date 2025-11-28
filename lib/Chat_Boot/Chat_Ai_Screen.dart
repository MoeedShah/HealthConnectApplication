import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Util/app_const.dart';
import '../Util/hash_at_links_detector.dart';
import 'Chat_Boot_Controller.dart';

class ChatAiScreen extends StatefulWidget {
  const ChatAiScreen({super.key});

  @override
  _ChatAiScreenState createState() => _ChatAiScreenState();
}

class _ChatAiScreenState extends State<ChatAiScreen> {
  @override
  void initState() {
    Get.put(ChatBootController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<ChatBootController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(ImageRes.AiChatBoot),
              radius: 25,
            ),
            SizedBox(width: 8),
            Text(
              'Chat.Ai',
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Welcome to Medical Ai ChatBoot. You can ask any questions.',
                  style: TextStyle(
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.start,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                child: GetBuilder<ChatBootController>(
                  builder: (chatObj) {
                    return ListView.builder(
                      reverse: true, // Reverse the list view order
                      itemCount: chatObj.aiChatList.length,
                      itemBuilder: (context, index) {
                        final message = chatObj.aiChatList.reversed
                            .toList()[index]; // Reverse message order
                        bool isMe = '${message.isMe}' == 'true';
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            alignment: isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            padding: EdgeInsets.only(
                              left: isMe ? 50.0 : 0.0,
                              right: isMe ? 0.0 : 50.0,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!isMe)
                                  const CircleAvatar(
                                    backgroundImage:
                                        AssetImage(ImageRes.AiChatBoot),
                                    radius: 30,
                                  ),
                                if (!isMe)
                                  const SizedBox(
                                    width: 8,
                                  ),
                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: isMe
                                          ? Colors.grey[300]
                                          : Colors.green[100],
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: CustomSmartText(
                                      text: '${message.text}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color:
                                            isMe ? Colors.black : Colors.black,
                                      ),
                                      onUrlClicked: (url) {
                                        (url);
                                      },
                                      disableMaxLines: true,
                                      disableAt: true,
                                      disableHashTag: true,
                                    ),
                                  ),
                                ),
                                if (isMe)
                                  const SizedBox(
                                    width: 8,
                                  ),
                                if (isMe)
                                  ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: CircleAvatar(
                                          child: Icon(Icons.person)))
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                        ),
                        child: TextField(
                          controller:
                              Get.find<ChatBootController>().textController,
                          decoration: const InputDecoration(
                            hintText: "Type your message...",
                            border: InputBorder.none,
                          ),
                          onSubmitted: (_) =>
                              Get.find<ChatBootController>().chatBootOpenAi(
                            text: Get.find<ChatBootController>()
                                .textController
                                .text,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send),
                      onPressed: () {
                        Get.find<ChatBootController>().chatBootOpenAi(
                          text: Get.find<ChatBootController>()
                              .textController
                              .text,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          Obx(() {
            return Visibility(
              visible: Get.find<ChatBootController>().aiChatList.isEmpty,
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(ImageRes.AiChatBoot),
                      radius: 30,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Chat.Ai',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
