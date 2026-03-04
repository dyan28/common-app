import 'package:chat_module/constants/app_common_style.dart';
import 'package:chat_module/generated/assets.gen.dart';
import 'package:chat_module/models/message.dart';
import 'package:chat_module/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class MessageContent extends StatelessWidget {
  const MessageContent({
    super.key,
    this.message,
    this.isOwn = false,
    this.showAvatar = false,
  });
  final bool isOwn;
  final Message? message;
  final bool showAvatar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      width: context.screenWidth * 0.6,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment:
            isOwn ? MainAxisAlignment.end : MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!isOwn)
            Stack(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(44 / 2),
                    child: showAvatar
                        ? Image.network(
                            'https://cdn.pixabay.com/photo/2025/02/16/10/27/ai-generated-9410559_960_720.png',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                  Icons.error); // Hoặc một placeholder khác
                            },
                          )
                        : SizedBox.shrink(),
                  ),
                ),
                if (showAvatar)
                  Positioned(
                    right: 1,
                    top: 2,
                    child: Container(
                      height: 10,
                      width: 10,
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: SvgPicture.asset(
                        Assets.icons.icOnline.path,
                        package: 'chat_module',
                      ),
                    ),
                  ),
              ],
            ),
          SizedBox(width: 16),
          if (message?.messageType == MessageType.image)
            _buildImageMessage(context, message?.file ?? []),
          if (message?.messageType != MessageType.image)
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: context.screenWidth * 0.7,
              ),
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 4),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isOwn ? AppCommonStyle.green10 : AppCommonStyle.back5,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: isOwn ? Radius.circular(24) : Radius.circular(24),
                    bottomRight: isOwn ? Radius.zero : Radius.circular(24),
                    bottomLeft: isOwn ? Radius.circular(24) : Radius.zero,
                  ),
                ),
                child: Text(
                  message?.text ?? '',
                  style: AppCommonStyle.bodyRegular.copyWith(
                    color: isOwn
                        ? AppCommonStyle.green388A43
                        : AppCommonStyle.back100,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildImageMessage(BuildContext context, List<XFile> files) {
    return SizedBox(
      width: context.screenWidth * 0.6,
      child: Column(
        children: List.generate(files.length, (index) {
          return Image.asset(files[index].path);
        }),
      ),
    );
  }
}
