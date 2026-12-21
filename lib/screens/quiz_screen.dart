import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lingomaster/data/english_data.dart';
import 'package:lingomaster/data/japanese_data.dart';
import 'package:lingomaster/models/learning_models.dart';
import 'package:lingomaster/services/progress_service.dart';
import 'package:lingomaster/services/tts_service.dart';

class QuizScreen extends StatefulWidget {
  final CourseLang lang;
  final LevelCode level;
  final ProgressService progress;

  const QuizScreen({
    super.key,
    required this.lang,
    required this.level,
    required this.progress,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<QuizQuestion> _questions;
  int _index = 0;
  int? _picked;
  int _score = 0;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _questions = _generateQuestions();
  }

  List<QuizQuestion> _generateQuestions() {
    final rng = Random();
    final allVocab =
        widget.lang == CourseLang.english ? EnglishData.vocab : JapaneseData.vocab;
    final levelVocab = allVocab.where((v) => v.level == widget.level).toList()..shuffle(rng);
    final selected = levelVocab.take(8).toList();
    final questions = <QuizQuestion>[];

    for (var i = 0; i < selected.length; i++) {
      final item = selected[i];
      final toArabic = i.isEven;
      final distractorsPool = allVocab.where((v) => v.id != item.id).toList()..shuffle(rng);
      final distractors = distractorsPool.take(3).toList();

      if (toArabic) {
        final opts = [item.meaningAr, ...distractors.map((d) => d.meaningAr)]..shuffle(rng);
        questions.add(
          QuizQuestion(
            id: 'q_${item.id}_ar',
            prompt: 'ما معنى "${item.term}"؟',
            subtitle: item.reading,
            options: opts,
            correctIndex: opts.indexOf(item.meaningAr),
            explanationAr: '${item.term} (${item.reading}) تعني: ${item.meaningAr}\nمثال: ${item.example} — ${item.exampleAr}',
            speakText: item.term,
          ),
        );
      } else {
        final opts = [item.term, ...distractors.map((d) => d.term)]..shuffle(rng);
        questions.add(
          QuizQuestion(
            id: 'q_${item.id}_tl',
            prompt: 'اختر الترجمة الصحيحة لكلمة "${item.meaningAr}":',
            subtitle: 'التصنيف: ${item.category}',
            options: opts,
            correctIndex: opts.indexOf(item.term),
            explanationAr: '${item.meaningAr} = ${item.term} (${item.reading})',
            speakText: item.term,
          ),
        );
      }
    }

    // Add 1 reading comprehension question from the same level
    final readings =
        widget.lang == CourseLang.english ? EnglishData.readings : JapaneseData.readings;
    final matchedReading = readings.where((r) => r.level == widget.level).toList();
    if (matchedReading.isNotEmpty) {
      final r = matchedReading.first;
      questions.add(
        QuizQuestion(
          id: 'q_${r.id}',
          prompt: r.questionAr,
          subtitle: r.content,
          options: r.options,
          correctIndex: r.correctIndex,
          explanationAr: 'الترجمة: ${r.translationAr}',
        ),
      );
    }

    return questions;
  }

  void _pick(int optionIndex) {
    if (_picked != null) return;
    final q = _questions[_index];
    setState(() {
      _picked = optionIndex;
      if (optionIndex == q.correctIndex) {
        _score++;
      }
    });
    if (q.speakText != null) {
      TtsService.instance.speak(context, q.speakText!, locale: widget.lang.ttsLocale);
    }
  }

  Future<void> _next() async {
    if (_index < _questions.length - 1) {
      setState(() {
        _index++;
        _picked = null;
      });
    } else {
      final earnedXp = _score * 10;
      await widget.progress.addXp(earnedXp);
      await widget.progress.recordQuizScore(
        '${widget.lang.name}_${widget.level.name}',
        _score,
      );
      setState(() => _finished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (_finished) {
      final pct = (_score / _questions.length * 100).round();
      return Scaffold(
        appBar: AppBar(title: const Text('نتيجة الاختبار')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  pct >= 70 ? Icons.emoji_events : Icons.school,
                  size: 84,
                  color: pct >= 70 ? Colors.amber.shade700 : scheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  pct >= 80
                      ? 'ممتاز جدًا! أداء احترافي'
                      : pct >= 50
                          ? 'جيد جدًا! استمر في الممارسة'
                          : 'بداية جيدة! راجع الكلمات وحاول مجددًا',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  'نتيجتك: $_score من ${_questions.length} ($pct%)',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 6),
                Text(
                  'حصلت على +${_score * 10} XP',
                  style: TextStyle(fontSize: 16, color: scheme.primary, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('العودة للكورس'),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      onPressed: () {
                        setState(() {
                          _questions = _generateQuestions();
                          _index = 0;
                          _picked = null;
                          _score = 0;
                          _finished = false;
                        });
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('اختبار جديد'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    final q = _questions[_index];
    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار الترجمة — ${widget.lang.labelAr} ${widget.level.code}'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                value: (_index + 1) / _questions.length,
                borderRadius: BorderRadius.circular(8),
                minHeight: 8,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('سؤال ${_index + 1} من ${_questions.length}'),
                  Text(
                    'النتيجة: $_score',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                color: scheme.surfaceContainerHighest.withOpacity(0.5),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.prompt,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      if (q.subtitle != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          q.subtitle!,
                          style: TextStyle(fontSize: 15, color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: q.options.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    Color? bg;
                    Color? border;
                    if (_picked != null) {
                      if (i == q.correctIndex) {
                        bg = Colors.green.shade100;
                        border = Colors.green;
                      } else if (i == _picked) {
                        bg = Colors.red.shade100;
                        border = Colors.red;
                      }
                    }
                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _pick(i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                          color: bg ?? scheme.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: border ?? scheme.outlineVariant,
                            width: border != null ? 2 : 1,
                          ),
                        ),
                        child: Text(
                          q.options[i],
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (_picked != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(q.explanationAr, style: const TextStyle(fontSize: 13)),
                ),
                FilledButton.icon(
                  onPressed: _next,
                  icon: Icon(_index == _questions.length - 1 ? Icons.done_all : Icons.arrow_forward),
                  label: Text(_index == _questions.length - 1 ? 'عرض النتيجة' : 'السؤال التالي'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
