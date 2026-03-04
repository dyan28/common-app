import 'package:chat_module/features/messages/controllers/message_state.dart';
import 'package:chat_module/features/photo_picker/photo_picker_controller.dart';
import 'package:chat_module/models/message.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'message_controller.g.dart';

@Riverpod(keepAlive: true)
class MessageController extends _$MessageController {
  @override
  MessageState build() {
    return MessageState(messages: dummyMessageList);
  }

  Future<void> onSendMessage({
    String? text,
    MessageType? messageType,
    List<AssetEntity>? assetEntity,
  }) async {
    switch (messageType) {
      case MessageType.text:
        final newMessage = Message(
          id: DateTime.now().toIso8601String(),
          text: text,
          senderId: '1',
          timestamp: DateTime.now().toIso8601String(),
          messageType: MessageType.text,
        );
        state = state.copyWith(messages: [...state.messages, newMessage]);
        break;
      case MessageType.image:
        await _onSendPhone(assetEntity);
        break;

      default:
    }
  }

  Future<void> _onSendPhone(List<AssetEntity>? entities) async {
    final listFile = <XFile>[];
    if ((entities ?? []).isEmpty) {
      return;
    }

    for (var entity in entities!) {
      final file = await entity.file;

      if (file != null) {
        listFile.add(XFile(file.path)); 
      }
    }
    final newMessage = Message(
      id: DateTime.now().toIso8601String(),
      senderId: '1',
      timestamp: DateTime.now().toIso8601String(),
      messageType: MessageType.image,
      file: listFile,
    );
    state = state.copyWith(messages: [...state.messages, newMessage]);
    ref.read(photoPickerControllerProvider.notifier).onCloseGalleryPhoto();
  }
}
