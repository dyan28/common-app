import 'package:common_app/constants/app_common_style.dart';
import 'package:common_app/features/messages/components/input_message_form.dart';
import 'package:common_app/features/messages/components/message_content.dart';
import 'package:common_app/features/messages/controllers/message_controller.dart';
import 'package:common_app/features/photo_picker/photo_picker_controller.dart';
import 'package:common_app/features/photo_picker/ui/select_picture_view.dart';
import 'package:common_app/generated/assets.gen.dart';
import 'package:common_app/models/message.dart';
import 'package:common_app/models/message_item.dart';
import 'package:common_app/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';

class MessagePage extends ConsumerStatefulWidget {
  const MessagePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MessagePageState();
}

class _MessagePageState extends ConsumerState<MessagePage> {
  late ScrollController listScrollController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    listScrollController = ScrollController();
  }

  void _onScrollToBottom() {
    if (listScrollController.hasClients) {
      listScrollController.animateTo(
        0.0,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
    listScrollController
      ..removeListener
      ..dispose();
  }

  String? previousSender;

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(this.context)?.settings.arguments as MessageItem?;

    final notifier = ref.read(messageControllerProvider.notifier);
    final state = ref.watch(messageControllerProvider);
    final photoState = ref.watch(photoPickerControllerProvider);
    final photoController = ref.read(photoPickerControllerProvider.notifier);
    final formatter = DateFormat('EEEE dd, yyyy');
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Transform.translate(
          offset: const Offset(-16, 0),
          child: Row(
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
                    args?.avatarUrl ?? '',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.error,
                      );
                    },
                  ),
                ),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    args?.senderName ?? '',
                    style: AppCommonStyle.bodyMedium,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        Assets.icons.icOnline.path,
                        package: 'common_app',
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Đang hoạt động',
                        style: AppCommonStyle.bodyRegular.copyWith(
                          color: AppCommonStyle.back70,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          SvgPicture.asset(
            Assets.icons.icPhone.path,
            width: 24,
            height: 24,
            package: 'common_app',
            colorFilter: ColorFilter.mode(
              Color(0xff414141),
              BlendMode.srcIn,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SvgPicture.asset(
              Assets.icons.icSearch.path,
              width: 24,
              height: 24,
              package: 'common_app',
              colorFilter: ColorFilter.mode(
                Color(0xff414141),
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: SizedBox(
              width: context.screenWidth,
              child: GroupedListView<Message, String>(
                controller: listScrollController,
                elements: state.messages,
                shrinkWrap: true,
                reverse: true,
                physics: AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(bottom: kTextTabBarHeight),
                groupBy: (item) =>
                    _convertStringToDateTime(item.timestamp ?? '').toString(),
                groupSeparatorBuilder: (String groupByValue) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    formatter.format(
                      DateTime.parse(groupByValue),
                    ),
                    style: AppCommonStyle.bodyRegular
                        .copyWith(color: AppCommonStyle.back40),
                    textAlign: TextAlign.center,
                  ),
                ),
                indexedItemBuilder: (context, Message message, int index) {
                  final showAvatar = message.senderId != previousSender;
                  previousSender = message.senderId;
                  return MessageContent(
                    showAvatar: showAvatar,
                    isOwn: message.senderId == '1',
                    message: message,
                  );
                },
                itemComparator: (item1, item2) =>
                    _convertStringToDateTime(item2.timestamp ?? '').compareTo(
                  _convertStringToDateTime(item1.timestamp ?? ''),
                ),
                order: GroupedListOrder.DESC, // optional
                // optional
              ),
            ),
          ),
          InputMessageForm(
            inputType: photoState.entitiesSelected.isEmpty
                ? InputMessageFormType.text
                : InputMessageFormType.image,
            number: photoState.entitiesSelected.length,
            onCloseGalleryPhoto: photoController.onCloseGalleryPhoto,
            onAttachmentClicked: () {},
            onPhotoClicked: () async {
              await photoController.requestAssets();
            },
            onVoiceClicked: () {},
            onSendMessage: (text, messageType) async {
              await notifier.onSendMessage(
                text: text ?? '',
                messageType: messageType,
                assetEntity: photoState.entitiesSelected,
              );
              _onScrollToBottom();
            },
          ),
          if (photoState.showGalleryPhoto) SelectPictureView(),
        ],
      ),
    );
  }

  DateTime _convertStringToDateTime(String time) {
    final format = DateFormat('yyyy-MM-dd');
    return format.parse(time);
  }
}
