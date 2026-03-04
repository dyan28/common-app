import 'package:chat_module/constants/app_common_style.dart';
import 'package:chat_module/models/message_item.dart';
import 'package:chat_module/utils/extensions.dart';
import 'package:flutter/material.dart';

class MessageItemView extends StatelessWidget {
  const MessageItemView({
    super.key,
    this.unReadMessage = 0,
   
    required this.messageItem,
  });
  final MessageItem messageItem;
  final int unReadMessage;
  

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green[200],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(44 / 2),
                  child: Image.network(
                    messageItem.avatarUrl ?? '',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      // Xử lý lỗi tải hình ảnh
                      return Icon(Icons.error); // Hoặc một placeholder khác
                    },
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints(
                                maxWidth: context.screenWidth * 0.58),
                            child: Text(
                              '${messageItem.senderName}',
                              maxLines: 1,
                              style: AppCommonStyle.bodyMedium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: 12),
                          if (unReadMessage > 0)
                            CircleAvatar(
                              radius: 8,
                              backgroundColor: Colors.green,
                              child: Text(
                                '2',
                                style: TextStyle(fontSize: 10),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  ConstrainedBox(
                    constraints:
                        BoxConstraints(maxWidth: context.screenWidth * 0.62),
                    child: Text(
                      '${messageItem.lastMessage}',
                      style: AppCommonStyle.bodyRegular,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text(
            '29 mar',
            style: AppCommonStyle.bodyRegular,
          ),
        ],
      ),
    );
  }
}
