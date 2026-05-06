import 'dart:math';

import 'package:benaliz_admin/main_shell.dart' show MainShell;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/admin_theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    await Future.delayed(const Duration(seconds: 1));

    // Demo: admin@benaliz.com / admin123
    if (_emailCtrl.text.trim() == 'admin@benaliz.com' &&
        _passCtrl.text == 'admin123') {
      if (!mounted) return;
      Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (_, anim, __) => const MainShell(),
            transitionsBuilder: (_, anim, __, child) =>
                FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 400),
          ));
    } else {
      setState(() {
        _error = 'E-posta veya şifre hatalı.';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isWide = w > 800;

    return Scaffold(
      backgroundColor: AdminColors.bg,
      body: isWide
          ? _WideLayout(
              child: _LoginForm(
                  formKey: _formKey,
                  emailCtrl: _emailCtrl,
                  passCtrl: _passCtrl,
                  obscure: _obscure,
                  loading: _loading,
                  error: _error,
                  onToggleObscure: () => setState(() => _obscure = !_obscure),
                  onLogin: _login))
          : _NarrowLayout(
              child: _LoginForm(
                  formKey: _formKey,
                  emailCtrl: _emailCtrl,
                  passCtrl: _passCtrl,
                  obscure: _obscure,
                  loading: _loading,
                  error: _error,
                  onToggleObscure: () => setState(() => _obscure = !_obscure),
                  onLogin: _login)),
    );
  }
}

class _WideLayout extends StatelessWidget {
  final Widget child;
  const _WideLayout({required this.child});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Sol panel
        Expanded(
          flex: 5,
          child: Container(
            decoration: BoxDecoration(
              color: AdminColors.surface,
              border: Border(right: BorderSide(color: AdminColors.border)),
            ),
            child: Stack(
              children: [
                // Arka plan deseni
                Positioned.fill(
                  child: CustomPaint(painter: _GridPainter()),
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AdminColors.goldPale,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                              color: AdminColors.gold.withOpacity(0.3)),
                        ),
                        child: Center(
                          child: Text('B',
                              style: GoogleFonts.playfairDisplay(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w700,
                                  color: AdminColors.gold)),
                        ),
                      ).animate().scale(delay: 200.ms),
                      const SizedBox(height: 24),
                      Text('BenAliz',
                              style: GoogleFonts.playfairDisplay(
                                  fontSize: 36,
                                  fontWeight: FontWeight.w600,
                                  color: AdminColors.textPrimary))
                          .animate()
                          .fadeIn(delay: 300.ms),
                      const SizedBox(height: 8),
                      Text(
                        'Danışman Yönetim Paneli',
                        style: GoogleFonts.dmSans(
                          fontSize: 15,
                          color: AdminColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ).animate().fadeIn(delay: 400.ms),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Sağ panel - form
        Expanded(
          flex: 4,
          child: Center(child: child),
        ),
      ],
    );
  }
}

class _NarrowLayout extends StatelessWidget {
  final Widget child;
  const _NarrowLayout({required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: SingleChildScrollView(
            padding: const EdgeInsets.all(24), child: child));
  }
}

class _LoginForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final bool obscure;
  final bool loading;
  final String? error;
  final VoidCallback onToggleObscure;
  final VoidCallback onLogin;

  const _LoginForm({
    required this.formKey,
    required this.emailCtrl,
    required this.passCtrl,
    required this.obscure,
    required this.loading,
    required this.error,
    required this.onToggleObscure,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 380),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Giriş Yap',
                    style: GoogleFonts.playfairDisplay(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: AdminColors.textPrimary))
                .animate()
                .fadeIn(delay: 100.ms),
            const SizedBox(height: 6),
            Text('BenAliz Admin Paneline hoş geldiniz.',
                    style: GoogleFonts.dmSans(
                        fontSize: 14, color: AdminColors.textSecondary))
                .animate()
                .fadeIn(delay: 200.ms),
            const SizedBox(height: 32),

            // Hata mesajı
            if (error != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AdminColors.redBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AdminColors.red.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error_outline_rounded,
                        size: 16, color: AdminColors.red),
                    const SizedBox(width: 8),
                    Text(error!,
                        style: GoogleFonts.dmSans(
                            fontSize: 13, color: AdminColors.red)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // E-posta
            _LoginField(
                label: 'E-posta',
                hint: 'admin@benaliz.com',
                controller: emailCtrl,
                validator: (v) =>
                    (v?.trim().isEmpty ?? true) ? 'E-posta gerekli' : null),
            const SizedBox(height: 16),

            // Şifre
            _LoginField(
                label: 'Şifre',
                hint: '••••••••',
                controller: passCtrl,
                obscure: obscure,
                onToggleObscure: onToggleObscure,
                validator: (v) =>
                    (v?.isEmpty ?? true) ? 'Şifre gerekli' : null),
            const SizedBox(height: 8),

            // Demo bilgisi
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AdminColors.goldPale,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AdminColors.gold.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded,
                      size: 14, color: AdminColors.gold),
                  const SizedBox(width: 8),
                  Text('Demo: admin@benaliz.com / admin123',
                      style: GoogleFonts.dmSans(
                          fontSize: 11, color: AdminColors.gold)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Giriş butonu
            _LoginButton(loading: loading, onTap: onLogin),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.05);
  }
}

