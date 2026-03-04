import 'package:image_picker/image_picker.dart';

enum MessageType {
  text,
  image,
  video,
  audio,
  attachment,
}

class Message {
  Message({
    this.id,
    this.text,
    this.senderId,
    this.receiverId,
    this.timestamp,
    this.messageType,
    this.file,
  });
  final String? id;
  final String? text;
  final String? senderId;
  final String? receiverId;
  final String? timestamp;
  final List<XFile>? file;
  final MessageType? messageType;

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      text: json['text'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      timestamp: json['timestamp'],
      messageType: json['messageType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'senderId': senderId,
      'receiverId': receiverId,
      'timestamp': '',
      'messageType': messageType,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Message &&
        other.id == id &&
        other.text == text &&
        other.senderId == senderId &&
        other.receiverId == receiverId &&
        other.timestamp == timestamp &&
        other.messageType == messageType;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        text.hashCode ^
        senderId.hashCode ^
        receiverId.hashCode ^
        timestamp.hashCode ^
        messageType.hashCode;
  }
}

final dummyMessageList = [
  Message(
    id: '1',
    text: 'Hello',
    senderId: '1',
    receiverId: '2',
    timestamp: '2021-09-01 12:00:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '2',
    text: 'Hi',
    senderId: '2',
    receiverId: '1',
    timestamp: '2021-09-01 12:01:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '3',
    text: 'How are you?',
    senderId: '1',
    receiverId: '2',
    timestamp: '2021-09-01 12:02:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '4',
    text: 'I am fine',
    senderId: '2',
    receiverId: '1',
    timestamp: '2021-09-01 12:03:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '5',
    text: 'What are you doing?',
    senderId: '1',
    receiverId: '2',
    timestamp: '2021-09-01 12:04:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '6',
    text: 'I am working',
    senderId: '2',
    receiverId: '1',
    timestamp: '2021-09-01 12:05:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '7',
    text: 'Where are you?',
    senderId: '1',
    receiverId: '2',
    timestamp: '2024-09-01 12:06:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '8',
    text: 'Are you still travelling?',
    senderId: '2',
    receiverId: '1',
    timestamp: '2024-09-01 12:06:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '8',
    text: 'I am at home',
    senderId: '2',
    receiverId: '1',
    timestamp: '2024-09-01 12:07:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '12',
    text:
        'To create a chat-like interface in React Native similar to the image you provided, where the avatar only appears at the end of a continuous message thread',
    senderId: '2',
    receiverId: '1',
    timestamp: '2024-09-01 12:08:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '9',
    text:
        'Auto-generate content and communicate in your authentic voice every time you write. Compose, brainstorm, rewrite, and reply using context-specific AI writing prompts. Over 500K websites & apps.',
    senderId: '1',
    receiverId: '2',
    timestamp: '2024-09-01 12:06:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '9',
    text: 'Goodbye',
    senderId: '1',
    receiverId: '2',
    timestamp: '2024-09-01 12:06:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '10',
    text: 'Bye',
    senderId: '2',
    receiverId: '1',
    timestamp: '2024-09-01 12:07:00',
    messageType: MessageType.text,
  ),
  Message(
    id: '10',
    text: 'Bye 44',
    senderId: '2',
    receiverId: '1',
    timestamp: '2024-09-01 12:08:00',
    messageType: MessageType.text,
  ),
];
