import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

/// Tela dedicada do teleprompter (modo edição).
///
/// Permite escrever/colar o roteiro e ajustar velocidade, tamanho da fonte
/// e espelhamento antes de iniciar a gravação. Funciona tanto como seção
/// própria na navegação quanto empurrada de outra tela (ex.: a partir do
/// Roteirista IA, recebendo [initialText]). Ao iniciar a gravação, abre a
/// [TeleprompterRecordingPage] em tela cheia por cima da navegação.
class TeleprompterPage extends StatefulWidget {
  final String initialText;

  const TeleprompterPage({super.key, this.initialText = ''});

  @override
  State<TeleprompterPage> createState() => _TeleprompterPageState();
}

class _TeleprompterPageState extends State<TeleprompterPage> {
  late final TextEditingController _textController;

  bool _mirrored = false;
  double _speed = 40; // pixels por segundo
  double _fontSize = 32;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _startRecording() {
    final text = _textController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escreva o roteiro antes de gravar.')),
      );
      return;
    }

    // rootNavigator garante tela cheia por cima da barra de navegação.
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => TeleprompterRecordingPage(
          text: _textController.text,
          initialSpeed: _speed,
          fontSize: _fontSize,
          mirrored: _mirrored,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Teleprompter'),
        actions: [
          IconButton(
            tooltip: 'Limpar roteiro',
            onPressed: () => _textController.clear(),
            icon: const Icon(Icons.delete_outline_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: _textController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  hintText: 'Cole ou digite o roteiro aqui...',
                  alignLabelWithHint: true,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _LabeledSlider(
              label: 'Velocidade',
              value: _speed,
              min: 10,
              max: 150,
              display: _speed.toStringAsFixed(0),
              onChanged: (v) => setState(() => _speed = v),
            ),
            _LabeledSlider(
              label: 'Tamanho da fonte',
              value: _fontSize,
              min: 18,
              max: 64,
              display: _fontSize.toStringAsFixed(0),
              onChanged: (v) => setState(() => _fontSize = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Espelhar'),
              subtitle: const Text('Para uso com vidro de teleprompter'),
              value: _mirrored,
              onChanged: (v) => setState(() => _mirrored = v),
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _startRecording,
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Iniciar modo gravação'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Slider com rótulo e valor atual à direita, reutilizado no editor.
class _LabeledSlider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final String display;
  final ValueChanged<double> onChanged;

  const _LabeledSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.display,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: theme.textTheme.bodyMedium),
            Text(display, style: theme.textTheme.labelLarge),
          ],
        ),
        Slider(value: value, min: min, max: max, onChanged: onChanged),
      ],
    );
  }
}

/// Página de gravação em tela cheia: o roteiro rola automaticamente na tela,
/// com velocidade ajustável em tempo real e espelhamento opcional.
class TeleprompterRecordingPage extends StatefulWidget {
  final String text;
  final double initialSpeed;
  final double fontSize;
  final bool mirrored;

  const TeleprompterRecordingPage({
    super.key,
    required this.text,
    required this.initialSpeed,
    required this.fontSize,
    required this.mirrored,
  });

  @override
  State<TeleprompterRecordingPage> createState() =>
      _TeleprompterRecordingPageState();
}

class _TeleprompterRecordingPageState extends State<TeleprompterRecordingPage> {
  final _scrollController = ScrollController();
  Timer? _scrollTimer;
  late double _speed;
  bool _running = true;

  @override
  void initState() {
    super.initState();
    _speed = widget.initialSpeed;
    WidgetsBinding.instance.addPostFrameCallback((_) => _startAutoScroll());
  }

  @override
  void dispose() {
    _scrollTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _scrollTimer?.cancel();
    const tick = Duration(milliseconds: 16);
    _scrollTimer = Timer.periodic(tick, (_) {
      if (!_scrollController.hasClients || !_running) return;
      final delta = _speed * tick.inMilliseconds / 1000;
      final next = _scrollController.offset + delta;
      if (next >= _scrollController.position.maxScrollExtent) {
        _scrollTimer?.cancel();
        setState(() => _running = false);
        return;
      }
      _scrollController.jumpTo(next);
    });
  }

  void _togglePause() {
    setState(() => _running = !_running);
    if (_running) _startAutoScroll();
  }

  void _restart() {
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
    setState(() => _running = true);
    _startAutoScroll();
  }

  @override
  Widget build(BuildContext context) {
    final content = SingleChildScrollView(
      controller: _scrollController,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: 400,
        ),
        child: Text(
          widget.text,
          style: TextStyle(
            color: Colors.white,
            fontSize: widget.fontSize,
            height: 1.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Transform.scale(
              scaleX: widget.mirrored ? -1.0 : 1.0,
              child: content,
            ),
            // Linha-guia central (onde olhar durante a leitura).
            IgnorePointer(
              child: Center(
                child: Container(
                  height: 2,
                  color: Colors.white.withValues(alpha: 0.15),
                ),
              ),
            ),
            Positioned(
              top: AppSpacing.md,
              right: AppSpacing.md,
              child: IconButton.filledTonal(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
            Positioned(
              bottom: AppSpacing.lg,
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              child: Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () =>
                        setState(() => _speed = math.max(10, _speed - 10)),
                    icon: const Icon(Icons.remove_rounded),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Velocidade: ${_speed.toStringAsFixed(0)}',
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton.filledTonal(
                              onPressed: _togglePause,
                              icon: Icon(
                                _running
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            IconButton.filledTonal(
                              onPressed: _restart,
                              icon: const Icon(Icons.replay_rounded),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  IconButton.filledTonal(
                    onPressed: () =>
                        setState(() => _speed = math.min(150, _speed + 10)),
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
