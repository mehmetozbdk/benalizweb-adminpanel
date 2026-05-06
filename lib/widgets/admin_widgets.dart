import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/admin_theme.dart';

// ── SIDEBAR ──────────────────────────────────────────────────────────────────
class AdminSidebar extends StatelessWidget {
  final int selectedIndex;
  final void Function(int) onSelect;

  const AdminSidebar({super.key, required this.selectedIndex, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: AdminColors.surface,
        border: Border(right: BorderSide(color: AdminColors.border)),
      ),
      child: Column(
        children: [
          // Logo
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    color: AdminColors.goldPale,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AdminColors.gold.withOpacity(0.3)),
                  ),
                  child: Center(
                    child: Text('B', style: GoogleFonts.playfairDisplay(
                      fontSize: 18, fontWeight: FontWeight.w700, color: AdminColors.gold)),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('BenAliz', style: GoogleFonts.playfairDisplay(
                      fontSize: 15, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
                    Text('Admin Panel', style: GoogleFonts.dmSans(
                      fontSize: 10, color: AdminColors.textMuted, letterSpacing: 0.5)),
                  ],
                ),
              ],
            ),
          ),
          Divider(color: AdminColors.border, height: 1),
          const SizedBox(height: 12),

          // Menü
          _SidebarItem(icon: Icons.dashboard_rounded, label: 'Dashboard', index: 0, selected: selectedIndex == 0, onTap: () => onSelect(0)),
          _SidebarItem(icon: Icons.people_rounded, label: 'Kullanıcılar', index: 1, selected: selectedIndex == 1, onTap: () => onSelect(1)),

          const Spacer(),
          Divider(color: AdminColors.border, height: 1),

          // Alt kısım
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    color: AdminColors.gold.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(child: Icon(Icons.person_rounded, size: 16, color: AdminColors.gold)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Admin', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w500, color: AdminColors.textPrimary)),
                      Text('benaliz.com.tr', style: GoogleFonts.dmSans(fontSize: 10, color: AdminColors.textMuted)),
                    ],
                  ),
                ),
                Icon(Icons.logout_rounded, size: 16, color: AdminColors.textMuted),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final int index;
  final bool selected;
  final VoidCallback onTap;

  const _SidebarItem({required this.icon, required this.label, required this.index, required this.selected, required this.onTap});

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: widget.selected
                ? AdminColors.gold.withOpacity(0.12)
                : (_hov ? AdminColors.border.withOpacity(0.5) : Colors.transparent),
            borderRadius: BorderRadius.circular(10),
            border: widget.selected
                ? Border.all(color: AdminColors.gold.withOpacity(0.25))
                : Border.all(color: Colors.transparent),
          ),
          child: Row(
            children: [
              Icon(widget.icon, size: 18,
                  color: widget.selected ? AdminColors.gold : AdminColors.textSecondary),
              const SizedBox(width: 10),
              Text(widget.label,
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: widget.selected ? FontWeight.w600 : FontWeight.w400,
                    color: widget.selected ? AdminColors.gold : AdminColors.textSecondary,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

// ── STAT KARTI ────────────────────────────────────────────────────────────────
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String? sub;

  const StatCard({super.key, required this.title, required this.value, required this.icon, required this.color, this.sub});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AdminColors.card,
        border: Border.all(color: AdminColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              const Spacer(),
              if (sub != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AdminColors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(sub!, style: GoogleFonts.dmSans(fontSize: 11, color: AdminColors.green, fontWeight: FontWeight.w500)),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Text(value, style: GoogleFonts.playfairDisplay(fontSize: 28, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
          const SizedBox(height: 4),
          Text(title, style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textSecondary)),
        ],
      ),
    );
  }
}

// ── TIP BADGE ─────────────────────────────────────────────────────────────────
class TypeBadge extends StatelessWidget {
  final int type;
  const TypeBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final color = AdminColors.typeColors[type - 1];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        'Tip $type',
        style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }
}

// ── SAYFA BAŞLIĞI ─────────────────────────────────────────────────────────────
class PageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? action;

  const PageHeader({super.key, required this.title, this.subtitle, this.action});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: GoogleFonts.playfairDisplay(
              fontSize: 24, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(subtitle!, style: GoogleFonts.dmSans(fontSize: 13, color: AdminColors.textSecondary)),
            ],
          ],
        ),
        const Spacer(),
        if (action != null) action!,
      ],
    );
  }
}

// ── ARAMA KUTUSU ──────────────────────────────────────────────────────────────
class SearchBox extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String hint;

  const SearchBox({super.key, required this.onChanged, this.hint = 'Ara...'});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AdminColors.card,
        border: Border.all(color: AdminColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        onChanged: onChanged,
        style: GoogleFonts.dmSans(fontSize: 13, color: AdminColors.textPrimary),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.dmSans(fontSize: 13, color: AdminColors.textMuted),
          prefixIcon: const Icon(Icons.search_rounded, size: 16, color: AdminColors.textMuted),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
}
