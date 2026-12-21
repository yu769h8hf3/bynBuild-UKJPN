import 'package:flutter/material.dart';
import 'package:lingomaster/data/english_data.dart';
import 'package:lingomaster/data/japanese_data.dart';
import 'package:lingomaster/models/learning_models.dart';
import 'package:lingomaster/services/progress_service.dart';
import 'package:lingomaster/services/tts_service.dart';

class DictionaryScreen extends StatefulWidget {
  final ProgressService progress;

  const DictionaryScreen({super.key, required this.progress});

  @override
  State<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends State<DictionaryScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  String _langFilter = 'all'; // all, en, jp, saved
  LevelCode? _levelFilter;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<VocabItem> get _filtered {
    final all = [...EnglishData.vocab, ...JapaneseData.vocab];
    return all.where((item) {
      if (_langFilter == 'en' && item.lang != CourseLang.english) return false;
      if (_langFilter == 'jp' && item.lang != CourseLang.japanese) return false;
      if (_langFilter == 'saved' && !widget.progress.isBookmarked(item.id)) return false;
      if (_levelFilter != null && item.level != _levelFilter) return false;
      if (_query.isNotEmpty) {
        final q = _query.toLowerCase();
        return item.term.toLowerCase().contains(q) ||
            item.reading.toLowerCase().contains(q) ||
            item.meaningAr.toLowerCase().contains(q) ||
            item.category.toLowerCase().contains(q);
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final list = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text('القاموس الشامل (EN / JP)'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _query = v.trim()),
              decoration: InputDecoration(
                hintText: 'ابحث بالعربية أو الإنجليزية أو الروماجي...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                filled: true,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _filterChip('الكل', _langFilter == 'all', () => setState(() => _langFilter = 'all')),
                _filterChip('الإنجليزية', _langFilter == 'en', () => setState(() => _langFilter = 'en')),
                _filterChip('اليابانية', _langFilter == 'jp', () => setState(() => _langFilter = 'jp')),
                _filterChip('المحفوظة', _langFilter == 'saved', () => setState(() => _langFilter = 'saved')),
                const SizedBox(width: 8),
                ...LevelCode.values.map(
                  (lvl) => _filterChip(
                    lvl.code,
                    _levelFilter == lvl,
                    () => setState(() => _levelFilter = _levelFilter == lvl ? null : lvl),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                'النتائج: ${list.length} كلمة',
                style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
              ),
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('لا توجد كلمات مطابقة لبحثك.'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final item = list[i];
                      final saved = widget.progress.isBookmarked(item.id);
                      final badgeColor = item.lang == CourseLang.english
                          ? const Color(0xFF1E3A8A)
                          : const Color(0xFFBE123C);
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: badgeColor.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '${item.lang.shortLabel} • ${item.level.code}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: badgeColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    item.category,
                                    style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    icon: Icon(
                                      saved ? Icons.bookmark : Icons.bookmark_border,
                                      color: saved ? Colors.amber.shade700 : null,
                                    ),
                                    onPressed: () => widget.progress.toggleBookmark(item.id),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.volume_up),
                                    onPressed: () => TtsService.instance.speak(
                                      context,
                                      item.term,
                                      locale: item.lang.ttsLocale,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                item.term,
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${item.reading}  —  ${item.meaningAr}',
                                style: TextStyle(fontSize: 15, color: scheme.primary),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: scheme.surfaceContainerHighest.withOpacity(0.45),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.example, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(
                                      item.exampleReading,
                                      style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                                    ),
                                    Text(
                                      item.exampleAr,
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, bool selected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
