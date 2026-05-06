import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/admin_theme.dart';
import '../../models/admin_models.dart';
import '../../widgets/admin_widgets.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final users = MockData.users;
    final today = users.where((u) => u.testDate.day == DateTime.now().day).length;

    return SingleChildScrollView(
      padding: EdgeInsets.all(w < 600 ? 20 : 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Dashboard',
            subtitle: 'BenAliz test sonuçlarına genel bakış',
          ),
          const SizedBox(height: 28),

          // Stat kartları
          _StatGrid(total: users.length, today: today),
          const SizedBox(height: 28),

          // Alt kısım
          w > 900
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: _TypeDistribution()),
                    const SizedBox(width: 20),
                    Expanded(flex: 4, child: _RecentUsers()),
                  ],
                )
              : Column(
                  children: [
                    _TypeDistribution(),
                    const SizedBox(height: 20),
                    _RecentUsers(),
                  ],
                ),
        ],
      ),
    );
  }
}

class _StatGrid extends StatelessWidget {
  final int total;
  final int today;
  const _StatGrid({required this.total, required this.today});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cols = w < 600 ? 2 : 4;

    return GridView.count(
      crossAxisCount: cols,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: w < 600 ? 1.3 : 1.6,
      children: [
        StatCard(title: 'Toplam Test', value: '$total', icon: Icons.assignment_rounded, color: AdminColors.blue, sub: 'Tüm zamanlar').animate().fadeIn(delay: 100.ms),
        StatCard(title: 'Bugün', value: '$today', icon: Icons.today_rounded, color: AdminColors.green, sub: 'Yeni').animate().fadeIn(delay: 200.ms),
        StatCard(title: 'Mizaç Tipi', value: '9', icon: Icons.hub_rounded, color: AdminColors.gold).animate().fadeIn(delay: 300.ms),
        StatCard(title: 'Güven Oranı', value: '%97', icon: Icons.verified_rounded, color: AdminColors.orange).animate().fadeIn(delay: 400.ms),
      ],
    );
  }
}

class _TypeDistribution extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final dist = MockData.typeDistribution;
    final total = MockData.users.length;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AdminColors.card,
        border: Border.all(color: AdminColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tip Dağılımı', style: GoogleFonts.playfairDisplay(
            fontSize: 17, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
          const SizedBox(height: 4),
          Text('Tüm kullanıcıların mizaç tipleri', style: GoogleFonts.dmSans(
            fontSize: 12, color: AdminColors.textSecondary)),
          const SizedBox(height: 20),
          ...List.generate(9, (i) {
            final type = i + 1;
            final count = dist[type] ?? 0;
            final pct = total > 0 ? count / total : 0.0;
            final color = AdminColors.typeColors[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  SizedBox(
                    width: 56,
                    child: Text('Tip $type  ${typeEmojis[i]}',
                        style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textSecondary)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: pct),
                        duration: Duration(milliseconds: 600 + i * 80),
                        curve: Curves.easeOut,
                        builder: (_, val, __) => LinearProgressIndicator(
                          value: val,
                          minHeight: 8,
                          backgroundColor: AdminColors.border,
                          valueColor: AlwaysStoppedAnimation(color),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 20,
                    child: Text('$count', style: GoogleFonts.dmSans(
                      fontSize: 12, fontWeight: FontWeight.w600,
                      color: count > 0 ? AdminColors.textPrimary : AdminColors.textMuted)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms);
  }
}

class _RecentUsers extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final recent = MockData.users.take(4).toList();

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AdminColors.card,
        border: Border.all(color: AdminColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Son Başvurular', style: GoogleFonts.playfairDisplay(
            fontSize: 17, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
          const SizedBox(height: 4),
          Text('En son test çözenler', style: GoogleFonts.dmSans(
            fontSize: 12, color: AdminColors.textSecondary)),
          const SizedBox(height: 16),
          ...recent.map((u) => _RecentUserRow(user: u)),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms);
  }
}

class _RecentUserRow extends StatelessWidget {
  final AdminUser user;
  const _RecentUserRow({required this.user});

  @override
  Widget build(BuildContext context) {
    final color = AdminColors.typeColors[user.mainType - 1];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(user.firstName[0], style: GoogleFonts.playfairDisplay(
                fontSize: 16, fontWeight: FontWeight.w600, color: color)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.fullName, style: GoogleFonts.dmSans(
                  fontSize: 13, fontWeight: FontWeight.w500, color: AdminColors.textPrimary)),
                Text(user.email, style: GoogleFonts.dmSans(
                  fontSize: 11, color: AdminColors.textSecondary)),
              ],
            ),
          ),
          TypeBadge(type: user.mainType),
        ],
      ),
    );
  }
}