class _LoginField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool obscure;
  final VoidCallback? onToggleObscure;

  const _LoginField({
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.obscure = false,
    this.onToggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(),
            style: GoogleFonts.dmSans(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AdminColors.textSecondary,
                letterSpacing: 1)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          validator: validator,
          style:
              GoogleFonts.dmSans(fontSize: 14, color: AdminColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle:
                GoogleFonts.dmSans(fontSize: 14, color: AdminColors.textMuted),
            filled: true,
            fillColor: AdminColors.card,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AdminColors.border)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AdminColors.border)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AdminColors.gold, width: 1.5)),
            errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AdminColors.red)),
            suffixIcon: onToggleObscure != null
                ? IconButton(
                    icon: Icon(
                        obscure
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        size: 18,
                        color: AdminColors.textMuted),
                    onPressed: onToggleObscure,
                  )
                : null,
          ),
        ),
      ],
    );
  }
}

class _LoginButton extends StatefulWidget {
  final bool loading;
  final VoidCallback onTap;
  const _LoginButton({required this.loading, required this.onTap});

  @override
  State<_LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<_LoginButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.loading ? null : widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: _hov ? AdminColors.gold : AdminColors.gold.withOpacity(0.85),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Center(
            child: widget.loading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white))
                : Text('Giriş Yap',
                    style: GoogleFonts.dmSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AdminColors.bg)),
          ),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = cx * 0.55;

    // Dış çember
    final circlePaint = Paint()
      ..color = AdminColors.gold.withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(Offset(cx, cy), r, circlePaint);

    // İç çember
    canvas.drawCircle(
        Offset(cx, cy),
        r * 0.65,
        Paint()
          ..color = AdminColors.gold.withOpacity(0.07)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1);

    // 9 nokta
    final points = List.generate(9, (i) {
      final angle = -pi / 2 + (2 * pi * i / 9);
      return Offset(cx + r * cos(angle), cy + r * sin(angle));
    });

    final linePaint = Paint()
      ..color = AdminColors.gold.withOpacity(0.18)
      ..strokeWidth = 1;

    // Üçgen: 9-3-6
    final tri = [0, 2, 5];
    for (int i = 0; i < tri.length; i++) {
      canvas.drawLine(
          points[tri[i]], points[tri[(i + 1) % tri.length]], linePaint);
    }

    // Hexad: 1-4-2-8-5-7
    final hex = [0, 3, 1, 7, 4, 6];
    for (int i = 0; i < hex.length; i++) {
      canvas.drawLine(
          points[hex[i]], points[hex[(i + 1) % hex.length]], linePaint);
    }

    // Nokta dollari
    final dotPaint = Paint()..color = AdminColors.gold.withOpacity(0.5);
    for (final p in points) {
      canvas.drawCircle(p, 4, dotPaint);
    }

    // Merkez nokta
    canvas.drawCircle(
        Offset(cx, cy), 5, Paint()..color = AdminColors.gold.withOpacity(0.6));
    canvas.drawCircle(
        Offset(cx, cy),
        14,
        Paint()
          ..color = AdminColors.gold.withOpacity(0.08)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1);

    // Tip numaraları
    final labels = ['9', '1', '2', '3', '4', '5', '6', '7', '8'];
    for (int i = 0; i < 9; i++) {
      final angle = -pi / 2 + (2 * pi * i / 9);
      final labelR = r + 22;
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AdminColors.gold.withOpacity(0.5),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(
          cx + labelR * cos(angle) - tp.width / 2,
          cy + labelR * sin(angle) - tp.height / 2,
        ),
      );
    }

    // Hafif grid arka plan
    final gridPaint = Paint()
      ..color = AdminColors.gold.withOpacity(0.04)
      ..strokeWidth = 1;
    const step = 40.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
