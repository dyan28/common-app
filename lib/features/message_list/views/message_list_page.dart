import 'package:common_app/components/search_form_field.dart';
import 'package:common_app/constants/app_common_style.dart';
import 'package:common_app/features/message_list/components/message_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MessageListPage extends ConsumerStatefulWidget {
  const MessageListPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _MessageListPageState();
}

class _MessageListPageState extends ConsumerState<MessageListPage>
    with SingleTickerProviderStateMixin {
  static const List<Tab> myTabs = <Tab>[
    Tab(text: 'Cá nhân'),
    Tab(text: 'Nhóm'),
  ];
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, length: myTabs.length);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(
          'Cuộc trò chuyện',
          style: AppCommonStyle.bodyMedium,
        ),
        backgroundColor: Colors.white,
      ),
      body: MessageList(),
    );
  }
}
