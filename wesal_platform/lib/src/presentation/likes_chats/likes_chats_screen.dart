import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/presentation/chat_list/chat_list_screen.dart';
import 'package:wesal/src/presentation/likes/likes_screen.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/typography/text_style.dart';

class LikesChatsScreen extends StatefulWidget {
  const LikesChatsScreen({super.key});

  @override
  State<LikesChatsScreen> createState() => _LikesChatsScreenState();
}

class _LikesChatsScreenState extends State<LikesChatsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final l10n = WesalLocalization.of(context);
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colors.whiteColor,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: theme.colors.appPrimaryColor,
          labelColor: theme.colors.appPrimaryColor,
          unselectedLabelColor: theme.colors.gray3,
          labelStyle: WesalTextStyles.bold14,
          unselectedLabelStyle: WesalTextStyles.secondary14,
          tabs:  [
            Tab(
              icon: Icon(Icons.favorite_border),
              text: l10n.likes,
            ),
            Tab(
              icon: Icon(Icons.chat_bubble_outline),
              text: l10n.chats,
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          LikesScreen(),
          ChatListScreen(),
        ],
      ),
    );
  }
}
