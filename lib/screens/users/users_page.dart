import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/admin_theme.dart';
import '../../models/admin_models.dart';
import '../../widgets/admin_widgets.dart';
import '../detail/user_detail_page.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  String _search = '';
  int? _filterType;

  List<AdminUser> get _filtered {
    return MockData.users.where((u) {
      final matchSearch = _search.isEmpty ||
          u.fullName.toLowerCase().contains(_search.toLowerCase()) ||
          u.email.toLowerCase().contains(_search.toLowerCase()) ||
          u.phone.contains(_search);
      final matchType = _filterType == null || u.mainType == _filterType;
      return matchSearch && matchType;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      padding: EdgeInsets.all(w < 600 ? 20 : 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: 'Kullanıcılar',
            subtitle: '${MockData.users.length} test sonucu',
          ),
          const SizedBox(height: 24),

          // Filtreler
          _Filters(
            search: _search,
            filterType: _filterType,
            onSearch: (v) => setState(() => _search = v),
            onTypeFilter: (v) => setState(() => _filterType = v),
          ),
          const SizedBox(height: 20),

          // Tablo
          w > 700
              ? _UserTable(users: _filtered)
              : _UserCards(users: _filtered),
        ],
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  final String search;
  final int? filterType;
  final ValueChanged<String> onSearch;
  final ValueChanged<int?> onTypeFilter;

  const _Filters({required this.search, required this.filterType, required this.onSearch, required this.onTypeFilter});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 3, child: SearchBox(onChanged: onSearch, hint: 'Ad, e-posta veya telefon ara...')),
        const SizedBox(width: 12),
        // Tip filtresi
        Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AdminColors.card,
            border: Border.all(color: AdminColors.border),
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int?>(
              value: filterType,
              dropdownColor: AdminColors.card,
              style: GoogleFonts.dmSans(fontSize: 13, color: AdminColors.textPrimary),
              hint: Text('Tüm Tipler', style: GoogleFonts.dmSans(fontSize: 13, color: AdminColors.textMuted)),
              items: [
                const DropdownMenuItem(value: null, child: Text('Tüm Tipler')),
                ...List.generate(9, (i) => DropdownMenuItem(
                  value: i + 1,
                  child: Text('Tip ${i + 1} — ${typeNames[i]}'),
                )),
              ],
              onChanged: onTypeFilter,
            ),
          ),
        ),
      ],
    );
  }
}

// ── TABLO (geniş ekran) ───────────────────────────────────────────────────────
class _UserTable extends StatelessWidget {
  final List<AdminUser> users;
  const _UserTable({required this.users});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AdminColors.card,
        border: Border.all(color: AdminColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Başlık satırı
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: AdminColors.surface,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Expanded(flex: 3, child: _ColHeader('Ad Soyad')),
                Expanded(flex: 3, child: _ColHeader('İletişim')),
                Expanded(flex: 2, child: _ColHeader('Doğum Tarihi')),
                Expanded(flex: 2, child: _ColHeader('Mizaç Tipi')),
                Expanded(flex: 2, child: _ColHeader('Kanat')),
                Expanded(flex: 2, child: _ColHeader('Test Tarihi')),
                const SizedBox(width: 40),
              ],
            ),
          ),

          // Satırlar
          if (users.isEmpty)
            Padding(
              padding: const EdgeInsets.all(40),
              child: Center(
                child: Text('Sonuç bulunamadı', style: GoogleFonts.dmSans(color: AdminColors.textMuted)),
              ),
            )
          else
            ...users.asMap().entries.map((e) =>
              _TableRow(user: e.value, isLast: e.key == users.length - 1)
                  .animate().fadeIn(delay: Duration(milliseconds: 50 * e.key))),
        ],
      ),
    );
  }
}

class _ColHeader extends StatelessWidget {
  final String text;
  const _ColHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text.toUpperCase(),
        style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w600,
            color: AdminColors.textMuted, letterSpacing: 0.8));
  }
}

