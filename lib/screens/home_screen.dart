import 'package:flutter/material.dart';
import 'package:lingomaster/data/english_data.dart';
import 'package:lingomaster/data/japanese_data.dart';
import 'package:lingomaster/models/learning_models.dart';
import 'package:lingomaster/screens/course_screen.dart';
import 'package:lingomaster/screens/dictionary_screen.dart';
import 'package:lingomaster/screens/quiz_screen.dart';
import 'package:lingomaster/screens/sentence_builder_screen.dart';
import 'package:lingomaster/services/progress_service.dart';

class HomeScreen extends StatefulWidget {
  final ProgressService progress;

  const HomeScreen({super.key, required this.progress});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final screens = [
          _DashboardView(
            progress: widget.progress,
            onOpenEnglish: () => setState(() => _tabIndex = 1),
            onOpenJapanese: () => setState(() => _tabIndex = 2),
            onOpenDictionary: () => setState(() => _tabIndex = 3),
          ),
          CourseScreen(lang: CourseLang.english, progress: widget.progress),
          CourseScreen(lang: CourseLang.japanese, progress: widget.progress),
          DictionaryScreen(progress: widget.progress),
        ];

        return Scaffold(
          body: IndexedStack(index: _tabIndex, children: screens),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tabIndex,
            onDestinationSelected: (i) => setState(() => _tabIndex = i),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'الرئيسية',
              ),
              NavigationDestination(
                icon: Icon(Icons.language_outlined),
                selectedIcon: Icon(Icons.language),
                label: 'الإنجليزية',
              ),
              NavigationDestination(
                icon: Icon(Icons.translate_outlined),
                selectedIcon: Icon(Icons.translate),
                label: 'اليابانية',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book),
                label: 'القاموس',
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DashboardView extends StatelessWidget {
  final ProgressService progress;
  final VoidCallback onOpenEnglish;
  final VoidCallback onOpenJapanese;
  final VoidCallback onOpenDictionary;

  const _DashboardView({
    required this.progress,
    required this.onOpenEnglish,
    required this.onOpenJapanese,
    required this.onOpenDictionary,
  });

  @override
  Widget build(BuildContext context) {
    final enIds = [
      ...EnglishData.vocab.map((e) => e.id),
      ...EnglishData.grammar.map((e) => e.id),
      ...EnglishData.readings.map((e) => e.id),
      ...EnglishData.sentences.map((e) => e.id),
    ];
    final jpIds = [
      ...JapaneseData.vocab.map((e) => e.id),
      ...JapaneseData.grammar.map((e) => e.id),
      ...JapaneseData.readings.map((e) => e.id),
      ...JapaneseData.sentences.map((e) => e.id),
    ];

    final enPct = progress.progressForPrefix(enIds);
    final jpPct = progress.progressForPrefix(jpIds);

    return Scaffold(
      appBar: AppBar(
        title: const Text('إتقان اللغات • EN & JP'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Stats Hero Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F766E), Color(0xFF115E59)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'رحلتك من الصفر للاحتراف',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'الإنجليزية واليابانية • مستويات N5 إلى N1 • يعمل بالكامل بدون إنترنت',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _statPill(Icons.bolt, '${progress.xp} XP', 'نقاط الخبرة'),
                    const SizedBox(width: 10),
                    _statPill(Icons.local_fire_department, '${progress.streak} يوم', 'الاستمرارية'),
                    const SizedBox(width: 10),
                    _statPill(Icons.bookmark, '${progress.bookmarkIds.length}', 'المحفوظة'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            'الكورسات الرئيسية',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          _CourseProgressCard(
            title: 'اللغة الإنجليزية (N5 – N1)',
            subtitle: '60 مفردة أساسية ومتقدمة • 15 قاعدة • قراءة • كتابة • حروف A–Z',
            color: const Color(0xFF1E3A8A),
            progress: enPct,
            completedText: '${progress.completedCount(enIds)} / ${enIds.length}',
            onTap: onOpenEnglish,
          ),
          const SizedBox(height: 12),
          _CourseProgressCard(
            title: 'اللغة اليابانية (N5 – N1)',
            subtitle: 'هيراجانا • كاتاكانا • 35 كانجي • روماجي • 60 مفردة • 15 قاعدة',
            color: const Color(0xFFBE123C),
            progress: jpPct,
            completedText: '${progress.completedCount(jpIds)} / ${jpIds.length}',
            onTap: onOpenJapanese,
          ),
          const SizedBox(height: 20),

          const Text(
            'تدريب سريع',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.4,
            children: [
              _QuickCard(
                icon: Icons.edit_note,
                color: const Color(0xFF1E3A8A),
                title: 'تكوين جمل EN',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SentenceBuilderScreen(
                      lang: CourseLang.english,
                      level: LevelCode.n5,
                      progress: progress,
                    ),
                  ),
                ),
              ),
              _QuickCard(
                icon: Icons.edit_note,
                color: const Color(0xFFBE123C),
                title: 'تكوين جمل JP',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SentenceBuilderScreen(
                      lang: CourseLang.japanese,
                      level: LevelCode.n5,
                      progress: progress,
                    ),
                  ),
                ),
              ),
              _QuickCard(
                icon: Icons.quiz,
                color: const Color(0xFF0F766E),
                title: 'اختبار ترجمة سريع',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => QuizScreen(
                      lang: CourseLang.japanese,
                      level: LevelCode.n5,
                      progress: progress,
                    ),
                  ),
                ),
              ),
              _QuickCard(
                icon: Icons.search,
                color: Colors.amber.shade800,
                title: 'بحث في القاموس',
                onTap: onOpenDictionary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statPill(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.14),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class _CourseProgressCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final double progress;
  final String completedText;
  final VoidCallback onTap;

  const _CourseProgressCard({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.progress,
    required this.completedText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: color.withOpacity(0.12),
                    child: Icon(Icons.school, color: color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text(subtitle, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                  Text(
                    completedText,
                    style: TextStyle(fontWeight: FontWeight.bold, color: color),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress,
                color: color,
                backgroundColor: color.withOpacity(0.14),
                minHeight: 7,
                borderRadius: BorderRadius.circular(6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final VoidCallback onTap;

  const _QuickCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
