import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

/// Envolve o conteúdo de uma tela e reproduz uma animação de entrada sempre
/// que a rota muda: a tela nova surge com um fade combinado a um leve
/// deslize de baixo para cima, dando a sensação premium de "entrar" em cada
/// seção.
///
/// Diferente de um [AnimatedSwitcher], este widget mantém apenas **um**
/// filho na árvore de cada vez — apenas re-executa a animação quando
/// [transitionKey] muda. Isso é essencial dentro do shell do go_router, cujo
/// child usa uma GlobalKey interna que não pode existir em duplicidade.
class AnimatedPageContainer extends StatefulWidget {
  final Widget child;
  final String transitionKey;

  const AnimatedPageContainer({
    super.key,
    required this.child,
    required this.transitionKey,
  });

  @override
  State<AnimatedPageContainer> createState() => _AnimatedPageContainerState();
}

class _AnimatedPageContainerState extends State<AnimatedPageContainer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.medium,
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.035),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AnimatedPageContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Rota mudou → reinicia a animação de entrada para a nova tela.
    if (oldWidget.transitionKey != widget.transitionKey) {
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
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