class _TableRow extends StatefulWidget {
  final AdminUser user;
  final bool isLast;
  const _TableRow({required this.user, required this.isLast});

  @override
  State<_TableRow> createState() => _TableRowState();
}

class _TableRowState extends State<_TableRow> {
  bool _hov = false;

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

  @override
  Widget build(BuildContext context) {
    final u = widget.user;
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(
          builder: (_) => UserDetailPage(user: u))),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: _hov ? AdminColors.border.withOpacity(0.3) : Colors.transparent,
            border: widget.isLast ? null : Border(bottom: BorderSide(color: AdminColors.border)),
          ),
          child: Row(
            children: [
              // Ad Soyad
              Expanded(flex: 3, child: Row(
                children: [
                  _Avatar(user: u),
                  const SizedBox(width: 10),
                  Expanded(child: Text(u.fullName,
                      style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w500,
                          color: AdminColors.textPrimary), overflow: TextOverflow.ellipsis)),
                ],
              )),
              // İletişim
              Expanded(flex: 3, child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(u.email, style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textSecondary), overflow: TextOverflow.ellipsis),
                  Text(u.phone, style: GoogleFonts.dmSans(fontSize: 11, color: AdminColors.textMuted)),
                ],
              )),
              // Doğum tarihi
              Expanded(flex: 2, child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_fmt(u.birthDate), style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textSecondary)),
                  Text('${u.age} yaş', style: GoogleFonts.dmSans(fontSize: 11, color: AdminColors.textMuted)),
                ],
              )),
              // Tip
              Expanded(flex: 2, child: Row(
                children: [
                  TypeBadge(type: u.mainType),
                  const SizedBox(width: 4),
                  Text(typeNames[u.mainType - 1],
                      style: GoogleFonts.dmSans(fontSize: 11, color: AdminColors.textSecondary),
                      overflow: TextOverflow.ellipsis),
                ],
              )),
              // Kanat
              Expanded(flex: 2, child: Text('Tip ${u.wingType}',
                  style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textSecondary))),
              // Test tarihi
              Expanded(flex: 2, child: Text(_fmt(u.testDate),
                  style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textSecondary))),
              // Detay oku
              SizedBox(
                width: 40,
                child: Icon(Icons.chevron_right_rounded, size: 18,
                    color: _hov ? AdminColors.gold : AdminColors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final AdminUser user;
  const _Avatar({required this.user});

  @override
  Widget build(BuildContext context) {
    final color = AdminColors.typeColors[user.mainType - 1];
    return Container(
      width: 32, height: 32,
      decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
      child: Center(
        child: Text(user.firstName[0], style: GoogleFonts.playfairDisplay(
          fontSize: 14, fontWeight: FontWeight.w600, color: color)),
      ),
    );
  }
}

// ── KARTLAR (mobil) ───────────────────────────────────────────────────────────
class _UserCards extends StatelessWidget {
  final List<AdminUser> users;
  const _UserCards({required this.users});

  @override
  Widget build(BuildContext context) {
    if (users.isEmpty) {
      return Center(child: Text('Sonuç bulunamadı',
          style: GoogleFonts.dmSans(color: AdminColors.textMuted)));
    }
    return Column(
      children: users.asMap().entries.map((e) =>
          _UserCard(user: e.value)
              .animate().fadeIn(delay: Duration(milliseconds: 60 * e.key))
      ).toList(),
    );
  }
}

class _UserCard extends StatelessWidget {
  final AdminUser user;
  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => UserDetailPage(user: user))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AdminColors.card,
          border: Border.all(color: AdminColors.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            _Avatar(user: user),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user.fullName, style: GoogleFonts.dmSans(
                    fontSize: 14, fontWeight: FontWeight.w500, color: AdminColors.textPrimary)),
                  Text(user.email, style: GoogleFonts.dmSans(
                    fontSize: 12, color: AdminColors.textSecondary)),
                ],
              ),
            ),
            TypeBadge(type: user.mainType),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded, size: 18, color: AdminColors.textMuted),
          ],
        ),
      ),
    );
  }
}
