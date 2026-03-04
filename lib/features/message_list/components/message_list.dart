import 'package:chat_module/features/message_list/components/message_item_view.dart';
import 'package:chat_module/features/messages/views/message_page.dart';
import 'package:chat_module/models/message_item.dart';
import 'package:flutter/material.dart';

class MessageList extends StatelessWidget {
  const MessageList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: dummyMessageItemList.length,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      shrinkWrap: true,
      itemBuilder: (
        context,
        index,
      ) {
        return GestureDetector(
          onTap: () {
           
            Navigator.of(context, rootNavigator: true).push(MaterialPageRoute(
              builder: (ctx) => MessagePage(),
              settings: RouteSettings(
                arguments: dummyMessageItemList[index],
              ),
            ));
          },
          child: MessageItemView(
            unReadMessage: index < 1 ? 2 : 0,
            messageItem: dummyMessageItemList[index],
          ),
        );
      },
    );
  }
}
