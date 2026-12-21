import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lingomaster/data/english_data.dart';
import 'package:lingomaster/data/japanese_data.dart';
import 'package:lingomaster/models/learning_models.dart';
import 'package:lingomaster/services/progress_service.dart';
import 'package:lingomaster/services/tts_service.dart';

class SentenceBuilderScreen extends StatefulWidget {
  final CourseLang lang;
  final LevelCode level;
  final ProgressService progress;

  const SentenceBuilderScreen({
    super.key,
    required this.lang,
    required this.level,
    required this.progress,
  });

  @override
  State<SentenceBuilderScreen> createState() => _SentenceBuilderScreenState();
}

class _SentenceBuilderScreenState extends State<SentenceBuilderScreen> {
  late List<SentenceExercise> _exercises;
  int _index = 0;
  List<String> _bank = [];
  List<String> _selected = [];
  bool? _isCorrect;
  bool _showHint = false;

  @override
  void initState() {
    super.initState();
    final source = widget.lang == CourseLang.english
        ? EnglishData.sentences
        : JapaneseData.sentences;
    _exercises = source.where((s) => s.level == widget.level).toList();
    if (_exercises.isEmpty) _exercises = source;
    _prepareCurrent();
  }

  void _prepareCurrent() {
    final ex = _exercises[_index];
    final tokens = [...ex.answerTokens, ...ex.extraTokens];
    tokens.shuffle(Random(_index + ex.id.hashCode));
    setState(() {
      _bank = tokens;
      _selected = [];
      _isCorrect = null;
      _showHint = false;
    });
  }

  void _check() async {
    final ex = _exercises[_index];
    final correct = _selected.length == ex.answerTokens.length &&
        List.generate(ex.answerTokens.length, (i) => _selected[i] == ex.answerTokens[i])
            .every((e) => e);
    setState(() => _isCorrect = correct);
    if (correct) {
      await widget.progress.markCompleted(ex.id, xpReward: 20);
      if (mounted) {
        TtsService.instance.speak(
          context,
          _joinSentence(ex.answerTokens),
          locale: widget.lang.ttsLocale,
        );
      }
    }
  }

  String _joinSentence(List<String> tokens) =>
      widget.lang == CourseLang.english ? tokens.join(' ') : tokens.join('');

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ex = _exercises[_index];

    return Scaffold(
      appBar: AppBar(
        title: Text('تكوين الجمل — ${widget.lang.labelAr} ${widget.level.code}'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                value: (_index + 1) / _exercises.length,
                borderRadius: BorderRadius.circular(8),
                minHeight: 8,
              ),
              const SizedBox(height: 6),
              Text(
                'تمرين ${_index + 1} من ${_exercises.length}',
                style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
              ),
              const SizedBox(height: 16),

              // Prompt card
              Card(
                color: scheme.primaryContainer.withOpacity(0.55),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ترجم الجملة التالية بترتيب الكلمات الصحيحة:',
                        style: TextStyle(fontSize: 13),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        ex.promptAr,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      if (_showHint) ...[
                        const SizedBox(height: 8),
                        Text(
                          'تلميح النطق / الروماجي: ${ex.readingHint}',
                          style: TextStyle(fontSize: 13, color: scheme.primary),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Answer area
              const Text(
                'جملتك:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              Container(
                constraints: const BoxConstraints(minHeight: 88),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _isCorrect == null
                      ? scheme.surface
                      : _isCorrect!
                          ? Colors.green.shade50
                          : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _isCorrect == null
                        ? scheme.outlineVariant
                        : _isCorrect!
                            ? Colors.green
                            : Colors.red,
                    width: 1.5,
                  ),
                ),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _selected.isEmpty
                        ? [
                            Text(
                              'اضغط على الكلمات بالأسفل لبناء الجملة',
                              style: TextStyle(color: scheme.onSurfaceVariant),
                            ),
                          ]
                        : List.generate(_selected.length, (i) {
                            final token = _selected[i];
                            return ActionChip(
                              label: Text(
                                token,
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                              onPressed: () {
                                setState(() {
                                  _selected.removeAt(i);
                                  _bank.add(token);
                                  _isCorrect = null;
                                });
                              },
                            );
                          }),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Word bank
              const Text(
                'الكلمات المتاحة:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(_bank.length, (i) {
                        final token = _bank[i];
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          ),
                          onPressed: () {
                            setState(() {
                              _bank.removeAt(i);
                              _selected.add(token);
                              _isCorrect = null;
                            });
                          },
                          child: Text(token, style: const TextStyle(fontSize: 16)),
                        );
                      }),
                    ),
                  ),
                ),
              ),

              if (_isCorrect != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: _isCorrect! ? Colors.green.shade100 : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _isCorrect! ? Icons.check_circle : Icons.error,
                        color: _isCorrect! ? Colors.green.shade800 : Colors.red.shade800,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _isCorrect!
                              ? 'إجابة ممتازة! (+20 XP)  ${_joinSentence(ex.answerTokens)}'
                              : 'حاول مرة أخرى. الترتيب الصحيح: ${_joinSentence(ex.answerTokens)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              Row(
                children: [
                  TextButton.icon(
                    onPressed: () => setState(() => _showHint = !_showHint),
                    icon: const Icon(Icons.lightbulb_outline),
                    label: Text(_showHint ? 'إخفاء التلميح' : 'تلميح'),
                  ),
                  const Spacer(),
                  if (_isCorrect == true && _index < _exercises.length - 1)
                    FilledButton.icon(
                      onPressed: () {
                        _index++;
                        _prepareCurrent();
                      },
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('الجملة التالية'),
                    )
                  else
                    FilledButton.icon(
                      onPressed: _selected.isEmpty ? null : _check,
                      icon: const Icon(Icons.check),
                      label: const Text('تحقّق'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
