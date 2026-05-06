import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/admin_theme.dart';
import '../../models/admin_models.dart';
import '../../widgets/admin_widgets.dart';

class UserDetailPage extends StatefulWidget {
  final AdminUser user;
  const UserDetailPage({super.key, required this.user});

  @override
  State<UserDetailPage> createState() => _UserDetailPageState();
}

class _UserDetailPageState extends State<UserDetailPage> {
  final _noteCtrl = TextEditingController();
  bool _noteSaved = false;

  @override
  void initState() {
    super.initState();
    if (widget.user.consultantNote != null) {
      _noteCtrl.text = widget.user.consultantNote!;
    }
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final u = widget.user;

    return Scaffold(
      backgroundColor: AdminColors.bg,
      body: Column(
        children: [
          // Üst bar
          _DetailTopBar(user: u),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(w < 600 ? 20 : 32),
              child: w > 900
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 4, child: _LeftColumn(user: u, fmt: _fmt)),
                        const SizedBox(width: 24),
                        Expanded(flex: 5, child: _RightColumn(user: u, noteCtrl: _noteCtrl, noteSaved: _noteSaved, onSave: () => setState(() => _noteSaved = true))),
                      ],
                    )
                  : Column(
                      children: [
                        _LeftColumn(user: u, fmt: _fmt),
                        const SizedBox(height: 24),
                        _RightColumn(user: u, noteCtrl: _noteCtrl, noteSaved: _noteSaved, onSave: () => setState(() => _noteSaved = true)),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailTopBar extends StatelessWidget {
  final AdminUser user;
  const _DetailTopBar({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        color: AdminColors.surface,
        border: Border(bottom: BorderSide(color: AdminColors.border)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.arrow_back_rounded, size: 18, color: AdminColors.textSecondary),
                const SizedBox(width: 6),
                Text('Kullanıcılar', style: GoogleFonts.dmSans(fontSize: 13, color: AdminColors.textSecondary)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.chevron_right_rounded, size: 16, color: AdminColors.textMuted),
          const SizedBox(width: 12),
          Text(user.fullName, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w500, color: AdminColors.textPrimary)),
          const Spacer(),
          TypeBadge(type: user.mainType),
        ],
      ),
    );
  }
}

class _LeftColumn extends StatelessWidget {
  final AdminUser user;
  final String Function(DateTime) fmt;
  const _LeftColumn({required this.user, required this.fmt});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Kişisel bilgiler
        _InfoCard(user: user, fmt: fmt).animate().fadeIn(delay: 100.ms),
        const SizedBox(height: 20),
        // Puan grafiği
        _ScoreCard(user: user).animate().fadeIn(delay: 200.ms),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final AdminUser user;
  final String Function(DateTime) fmt;
  const _InfoCard({required this.user, required this.fmt});

  @override
  Widget build(BuildContext context) {
    final color = AdminColors.typeColors[user.mainType - 1];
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
          // Avatar + isim
          Row(
            children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: color.withOpacity(0.3), width: 2),
                ),
                child: Center(
                  child: Text(user.firstName[0], style: GoogleFonts.playfairDisplay(
                    fontSize: 24, fontWeight: FontWeight.w600, color: color)),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.fullName, style: GoogleFonts.playfairDisplay(
                      fontSize: 18, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
                    const SizedBox(height: 4),
                    TypeBadge(type: user.mainType),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Divider(color: AdminColors.border, height: 1),
          const SizedBox(height: 16),
          // Bilgi satırları
          _InfoRow(icon: Icons.email_rounded, label: 'E-posta', value: user.email),
          _InfoRow(icon: Icons.phone_rounded, label: 'Telefon', value: user.phone),
          _InfoRow(icon: Icons.cake_rounded, label: 'Doğum Tarihi', value: '${fmt(user.birthDate)} (${user.age} yaş)'),
          _InfoRow(icon: Icons.calendar_today_rounded, label: 'Test Tarihi', value: fmt(user.testDate)),
          _InfoRow(icon: Icons.hub_rounded, label: 'Kanat Tipi', value: 'Tip ${user.wingType} — ${typeNames[user.wingType - 1]}'),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 15, color: AdminColors.textMuted),
          const SizedBox(width: 10),
          Text('$label: ', style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textMuted)),
          Expanded(child: Text(value, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w500, color: AdminColors.textSecondary))),
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  final AdminUser user;
  const _ScoreCard({required this.user});

