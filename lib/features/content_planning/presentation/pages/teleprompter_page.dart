import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

/// Teleprompter para gravação: o roteiro rola automaticamente na tela em
/// velocidade ajustável, com opção de espelhamento (para uso com vidro de
/// teleprompter físico) e fonte ajustável.
class TeleprompterPage extends StatefulWidget {
  final String initialText;

  const TeleprompterPage({super.key, this.initialText = ''});

  @override
  State<TeleprompterPage> createState() => _TeleprompterPageState();
}

class _TeleprompterPageState extends State<TeleprompterPage> {
  late final TextEditingController _textController;
  final _scrollController = ScrollController();
  Timer? _scrollTimer;

  bool _isRecording = false;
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
    _scrollTimer?.cancel();
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _startRecordingMode() {
    if (_textController.text.trim().isEmpty) return;
    setState(() => _isRecording = true);
    _startAutoScroll();
  }

  void _stopRecordingMode() {
    _scrollTimer?.cancel();
    setState(() => _isRecording = false);
  }

  void _startAutoScroll() {
    _scrollTimer?.cancel();
    const tick = Duration(milliseconds: 16);
    _scrollTimer = Timer.periodic(tick, (_) {
      if (!_scrollController.hasClients) return;
      final delta = _speed * tick.inMilliseconds / 1000;
      final next = _scrollController.offset + delta;
      if (next >= _scrollController.position.maxScrollExtent) {
        _stopRecordingMode();
        return;
      }
      _scrollController.jumpTo(next);
    });
  }

  @override
  Widget build(BuildContext context) {
    return _isRecording ? _buildRecordingView() : _buildEditingView();
  }

  Widget _buildEditingView() {
    return Scaffold(
      appBar: AppBar(title: const Text('Teleprompter')),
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
            Text('Velocidade'),
            Slider(
              value: _speed,
              min: 10,
              max: 150,
              onChanged: (v) => setState(() => _speed = v),
            ),
            Text('Tamanho da fonte'),
            Slider(
              value: _fontSize,
              min: 18,
              max: 64,
              onChanged: (v) => setState(() => _fontSize = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Espelhar'),
              value: _mirrored,
              onChanged: (v) => setState(() => _mirrored = v),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed: _startRecordingMode,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Iniciar modo gravação'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordingView() {
    final content = SingleChildScrollView(
      controller: _scrollController,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: 400,
        ),
        child: Text(
          _textController.text,
          style: TextStyle(
            color: Colors.white,
            fontSize: _fontSize,
            height: 1.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _stopRecordingMode();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Stack(
            children: [
              Transform.scale(
                scaleX: _mirrored ? -1.0 : 1.0,
                child: content,
              ),
              Positioned(
                top: AppSpacing.md,
                right: AppSpacing.md,
                child: IconButton.filledTonal(
                  onPressed: _stopRecordingMode,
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
                      child: Text(
                        'Velocidade: ${_speed.toStringAsFixed(0)}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white),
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
      ),
    );
  }
}
