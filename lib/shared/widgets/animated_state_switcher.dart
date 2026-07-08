import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

/// Anima a troca entre dois estados de conteúdo de uma tela — por exemplo, do
/// empty state para a lista preenchida quando o primeiro item é adicionado.
///
/// Diferente de um [AnimatedSwitcher], este widget mantém apenas **um** filho
/// na árvore de cada vez. Em vez de empilhar o estado antigo por baixo do novo
/// durante um cross-fade (o que faz as duas telas aparecerem sobrepostas), ele
/// substitui o conteúdo imediatamente quando [stateKey] muda e reproduz uma
/// animação de **entrada** limpa (fade + leve escala) apenas para o novo
/// estado.
///
/// Enquanto [stateKey] não muda, o filho é atualizado normalmente, sem
/// reanimar.
class AnimatedStateSwitcher extends StatefulWidget {
  final Widget child;
  final Object stateKey;

  const AnimatedStateSwitcher({
    super.key,
    required this.child,
    required this.stateKey,
  });

  @override
  State<AnimatedStateSwitcher> createState() => _AnimatedStateSwitcherState();
}

class _AnimatedStateSwitcherState extends State<AnimatedStateSwitcher>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.medium,
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scale = Tween<double>(begin: 0.98, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AnimatedStateSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Estado mudou → reinicia a animação de entrada para o novo conteúdo.
    if (oldWidget.stateKey != widget.stateKey) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}
