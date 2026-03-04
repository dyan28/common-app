import 'package:chat_module/components/search_form_field.dart';
import 'package:chat_module/constants/app_common_style.dart';
import 'package:chat_module/features/message_list/components/message_list.dart';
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
      body: Column(
        children: [
          SearchFormField(),
          TabBar(
            controller: _tabController,
            tabs: myTabs,
            onTap: (value) {
              
            },
            labelStyle: AppCommonStyle.bodyMedium.copyWith(
              fontSize: 14,
              color: AppCommonStyle.green4CBA5B,
            ),
            indicatorColor: AppCommonStyle.green4CBA5B,
            unselectedLabelColor: AppCommonStyle.back100,
          
            indicatorSize: TabBarIndicatorSize.tab,
          ),
          Expanded(
            child: TabBarView(
              physics: NeverScrollableScrollPhysics(),
              controller: _tabController,
              children: [
                MessageList(),
                Center(
                  child: Text('Không có cuộc trò chuyện nào'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
