import 'package:flutter/material.dart';
import 'package:lingomaster/data/english_data.dart';
import 'package:lingomaster/data/japanese_data.dart';
import 'package:lingomaster/models/learning_models.dart';
import 'package:lingomaster/screens/quiz_screen.dart';
import 'package:lingomaster/screens/sentence_builder_screen.dart';
import 'package:lingomaster/screens/writing_practice_screen.dart';
import 'package:lingomaster/screens/writing_systems_screen.dart';
import 'package:lingomaster/services/progress_service.dart';
import 'package:lingomaster/services/tts_service.dart';

class CourseScreen extends StatefulWidget {
  final CourseLang lang;
  final ProgressService progress;

  const CourseScreen({
    super.key,
    required this.lang,
    required this.progress,
  });

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> with SingleTickerProviderStateMixin {
  LevelCode _level = LevelCode.n5;
  late TabController _tabCtrl;

  Color get _accent => widget.lang == CourseLang.english
      ? const Color(0xFF1E3A8A)
      : const Color(0xFFBE123C);

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEn = widget.lang == CourseLang.english;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEn ? 'كورس اللغة الإنجليزية' : 'كورس اللغة اليابانية'),
        bottom: TabBar(
          controller: _tabCtrl,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            const Tab(icon: Icon(Icons.menu_book), text: 'المفردات'),
            const Tab(icon: Icon(Icons.rule), text: 'القواعد'),
            const Tab(icon: Icon(Icons.auto_stories), text: 'القراءة'),
            Tab(
              icon: const Icon(Icons.draw),
              text: isEn ? 'الحروف' : 'الكتابة',
            ),
            const Tab(icon: Icon(Icons.quiz), text: 'التمارين'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Level selector N5 - N1
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: _accent.withOpacity(0.06),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: LevelCode.values.map((lvl) {
                      final selected = _level == lvl;
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: ChoiceChip(
                          label: Text(
                            isEn ? '${lvl.code} (${lvl.cefrHint})' : lvl.code,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: selected ? Colors.white : null,
                            ),
                          ),
                          selected: selected,
                          selectedColor: _accent,
                          onSelected: (_) => setState(() => _level = lvl),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _level.titleAr,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _accent,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabCtrl,
              children: [
                _buildVocabTab(),
                _buildGrammarTab(),
                _buildReadingTab(),
                isEn
                    ? _buildEnglishAlphabetTab()
                    : WritingSystemsView(
                        progress: widget.progress,
                        selectedLevel: _level,
                      ),
                _buildPracticeTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabTab() {
    final all = widget.lang == CourseLang.english ? EnglishData.vocab : JapaneseData.vocab;
    final list = all.where((v) => v.level == _level).toList();
    final scheme = Theme.of(context).colorScheme;

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (context, i) {
        final v = list[i];
        final done = widget.progress.isCompleted(v.id);
        final saved = widget.progress.isBookmarked(v.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Chip(
                      label: Text(v.category, style: const TextStyle(fontSize: 11)),
                      visualDensity: VisualDensity.compact,
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: 'حفظ في المفضلة',
                      icon: Icon(
                        saved ? Icons.bookmark : Icons.bookmark_border,
                        color: saved ? Colors.amber.shade700 : null,
                      ),
                      onPressed: () => widget.progress.toggleBookmark(v.id),
                    ),
                    IconButton(
                      tooltip: 'استماع للنطق',
                      icon: const Icon(Icons.volume_up),
                      onPressed: () => TtsService.instance.speak(
                        context,
                        v.term,
                        locale: widget.lang.ttsLocale,
                      ),
                    ),
                    IconButton(
                      tooltip: 'تحديد كمُتقَن',
                      icon: Icon(
                        done ? Icons.check_circle : Icons.check_circle_outline,
                        color: done ? Colors.green.shade600 : null,
                      ),
                      onPressed: () => widget.progress.toggleCompleted(v.id, xpReward: 10),
                    ),
                  ],
                ),
                Text(
                  v.term,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  '${v.reading}  •  ${v.meaningAr}',
                  style: TextStyle(fontSize: 15, color: _accent, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(v.example, style: const TextStyle(fontWeight: FontWeight.w600)),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.volume_up_outlined, size: 18),
                            onPressed: () => TtsService.instance.speak(
                              context,
                              v.example,
                              locale: widget.lang.ttsLocale,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        v.exampleReading,
                        style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                      ),
                      Text(v.exampleAr, style: const TextStyle(fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGrammarTab() {
    final all = widget.lang == CourseLang.english ? EnglishData.grammar : JapaneseData.grammar;
    final list = all.where((g) => g.level == _level).toList();
    final scheme = Theme.of(context).colorScheme;

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (context, i) {
        final g = list[i];
        final done = widget.progress.isCompleted(g.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        g.title,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        done ? Icons.check_circle : Icons.check_circle_outline,
                        color: done ? Colors.green.shade600 : null,
                      ),
                      onPressed: () => widget.progress.toggleCompleted(g.id, xpReward: 20),
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      g.formula,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _accent,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                Text(g.explanationAr, style: const TextStyle(fontSize: 14, height: 1.5)),
                const SizedBox(height: 10),
                const Text('أمثلة:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                ...g.examples.map(
                  (ex) => Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest.withOpacity(0.45),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(ex.text, style: const TextStyle(fontWeight: FontWeight.w600)),
                              Text(
                                ex.reading,
                                style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                              ),
                              Text(ex.translationAr, style: const TextStyle(fontSize: 13)),
                            ],
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.volume_up, size: 20),
                          onPressed: () => TtsService.instance.speak(
                            context,
                            ex.text,
                            locale: widget.lang.ttsLocale,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReadingTab() {
    final all = widget.lang == CourseLang.english ? EnglishData.readings : JapaneseData.readings;
    final list = all.where((r) => r.level == _level).toList();
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (context, i) => _ReadingCard(
        passage: list[i],
        lang: widget.lang,
        progress: widget.progress,
      ),
    );
  }

  Widget _buildEnglishAlphabetTab() {
    final scheme = Theme.of(context).colorScheme;
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 120,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemCount: EnglishData.alphabet.length,
      itemBuilder: (context, i) {
        final letter = EnglishData.alphabet[i];
        final done = widget.progress.isCompleted('write_en_${letter.upper}');
        return InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {
            final practiceChars = EnglishData.alphabet
                .map(
                  (l) => PracticeChar(
                    id: 'en_${l.upper}',
                    symbol: l.upper,
                    reading: '${l.upper} ${l.lower} — ${l.nameAr}',
                    meaningAr: 'الصوت: ${l.soundAr}  •  مثال: ${l.exampleWord} (${l.exampleAr})',
                    locale: 'en-US',
                  ),
                )
                .toList();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => WritingPracticeScreen(
                  chars: practiceChars,
                  initialIndex: i,
                  progress: widget.progress,
                  title: 'كتابة الحروف الإنجليزية',
                ),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: done ? Colors.green.shade50 : scheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: done ? Colors.green.shade400 : scheme.outlineVariant,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${letter.upper}${letter.lower}',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: _accent,
                  ),
                ),
                Text(
                  letter.nameAr,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                Text(
                  letter.exampleWord,
                  style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPracticeTab() {
    final bestScore =
        widget.progress.getBestScore('${widget.lang.name}_${_level.name}');
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ActionCard(
          icon: Icons.sort_by_alpha,
          color: _accent,
          title: 'تدريب تكوين الجمل',
          subtitle: widget.lang == CourseLang.english
              ? 'تعلّم ترتيب الكلمات الإنجليزية لبناء جمل صحيحة لمستوى ${_level.code}.'
              : 'تعلّم بناء الجمل اليابانية مع الأدوات والروماجي لمستوى ${_level.code}.',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => SentenceBuilderScreen(
                lang: widget.lang,
                level: _level,
                progress: widget.progress,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _ActionCard(
          icon: Icons.quiz,
          color: const Color(0xFF0F766E),
          title: 'اختبار الترجمة والفهم',
          subtitle:
              'اختبار تفاعلي في كلمات وقراءة مستوى ${_level.code} — أفضل نتيجة: $bestScore/9',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => QuizScreen(
                lang: widget.lang,
                level: _level,
                progress: widget.progress,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _ActionCard(
          icon: Icons.brush,
          color: Colors.deepPurple,
          title: widget.lang == CourseLang.english
              ? 'لوحة التدريب على كتابة الحروف'
              : 'لوحة رسم الهيراجانا والكاتاكانا والكانجي',
          subtitle: 'ارسم الحروف فوق دليل شفاف وتدرّب على النطق والخط الصحيح.',
          onTap: () => _tabCtrl.animateTo(3),
        ),
      ],
    );
  }
}

class _ReadingCard extends StatefulWidget {
  final ReadingPassage passage;
  final CourseLang lang;
  final ProgressService progress;

  const _ReadingCard({
    required this.passage,
    required this.lang,
    required this.progress,
  });

  @override
  State<_ReadingCard> createState() => _ReadingCardState();
}

class _ReadingCardState extends State<_ReadingCard> {
  bool _showTranslation = false;
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final p = widget.passage;
    final scheme = Theme.of(context).colorScheme;
    final done = widget.progress.isCompleted(p.id);

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    p.title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  tooltip: 'استماع للنص',
                  icon: const Icon(Icons.volume_up),
                  onPressed: () => TtsService.instance.speak(
                    context,
                    p.content,
                    locale: widget.lang.ttsLocale,
                    rate: 0.42,
                  ),
                ),
                if (done) Icon(Icons.check_circle, color: Colors.green.shade600),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Text(
                  p.content,
                  style: const TextStyle(fontSize: 16, height: 1.6),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => setState(() => _showTranslation = !_showTranslation),
              icon: Icon(_showTranslation ? Icons.visibility_off : Icons.translate),
              label: Text(_showTranslation ? 'إخفاء الترجمة والقراءة' : 'عرض القراءة والترجمة العربية'),
            ),
            if (_showTranslation) ...[
              Text(
                'النطق: ${p.reading}',
                style: TextStyle(fontSize: 13, color: scheme.primary),
              ),
              const SizedBox(height: 4),
              Text(p.translationAr, style: const TextStyle(fontSize: 14, height: 1.5)),
            ],
            const Divider(height: 24),
            Text(
              'سؤال الفهم: ${p.questionAr}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            ...List.generate(p.options.length, (i) {
              Color? bg;
              if (_selected != null) {
                if (i == p.correctIndex) {
                  bg = Colors.green.shade100;
                } else if (i == _selected) {
                  bg = Colors.red.shade100;
                }
              }
              return Container(
                margin: const EdgeInsets.only(bottom: 6),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    setState(() => _selected = i);
                    if (i == p.correctIndex) {
                      widget.progress.markCompleted(p.id, xpReward: 25);
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: bg ?? scheme.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                    child: Text(p.options[i]),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: color.withOpacity(0.14),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
