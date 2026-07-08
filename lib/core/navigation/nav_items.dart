import 'package:flutter/material.dart';

/// Descreve uma seção navegável do app (usada tanto pelo [AppShell] quanto
/// pelo router para gerar as rotas de forma consistente).
class NavItem {
  final String path;
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  const NavItem({
    required this.path,
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}

/// Todas as seções principais do VisionFlow, na ordem em que aparecem na
/// navegação lateral (desktop/tablet) e no menu "Mais" (mobile).
const List<NavItem> kPrimaryNavItems = [
  NavItem(
    path: '/dashboard',
    label: 'Dashboard',
    icon: Icons.space_dashboard_outlined,
    selectedIcon: Icons.space_dashboard_rounded,
  ),
  NavItem(
    path: '/clients',
    label: 'Clientes',
    icon: Icons.groups_outlined,
    selectedIcon: Icons.groups_rounded,
  ),
  NavItem(
    path: '/projects',
    label: 'Projetos',
    icon: Icons.folder_open_outlined,
    selectedIcon: Icons.folder_rounded,
  ),
  NavItem(
    path: '/content',
    label: 'Conteúdo',
    icon: Icons.calendar_month_outlined,
    selectedIcon: Icons.calendar_month_rounded,
  ),
  NavItem(
    path: '/ai-assistant',
    label: 'Assistente IA',
    icon: Icons.auto_awesome_outlined,
    selectedIcon: Icons.auto_awesome_rounded,
  ),
];

/// Seções adicionais, acessíveis via menu "Mais" no mobile e listadas na
/// navegação lateral completa em telas largas.
const List<NavItem> kSecondaryNavItems = [
  NavItem(
    path: '/teleprompter',
    label: 'Teleprompter',
    icon: Icons.chrome_reader_mode_outlined,
    selectedIcon: Icons.chrome_reader_mode_rounded,
  ),
  NavItem(
    path: '/financial',
    label: 'Financeiro',
    icon: Icons.payments_outlined,
    selectedIcon: Icons.payments_rounded,
  ),
  NavItem(
    path: '/equipment',
    label: 'Equipamentos',
    icon: Icons.camera_alt_outlined,
    selectedIcon: Icons.camera_alt_rounded,
  ),
  NavItem(
    path: '/location',
    label: 'Localização',
    icon: Icons.location_on_outlined,
    selectedIcon: Icons.location_on_rounded,
  ),
  NavItem(
    path: '/library',
    label: 'Biblioteca',
    icon: Icons.perm_media_outlined,
    selectedIcon: Icons.perm_media_rounded,
  ),
  NavItem(
    path: '/profile',
    label: 'Perfil',
    icon: Icons.person_outline_rounded,
    selectedIcon: Icons.person_rounded,
  ),
  NavItem(
    path: '/settings',
    label: 'Configurações',
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings_rounded,
  ),
];

const List<NavItem> kAllNavItems = [...kPrimaryNavItems, ...kSecondaryNavItems];