  @override
  Widget build(BuildContext context) {
    final maxScore = user.scores.reduce((a, b) => a > b ? a : b);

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
          Text('Puan Dağılımı', style: GoogleFonts.playfairDisplay(
            fontSize: 16, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
          const SizedBox(height: 16),
          ...user.scores.asMap().entries.map((e) {
            final i = e.key;
            final score = e.value;
            final isMain = i + 1 == user.mainType;
            final isWing = i + 1 == user.wingType;
            final pct = maxScore > 0 ? score / maxScore : 0.0;
            final color = AdminColors.typeColors[i];

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 50,
                    child: Row(children: [
                      Text('Tip ${i + 1}', style: GoogleFonts.dmSans(
                        fontSize: 11,
                        fontWeight: isMain ? FontWeight.w700 : FontWeight.w400,
                        color: isMain ? AdminColors.textPrimary : AdminColors.textMuted)),
                    ]),
                  ),
                  const SizedBox(width: 6),
                  if (isMain) _Badge('★', AdminColors.gold),
                  if (isWing) _Badge('K', AdminColors.blue),
                  if (!isMain && !isWing) const SizedBox(width: 20),
                  const SizedBox(width: 6),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: pct),
                        duration: Duration(milliseconds: 500 + i * 60),
                        curve: Curves.easeOut,
                        builder: (_, val, __) => LinearProgressIndicator(
                          value: val,
                          minHeight: 8,
                          backgroundColor: AdminColors.border,
                          valueColor: AlwaysStoppedAnimation(
                            isMain ? color : color.withOpacity(0.4)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(width: 24,
                    child: Text('$score', style: GoogleFonts.dmSans(
                      fontSize: 11, fontWeight: isMain ? FontWeight.w700 : FontWeight.w400,
                      color: isMain ? AdminColors.textPrimary : AdminColors.textMuted),
                      textAlign: TextAlign.right)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color color;
  const _Badge(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20, height: 16,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(child: Text(text, style: GoogleFonts.dmSans(fontSize: 9, color: color, fontWeight: FontWeight.w700))),
    );
  }
}

class _RightColumn extends StatelessWidget {
  final AdminUser user;
  final TextEditingController noteCtrl;
  final bool noteSaved;
  final VoidCallback onSave;
  const _RightColumn({required this.user, required this.noteCtrl, required this.noteSaved, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Ana tip bilgisi
        _MainTypeCard(user: user).animate().fadeIn(delay: 150.ms),
        const SizedBox(height: 20),
        // Bölüm cevapları
        _SectionAnswers(user: user).animate().fadeIn(delay: 250.ms),
        const SizedBox(height: 20),
        // Danışman notu
        _ConsultantNote(ctrl: noteCtrl, saved: noteSaved, onSave: onSave).animate().fadeIn(delay: 350.ms),
      ],
    );
  }
}

class _MainTypeCard extends StatelessWidget {
  final AdminUser user;
  const _MainTypeCard({required this.user});

  @override
  Widget build(BuildContext context) {
    final color = AdminColors.typeColors[user.mainType - 1];
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.15), color.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: color.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(child: Text(typeEmojis[user.mainType - 1],
                style: const TextStyle(fontSize: 28))),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('TEMEL MİZAÇ TİPİ', style: GoogleFonts.dmSans(
                  fontSize: 10, fontWeight: FontWeight.w600, color: color, letterSpacing: 1.2)),
                const SizedBox(height: 6),
                Text('Tip ${user.mainType} — ${typeNames[user.mainType - 1]}',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 20, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
                const SizedBox(height: 4),
                Text('Kanat: Tip ${user.wingType} — ${typeNames[user.wingType - 1]}',
                    style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Bölüm bazlı cevaplar
class _SectionAnswers extends StatelessWidget {
  final AdminUser user;
  const _SectionAnswers({required this.user});

  static const _sectionTitles = [
    'Kendinizi Nasıl Tanımlarsınız?',
    'Mutlu/Rahat Dönemde Değişiklikler',
    'İkili İlişkilerde Beklentileriniz',
    'Sizi Kaygılandıran Durumlar',
    'Yapmakta Zorlandığınız Şeyler',
    'Zihninizi En Çok Meşgul Eden Düşünceler',
    'Ayırıcı Özellikleriniz',
    'Çevrenizden En Çok Uyarı Aldığınız Durumlar',
  ];

  static const _answerLabels = ['Katılmıyorum', 'Fikrim Yok', 'Kısmen', 'Katılıyorum'];

  @override
  Widget build(BuildContext context) {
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
          Text('Bölüm Cevapları', style: GoogleFonts.playfairDisplay(
            fontSize: 16, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
          const SizedBox(height: 4),
          Text('Her bölümdeki tip puanları', style: GoogleFonts.dmSans(
            fontSize: 12, color: AdminColors.textSecondary)),
          const SizedBox(height: 16),
          ...List.generate(8, (sIdx) => _SectionBlock(
            sectionIndex: sIdx,
            title: _sectionTitles[sIdx],
            answers: user.sectionAnswers,
          )),
        ],
      ),
    );
  }
}

class _SectionBlock extends StatefulWidget {
  final int sectionIndex;
  final String title;
  final Map<String, int> answers;
  const _SectionBlock({required this.sectionIndex, required this.title, required this.answers});

  @override
  State<_SectionBlock> createState() => _SectionBlockState();
}

class _SectionBlockState extends State<_SectionBlock> {
  bool _expanded = false;

  static const _answerLabels = ['Katılmıyorum', 'Fikrim Yok', 'Kısmen', 'Katılıyorum'];
  static const _answerColors = [AdminColors.red, AdminColors.textMuted, AdminColors.blue, AdminColors.green];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AdminColors.surface,
        border: Border.all(color: AdminColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 24, height: 24,
                    decoration: BoxDecoration(
                      color: AdminColors.gold.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(child: Text('${widget.sectionIndex + 1}',
                        style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AdminColors.gold))),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(widget.title,
                      style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w500, color: AdminColors.textSecondary))),
                  Icon(_expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                      size: 18, color: AdminColors.textMuted),
                ],
              ),
            ),
          ),
          if (_expanded) ...[
            Divider(color: AdminColors.border, height: 1),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: List.generate(9, (rIdx) {
                  final key = '${widget.sectionIndex}_$rIdx';
                  final score = widget.answers[key] ?? 0;
                  final color = _answerColors[score.clamp(0, 3)];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 20, height: 20,
                          decoration: BoxDecoration(
                            color: AdminColors.typeColors[rIdx].withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Center(child: Text('${rIdx + 1}',
                              style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w600,
                                  color: AdminColors.typeColors[rIdx]))),
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(typeNames[rIdx],
                            style: GoogleFonts.dmSans(fontSize: 12, color: AdminColors.textSecondary))),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text(_answerLabels[score.clamp(0, 3)],
                              style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w500, color: color)),
                        ),
                        const SizedBox(width: 6),
                        Text('+$score', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── DANIŞMAN NOTU ─────────────────────────────────────────────────────────────
class _ConsultantNote extends StatefulWidget {
  final TextEditingController ctrl;
  final bool saved;
  final VoidCallback onSave;
  const _ConsultantNote({required this.ctrl, required this.saved, required this.onSave});

  @override
  State<_ConsultantNote> createState() => _ConsultantNoteState();
}

class _ConsultantNoteState extends State<_ConsultantNote> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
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
          Row(
            children: [
              const Icon(Icons.edit_note_rounded, size: 18, color: AdminColors.gold),
              const SizedBox(width: 8),
              Text('Danışman Notu', style: GoogleFonts.playfairDisplay(
                fontSize: 16, fontWeight: FontWeight.w600, color: AdminColors.textPrimary)),
              const Spacer(),
              if (widget.saved)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AdminColors.greenBg,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_rounded, size: 12, color: AdminColors.green),
                      const SizedBox(width: 4),
                      Text('Kaydedildi', style: GoogleFonts.dmSans(fontSize: 11, color: AdminColors.green)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: widget.ctrl,
            maxLines: 5,
            style: GoogleFonts.dmSans(fontSize: 13, color: AdminColors.textPrimary, height: 1.6),
            decoration: InputDecoration(
              hintText: 'Bu kullanıcı hakkında notlarınızı buraya yazınız...',
              hintStyle: GoogleFonts.dmSans(fontSize: 13, color: AdminColors.textMuted),
              filled: true,
              fillColor: AdminColors.surface,
              contentPadding: const EdgeInsets.all(14),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AdminColors.border)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AdminColors.border)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AdminColors.gold, width: 1.5)),
            ),
          ),
          const SizedBox(height: 14),
          MouseRegion(
            onEnter: (_) => setState(() => _hov = true),
            onExit: (_) => setState(() => _hov = false),
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: widget.onSave,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _hov ? AdminColors.gold : AdminColors.gold.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Center(
                  child: Text('Notu Kaydet', style: GoogleFonts.dmSans(
                    fontSize: 13, fontWeight: FontWeight.w600, color: AdminColors.bg)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
