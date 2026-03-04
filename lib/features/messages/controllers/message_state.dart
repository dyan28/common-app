import 'package:chat_module/models/message.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'message_state.freezed.dart';

@freezed
class MessageState with _$MessageState {
  const factory MessageState({
    String? name,
    @Default(<Message>[]) List<Message> messages,
  }) = _MessageState;
}
