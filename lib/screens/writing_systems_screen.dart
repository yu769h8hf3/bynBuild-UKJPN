import 'package:flutter/material.dart';
import 'package:lingomaster/data/japanese_data.dart';
import 'package:lingomaster/models/learning_models.dart';
import 'package:lingomaster/screens/writing_practice_screen.dart';
import 'package:lingomaster/services/progress_service.dart';
import 'package:lingomaster/services/tts_service.dart';

class WritingSystemsView extends StatefulWidget {
  final ProgressService progress;
  final LevelCode selectedLevel;

  const WritingSystemsView({
    super.key,
    required this.progress,
    required this.selectedLevel,
  });

  @override
  State<WritingSystemsView> createState() => _WritingSystemsViewState();
}

class _WritingSystemsViewState extends State<WritingSystemsView> {
  int _mode = 0; // 0: Hiragana, 1: Katakana, 2: Kanji

  void _openKanaPractice(List<KanaChar> list, int index, String title) {
    final chars = list
        .map(
          (k) => PracticeChar(
            id: '${k.type}_${k.romaji}_${k.symbol}',
            symbol: k.symbol,
            reading: '${k.romaji}  (روماجي)',
            meaningAr: 'النطق التقريبي: ${k.arabicSound}',
            locale: 'ja-JP',
          ),
        )
        .toList();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => WritingPracticeScreen(
          chars: chars,
          initialIndex: index,
          progress: widget.progress,
          title: title,
        ),
      ),
    );
  }

  void _openKanjiPractice(List<KanjiItem> list, int index) {
    final chars = list
        .map(
          (k) => PracticeChar(
            id: k.id,
            symbol: k.char,
            reading: '${k.romaji} • On: ${k.onyomi} | Kun: ${k.kunyomi}',
            meaningAr: '${k.meaningAr} — مثال: ${k.exampleWord} (${k.exampleAr})',
            locale: 'ja-JP',
          ),
        )
        .toList();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => WritingPracticeScreen(
          chars: chars,
          initialIndex: index,
          progress: widget.progress,
          title: 'رسم الكانجي (${widget.selectedLevel.code})',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final filteredKanji =
        JapaneseData.kanji.where((k) => k.level == widget.selectedLevel).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('هيراجانا')),
              ButtonSegment(value: 1, label: Text('كاتاكانا')),
              ButtonSegment(value: 2, label: Text('كانجي')),
            ],
            selected: {_mode},
            onSelectionChanged: (s) => setState(() => _mode = s.first),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            _mode == 0
                ? 'الهيراجانا (ひらがな): للكلمات اليابانية الأصلية والقواعد — اضغط على أي حرف للتدريب على رسمه مع الروماجي.'
                : _mode == 1
                    ? 'الكاتاكانا (カタカナ): للكلمات الأجنبية والأسماء المستعارة — اضغط للتدريب على الرسم والنطق.'
                    : 'الكانجي (漢字) لمستوى ${widget.selectedLevel.code}: رموز ذات معنى مع قراءة On و Kun والروماجي.',
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: _mode == 2
              ? _buildKanjiList(filteredKanji)
              : _buildKanaGrid(
                  _mode == 0 ? JapaneseData.hiragana : JapaneseData.katakana,
                  _mode == 0 ? 'رسم الهيراجانا' : 'رسم الكاتاكانا',
                ),
        ),
      ],
    );
  }

  Widget _buildKanaGrid(List<KanaChar> list, String title) {
    final scheme = Theme.of(context).colorScheme;
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 92,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.82,
      ),
      itemCount: list.length,
      itemBuilder: (context, i) {
        final k = list[i];
        final done = widget.progress.isCompleted('write_${k.type}_${k.romaji}_${k.symbol}');
        return InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => _openKanaPractice(list, i, title),
          onLongPress: () => TtsService.instance.speak(context, k.symbol, locale: 'ja-JP'),
          child: Container(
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
                  k.symbol,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                ),
                Text(
                  k.romaji,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: scheme.primary,
                  ),
                ),
                Text(
                  k.arabicSound,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 10, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildKanjiList(List<KanjiItem> list) {
    final scheme = Theme.of(context).colorScheme;
    if (list.isEmpty) {
      return const Center(child: Text('لا توجد رموز كانجي لهذا المستوى.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (context, i) {
        final k = list[i];
        final done = widget.progress.isCompleted('write_${k.id}');
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 62,
                      height: 62,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFBE123C).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        k.char,
                        style: const TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFBE123C),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            k.meaningAr,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'روماجي: ${k.romaji}',
                            style: TextStyle(fontSize: 13, color: scheme.primary),
                          ),
                          Text(
                            'On: ${k.onyomi}   |   Kun: ${k.kunyomi}',
                            style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'نطق',
                      icon: const Icon(Icons.volume_up),
                      onPressed: () =>
                          TtsService.instance.speak(context, k.exampleWord, locale: 'ja-JP'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'مثال: ${k.exampleWord}  •  ${k.exampleReading}  —  ${k.exampleAr}',
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: FilledButton.tonalIcon(
                    onPressed: () => _openKanjiPractice(list, i),
                    icon: Icon(done ? Icons.check_circle : Icons.brush),
                    label: Text(done ? 'تدرّب مجددًا' : 'تدرّب على رسم الكانجي'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
