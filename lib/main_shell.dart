import 'package:flutter/material.dart';
import 'widgets/admin_widgets.dart';
import 'screens/dashboard/dashboard_page.dart';
import 'screens/users/users_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const _pages = [
    DashboardPage(),
    UsersPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isWide = w > 700;

    return Scaffold(
      body: isWide
          ? Row(
              children: [
                AdminSidebar(
                  selectedIndex: _selectedIndex,
                  onSelect: (i) => setState(() => _selectedIndex = i),
                ),
                Expanded(child: _pages[_selectedIndex]),
              ],
            )
          : Column(
              children: [
                _MobileTopBar(
                  selectedIndex: _selectedIndex,
                  onSelect: (i) => setState(() => _selectedIndex = i),
                ),
                Expanded(child: _pages[_selectedIndex]),
              ],
            ),
    );
  }
}

class _MobileTopBar extends StatelessWidget {
  final int selectedIndex;
  final void Function(int) onSelect;
  const _MobileTopBar({required this.selectedIndex, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D27),
        border: Border(bottom: BorderSide(color: const Color(0xFF2E3245))),
      ),
      child: Row(
        children: [
          const Text('BenAliz Admin', style: TextStyle(color: Color(0xFFB8860B), fontWeight: FontWeight.w600)),
          const Spacer(),
          _MobileNavBtn(icon: Icons.dashboard_rounded, selected: selectedIndex == 0, onTap: () => onSelect(0)),
          const SizedBox(width: 8),
          _MobileNavBtn(icon: Icons.people_rounded, selected: selectedIndex == 1, onTap: () => onSelect(1)),
        ],
      ),
    );
  }
}

class _MobileNavBtn extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _MobileNavBtn({required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFB8860B).withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: selected ? const Color(0xFFB8860B) : const Color(0xFF8B8FA8)),
      ),
    );
  }
}
