import 'package:flutter/material.dart';
import 'package:mysivi/const/app_colors.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'users_list_view.dart';
import 'chat_history_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedTab = 0;
  final ScrollController _usersScrollController = ScrollController();
  final ScrollController _historyScrollController = ScrollController();
  bool _showTabs = true;
  double _lastScrollPosition = 0;

  @override
  void initState() {
    super.initState();
    _usersScrollController.addListener(_handleScroll);
    _historyScrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    final controller = _selectedTab == 0 ? _usersScrollController : _historyScrollController;
    
    if (!controller.hasClients) return;
    
    final currentPosition = controller.position.pixels;
    
    // Check scroll direction
    if (currentPosition > _lastScrollPosition && currentPosition > 50) {
      // Scrolling DOWN - hide tabs
      if (_showTabs) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() => _showTabs = false);
          }
        });
      }
    } else if (currentPosition < _lastScrollPosition) {
      // Scrolling UP - show tabs
      if (!_showTabs) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() => _showTabs = true);
          }
        });
      }
    }
    
    _lastScrollPosition = currentPosition;
  }

  void _addUser() {
    final userProvider = context.read<UserProvider>();
    final userCountBefore = userProvider.users.length;
    
    userProvider.addUser();
    
    final newUser = userProvider.users.first;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('User added: ${newUser.name}'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  void dispose() {
    _usersScrollController.dispose();
    _historyScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Custom AppBar with Tabs
          Container(
            color: Colors.white,
            child: SafeArea(
              bottom: false,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: _showTabs ? 70 : 0,
                curve: Curves.easeInOut,
                child: ClipRect(
                  child: OverflowBox(
                    maxHeight: 70,
                    alignment: Alignment.topCenter,
                    child: Container(
                      height: 70,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildTabButton('Users', 0),
                              _buildTabButton('Chat History', 1),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Content
          Expanded(
            child: IndexedStack(
              index: _selectedTab,
              children: [
                UsersListView(scrollController: _usersScrollController),
                ChatHistoryView(scrollController: _historyScrollController),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _selectedTab == 0
          ? FloatingActionButton(
              shape: const CircleBorder(),
              onPressed: _addUser,
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }

  Widget _buildTabButton(String text, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ]
              : null,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? const Color(0xFF1A1A1A) : const Color(0xFF757575),
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}