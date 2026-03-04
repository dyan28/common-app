import 'package:flutter/widgets.dart';

class MessageItem {
  MessageItem({
    this.id,
    this.lastMessage,
    this.senderName,
    this.createdAt,
    this.avatarUrl,
  });
  final String? id;
  final String? lastMessage;
  final String? senderName;
  final String? createdAt;
  final String? avatarUrl;

  MessageItem copyWith({
    ValueGetter<String?>? id,
    ValueGetter<String?>? lastMessage,
    ValueGetter<String?>? senderName,
    ValueGetter<String?>? createdAt,
    ValueGetter<String?>? avatarUrl,
  }) {
    return MessageItem(
      id: id != null ? id() : this.id,
      lastMessage: lastMessage != null ? lastMessage() : this.lastMessage,
      senderName: senderName != null ? senderName() : this.senderName,
      createdAt: createdAt != null ? createdAt() : this.createdAt,
      avatarUrl: avatarUrl != null ? avatarUrl() : this.avatarUrl,
    );
  }

  @override
  String toString() {
    return 'MessageItem(id: $id, lastMessage: $lastMessage, senderName: $senderName, createdAt: $createdAt, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is MessageItem &&
        other.id == id &&
        other.lastMessage == lastMessage &&
        other.senderName == senderName &&
        other.createdAt == createdAt &&
        other.avatarUrl == avatarUrl;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        lastMessage.hashCode ^
        senderName.hashCode ^
        createdAt.hashCode ^
        avatarUrl.hashCode;
  }
}

final dummyMessageItemList = [
  MessageItem(
    id: '1',
    lastMessage: 'Đơn hàng 00284G đang được giao',
    senderName: 'Dyan Dyan',
    createdAt: '29 mar',
    avatarUrl:
        'https://cdn.pixabay.com/photo/2025/02/16/10/27/ai-generated-9410559_960_720.png',
  ),
  MessageItem(
    id: '1',
    lastMessage: 'Hello',
    senderName: 'Alice',
    createdAt: '29 mar',
    avatarUrl: 'https://robohash.org/avt/1',
  ),
  MessageItem(
    id: '2',
    lastMessage: 'Hi',
    senderName: 'Bob',
    createdAt: '29 mar',
    avatarUrl: 'https://robohash.org/avt/2',
  ),
  MessageItem(
      id: '3',
      lastMessage: 'Hey',
      senderName: 'Charlie',
      createdAt: '29 mar',
      avatarUrl: 'https://robohash.org/avt/3'),
  MessageItem(
      id: '4',
      lastMessage: 'Yo',
      senderName: 'David',
      createdAt: '29 mar',
      avatarUrl: 'https://robohash.org/avt/4'),
  MessageItem(
    id: '5',
    lastMessage: 'Hello',
    senderName: 'Alice',
    createdAt: '29 mar',
    avatarUrl: 'https://robohash.org/avt/5',
  ),
  MessageItem(
    id: '6',
    lastMessage: 'Hi',
    senderName: 'Bob',
    createdAt: '29 mar',
    avatarUrl: 'https://robohash.org/avt/6',
  ),
];
