import 'package:flutter/material.dart';
import 'package:lingomaster/services/progress_service.dart';
import 'package:lingomaster/services/tts_service.dart';

class PracticeChar {
  final String id;
  final String symbol;
  final String reading;
  final String meaningAr;
  final String locale;

  const PracticeChar({
    required this.id,
    required this.symbol,
    required this.reading,
    required this.meaningAr,
    required this.locale,
  });
}

class WritingPracticeScreen extends StatefulWidget {
  final List<PracticeChar> chars;
  final int initialIndex;
  final ProgressService progress;
  final String title;

  const WritingPracticeScreen({
    super.key,
    required this.chars,
    required this.initialIndex,
    required this.progress,
    required this.title,
  });

  @override
  State<WritingPracticeScreen> createState() => _WritingPracticeScreenState();
}

class _WritingPracticeScreenState extends State<WritingPracticeScreen> {
  late int _index;
  final List<List<Offset>> _strokes = [];
  List<Offset> _currentStroke = [];
  bool _showGuide = true;
  Color _brushColor = const Color(0xFF0F766E);
  double _brushWidth = 10.0;

  PracticeChar get _char => widget.chars[_index];

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, widget.chars.length - 1);
  }

  void _clear() {
    setState(() {
      _strokes.clear();
      _currentStroke = [];
    });
  }

  void _undo() {
    if (_strokes.isNotEmpty) {
      setState(() => _strokes.removeLast());
    }
  }

  void _goTo(int next) {
    if (next < 0 || next >= widget.chars.length) return;
    setState(() {
      _index = next;
      _strokes.clear();
      _currentStroke = [];
    });
  }

  Future<void> _markDone() async {
    await widget.progress.markCompleted('write_${_char.id}', xpReward: 15);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('أحسنت! تم تسجيل التدريب على "${_char.symbol}" (+15 XP)'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final done = widget.progress.isCompleted('write_${_char.id}');

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            tooltip: _showGuide ? 'إخفاء الحرف الشفاف' : 'إظهار الحرف الشفاف',
            icon: Icon(_showGuide ? Icons.visibility : Icons.visibility_off),
            onPressed: () => setState(() => _showGuide = !_showGuide),
          ),
          IconButton(
            tooltip: 'استماع للنطق',
            icon: const Icon(Icons.volume_up),
            onPressed: () => TtsService.instance.speak(
              context,
              _char.symbol,
              locale: _char.locale,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Character info card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: scheme.primaryContainer,
                      child: Text(
                        _char.symbol,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _char.reading,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            _char.meaningAr,
                            style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                    if (done)
                      Icon(Icons.check_circle, color: Colors.green.shade600, size: 28),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Drawing pad
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: scheme.outlineVariant, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: GestureDetector(
                          onPanStart: (details) {
                            setState(() {
                              _currentStroke = [details.localPosition];
                              _strokes.add(_currentStroke);
                            });
                          },
                          onPanUpdate: (details) {
                            setState(() {
                              _currentStroke.add(details.localPosition);
                            });
                          },
                          onPanEnd: (_) {
                            _currentStroke = [];
                          },
                          child: CustomPaint(
                            painter: _TracingPainter(
                              strokes: _strokes,
                              brushColor: _brushColor,
                              brushWidth: _brushWidth,
                              guideText: _showGuide ? _char.symbol : null,
                            ),
                            size: Size(constraints.maxWidth, constraints.maxHeight),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),

              // Color & brush controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      for (final c in const [
                        Color(0xFF0F766E),
                        Color(0xFF1E3A8A),
                        Color(0xFFBE123C),
                        Color(0xFF1F2937),
                      ])
                        GestureDetector(
                          onTap: () => setState(() => _brushColor = c),
                          child: Container(
                            margin: const EdgeInsets.only(left: 8),
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: _brushColor == c
                                  ? Border.all(color: Colors.amber, width: 3)
                                  : null,
                            ),
                          ),
                        ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton.tonal(
                        tooltip: 'تراجع',
                        onPressed: _strokes.isEmpty ? null : _undo,
                        icon: const Icon(Icons.undo),
                      ),
                      const SizedBox(width: 6),
                      IconButton.tonal(
                        tooltip: 'مسح اللوحة',
                        onPressed: _strokes.isEmpty ? null : _clear,
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text('سمك القلم:'),
                  Expanded(
                    child: Slider(
                      value: _brushWidth,
                      min: 4,
                      max: 20,
                      onChanged: (v) => setState(() => _brushWidth = v),
                    ),
                  ),
                ],
              ),

              // Bottom navigation + mark done
              Row(
                children: [
                  IconButton.outlined(
                    tooltip: 'السابق',
                    onPressed: _index > 0 ? () => _goTo(_index - 1) : null,
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _markDone,
                      icon: Icon(done ? Icons.check_circle : Icons.edit_note),
                      label: Text(
                        done
                            ? 'تم التدريب (${_index + 1}/${widget.chars.length})'
                            : 'أتقنت رسم الحرف (+15 XP)',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.outlined(
                    tooltip: 'التالي',
                    onPressed: _index < widget.chars.length - 1 ? () => _goTo(_index + 1) : null,
                    icon: const Icon(Icons.arrow_forward),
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

class _TracingPainter extends CustomPainter {
  final List<List<Offset>> strokes;
  final Color brushColor;
  final double brushWidth;
  final String? guideText;

  _TracingPainter({
    required this.strokes,
    required this.brushColor,
    required this.brushWidth,
    this.guideText,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw subtle grid guides
    final gridPaint = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 1.2;

    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      gridPaint,
    );
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      gridPaint,
    );

    // Draw guide character
    if (guideText != null) {
      final fontSize = size.shortestSide * 0.62;
      final tp = TextPainter(
        text: TextSpan(
          text: guideText,
          style: TextStyle(
            fontSize: fontSize,
            color: Colors.grey.shade300,
            fontWeight: FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset((size.width - tp.width) / 2, (size.height - tp.height) / 2),
      );
    }

    // Draw user strokes
    final paint = Paint()
      ..color = brushColor
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = brushWidth
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      if (stroke.length == 1) {
        canvas.drawCircle(stroke.first, brushWidth / 2, paint..style = PaintingStyle.fill);
        paint.style = PaintingStyle.stroke;
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (var i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TracingPainter oldDelegate) => true;
}
