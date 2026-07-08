import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/navigation/nav_items.dart';
import 'animated_page_container.dart';

/// Casca de navegação adaptativa do VisionFlow.
///
/// Em telas largas (desktop/web/tablet) exibe uma [NavigationRail] com todas
/// as seções. Em telas estreitas (celular) exibe uma [NavigationBar] com as
/// seções principais e um botão "Mais" que abre um menu com as demais —
/// evitando poluir a barra inferior com 11 itens.
class AppShell extends StatelessWidget {
  final Widget child;
  final String currentPath;
  final ValueChanged<String> onNavigate;

  const AppShell({
    super.key,
    required this.child,
    required this.currentPath,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    // Anima a troca de tela sempre que a rota muda.
    final animatedChild = AnimatedPageContainer(
      transitionKey: currentPath,
      child: child,
    );

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            _SideRail(currentPath: currentPath, onNavigate: onNavigate),
            const VerticalDivider(width: 1),
            Expanded(child: animatedChild),
          ],
        ),
      );
    }

    final primaryPaths = kPrimaryNavItems.map((e) => e.path).toList();
    final selectedIndex = primaryPaths.contains(currentPath)
        ? primaryPaths.indexOf(currentPath)
        : -1;

    return Scaffold(
      body: animatedChild,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex < 0 ? 0 : selectedIndex,
        onDestinationSelected: (index) {
          if (index < kPrimaryNavItems.length) {
            onNavigate(kPrimaryNavItems[index].path);
          } else {
            _showMoreMenu(context);
          }
        },
        destinations: [
          ...kPrimaryNavItems.map(
            (item) => NavigationDestination(
              icon: Icon(item.icon),
              selectedIcon: Icon(item.selectedIcon),
              label: item.label,
            ),
          ),
          const NavigationDestination(
            icon: Icon(Icons.more_horiz_rounded),
            label: 'Mais',
          ),
        ],
      ),
    );
  }

  void _showMoreMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: kSecondaryNavItems
              .map(
                (item) => ListTile(
                  leading: Icon(item.icon),
                  title: Text(item.label),
                  selected: item.path == currentPath,
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    onNavigate(item.path);
                  },
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _SideRail extends StatelessWidget {
  final String currentPath;
  final ValueChanged<String> onNavigate;

  const _SideRail({required this.currentPath, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final allPaths = kAllNavItems.map((e) => e.path).toList();
    final selectedIndex =
        allPaths.contains(currentPath) ? allPaths.indexOf(currentPath) : 0;
    final isExtended = MediaQuery.sizeOf(context).width >= 1200;

    return NavigationRail(
      extended: isExtended,
      minExtendedWidth: 220,
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) => onNavigate(kAllNavItems[index].path),
      leading: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
        child: SizedBox(
          width: isExtended ? null : 64,
          child: Text(
            'VisionFlow',
            textAlign: TextAlign.center,
            maxLines: isExtended ? 1 : 2,
            style: GoogleFonts.manrope(
              fontSize: isExtended ? 20 : 12,
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
      ),
      destinations: kAllNavItems
          .map(
            (item) => NavigationRailDestination(
              icon: Icon(item.icon),
              selectedIcon: Icon(item.selectedIcon),
              label: Text(item.label),
            ),
          )
          .toList(),
    );
  }
}
