import 'package:chat_module/constants/app_common_style.dart';
import 'package:chat_module/generated/assets.gen.dart';
import 'package:chat_module/models/message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum InputMessageFormType { text, image }

class InputMessageForm extends StatefulWidget {
  const InputMessageForm({
    super.key,
    this.number,
    this.inputType = InputMessageFormType.text,
    this.onCloseGalleryPhoto,
    required this.onSendMessage,
    required this.onAttachmentClicked,
    required this.onPhotoClicked,
    required this.onVoiceClicked,
  });
  final int? number;
  final Function(
    String? text,
    MessageType? messageType,
  ) onSendMessage;
  final void Function() onAttachmentClicked;
  final void Function() onPhotoClicked;
  final void Function() onVoiceClicked;
  final void Function()? onCloseGalleryPhoto;
  final InputMessageFormType inputType;

  @override
  State<InputMessageForm> createState() => _InputMessageFormState();
}

class _InputMessageFormState extends State<InputMessageForm> {
  final TextEditingController messageController = TextEditingController();

  @override
  void dispose() {
    messageController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.inputType == InputMessageFormType.image) {
      final count =
          (widget.number ?? 0) < 10 ? '0${widget.number}' : '${widget.number}';
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24)
            .copyWith(bottom: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: widget.onCloseGalleryPhoto,
                  iconSize: 20,
                  icon: Icon(Icons.arrow_back_ios),
                ),
                Text(
                  'Đã chọn: $count',
                  style: AppCommonStyle.bodyRegular,
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                widget.onSendMessage(null, MessageType.image);
              },
              child: SvgPicture.asset(
                Assets.icons.icSend.path,
                package: 'chat_module',
              ),
            )
          ],
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24)
          .copyWith(bottom: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            Assets.icons.icAttachment.path,
            height: 24,
            width: 24,
            package: 'chat_module',
          ),
          SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              widget.onPhotoClicked();
            },
            child: SvgPicture.asset(
              Assets.icons.icImage.path,
              height: 24,
              width: 24,
              package: 'chat_module',
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: TextFormField(
              controller: messageController,
              decoration: InputDecoration(
                hintText: 'Nhập tin nhắn',
                hintStyle: AppCommonStyle.bodyRegular.copyWith(
                  color: AppCommonStyle.back50,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xffD0D0D0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xffD0D0D0)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xffD0D0D0)),
                ),
                prefixIcon: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
                          .copyWith(right: 8),
                  child: SvgPicture.asset(
                    Assets.icons.icSmile.path,
                    package: 'chat_module',
                  ),
                ),
                suffixIcon: GestureDetector(
                  onTap: () {
                    if (messageController.text.isNotEmpty) {
                      widget.onSendMessage(
                        messageController.text,
                        MessageType.text,
                      );
                      messageController.clear();
                    }
                  },
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: SvgPicture.asset(
                      Assets.icons.icSend.path,
                      package: 'chat_module',
                    ),
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
          SizedBox(width: 8),
          Container(
            height: 40,
            width: 40,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Color(0xff4CBA5B),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              Assets.icons.icVoice.path,
              package: 'chat_module',
              colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
          )
        ],
      ),
    );
  }
}
