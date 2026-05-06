// ── KULLANICI MODELİ ──────────────────────────────────────────────────────────
class AdminUser {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final DateTime birthDate;
  final DateTime testDate;
  final int mainType;
  final int wingType;
  final List<int> scores;
  final String? consultantNote;
  final Map<String, int> sectionAnswers; // "section_row" → puan

  AdminUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.birthDate,
    required this.testDate,
    required this.mainType,
    required this.wingType,
    required this.scores,
    this.consultantNote,
    required this.sectionAnswers,
  });

  String get fullName => '$firstName $lastName';
  int get age {
    final today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) age--;
    return age;
  }
}

// Tip isimleri
const List<String> typeNames = [
  'Reformcu', 'Yardımsever', 'Başarı Odaklı',
  'Bireyci', 'Araştırmacı', 'Sadık',
  'Meraklı', 'Meydan Okuyan', 'Barışçıl',
];

const List<String> typeEmojis = [
  '⚖️', '🤝', '🏆', '🎨', '🔬', '🛡️', '🌟', '⚡', '☮️',
];

// ── MOCK VERİ ─────────────────────────────────────────────────────────────────
class MockData {
  static final List<AdminUser> users = [
    AdminUser(
      id: '001',
      firstName: 'Ayşe', lastName: 'Yılmaz',
      email: 'ayse@email.com', phone: '0532 111 22 33',
      birthDate: DateTime(1990, 5, 15),
      testDate: DateTime(2024, 11, 10, 14, 32),
      mainType: 2, wingType: 3,
      scores: [18, 34, 22, 15, 12, 20, 16, 10, 14],
      consultantNote: 'Güçlü empati yeteneği var. Tip 2 özellikleri belirgin.',
      sectionAnswers: _generateAnswers(),
    ),
    AdminUser(
      id: '002',
      firstName: 'Mehmet', lastName: 'Kaya',
      email: 'mehmet@email.com', phone: '0533 222 33 44',
      birthDate: DateTime(1988, 3, 22),
      testDate: DateTime(2024, 11, 11, 9, 15),
      mainType: 8, wingType: 7,
      scores: [14, 12, 18, 10, 20, 16, 22, 36, 15],
      consultantNote: null,
      sectionAnswers: _generateAnswers(),
    ),
    AdminUser(
      id: '003',
      firstName: 'Zeynep', lastName: 'Demir',
      email: 'zeynep@email.com', phone: '0534 333 44 55',
      birthDate: DateTime(1995, 8, 7),
      testDate: DateTime(2024, 11, 11, 16, 45),
      mainType: 4, wingType: 5,
      scores: [12, 15, 14, 32, 24, 10, 18, 8, 20],
      consultantNote: null,
      sectionAnswers: _generateAnswers(),
    ),
    AdminUser(
      id: '004',
      firstName: 'Ali', lastName: 'Şahin',
      email: 'ali@email.com', phone: '0535 444 55 66',
      birthDate: DateTime(1985, 12, 1),
      testDate: DateTime(2024, 11, 12, 11, 0),
      mainType: 1, wingType: 9,
      scores: [38, 14, 16, 10, 18, 22, 12, 8, 20],
      consultantNote: 'Mükemmeliyetçi yapı baskın.',
      sectionAnswers: _generateAnswers(),
    ),
    AdminUser(
      id: '005',
      firstName: 'Fatma', lastName: 'Çelik',
      email: 'fatma@email.com', phone: '0536 555 66 77',
      birthDate: DateTime(1992, 6, 18),
      testDate: DateTime(2024, 11, 12, 15, 20),
      mainType: 6, wingType: 5,
      scores: [16, 18, 14, 12, 22, 35, 10, 8, 15],
      consultantNote: null,
      sectionAnswers: _generateAnswers(),
    ),
    AdminUser(
      id: '006',
      firstName: 'Can', lastName: 'Arslan',
      email: 'can@email.com', phone: '0537 666 77 88',
      birthDate: DateTime(1997, 2, 28),
      testDate: DateTime(2024, 11, 13, 10, 5),
      mainType: 7, wingType: 6,
      scores: [10, 14, 20, 12, 16, 18, 37, 8, 22],
      consultantNote: null,
      sectionAnswers: _generateAnswers(),
    ),
  ];

  static Map<String, int> _generateAnswers() {
    final map = <String, int>{};
    for (int s = 0; s < 8; s++) {
      for (int r = 0; r < 9; r++) {
        map['${s}_$r'] = [0, 1, 2, 3][DateTime.now().microsecond % 4];
      }
    }
    return map;
  }

  // Tip dağılımı
  static Map<int, int> get typeDistribution {
    final map = <int, int>{};
    for (final u in users) {
      map[u.mainType] = (map[u.mainType] ?? 0) + 1;
    }
    return map;
  }
}
