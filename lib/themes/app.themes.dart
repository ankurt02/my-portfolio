import 'package:flutter/material.dart';

enum APP_THEME_TYPE {
  VS_CODE,
  MODERN_UI,
  DARK_THEME,
  HALLOWEEN_THEME,
  LIGHT_THEME,
}

class AppThemePalette {
  final APP_THEME_TYPE TYPE;
  final String THEME_NAME;
  final String THEME_SUBTITLE;
  final Brightness BRIGHTNESS;

  // --- FONTS ---
  final String PRIMARY_FONT;
  final String CODE_FONT;

  // --- LAYOUT BACKGROUNDS ---
  final Color SHELL_BG;
  final Color ACTIVITY_BAR_BG;
  final Color EXPLORER_BG;
  final Color EDITOR_BG;
  final Color TASK_BAR_BG;
  final Color STATUS_BAR_BG;
  final Color TAB_BAR_BG;
  final Color TAB_ACTIVE_BG;
  final Color TAB_INACTIVE_BG;
  final Color TERMINAL_BG;
  final Color TERMINAL_PANEL_BG;

  // --- SURFACES & CONTAINERS ---
  final Color CARD_BG;
  final Color DIALOG_BG;
  final Color HOVER_BG;
  final Color BORDER_COLOR;

  // --- ACCENTS ---
  final Color PRIMARY_ACCENT;
  final Color SECONDARY_ACCENT;

  // --- TEXT COLORS ---
  final Color TEXT_PRIMARY;
  final Color TEXT_SECONDARY;
  final Color TEXT_MUTED;
  final Color TERMINAL_PROMPT_COLOR;

  // --- ICON COLORS ---
  final Color ICON_ACTIVE;
  final Color ICON_INACTIVE;
  final dynamic ACTIVITY_BAR_ICONS;
  final Color GRADIENT_BUTTON_ICON;

  // --- THEME PICKER DESIGN ---
  final Color THEME_NAME_COLOR;
  final Color THEME_DESC_COLOR;
  final Color THEME_SELECT_BOUNDARY;
  final Color THEME_SELECT_CHECK;
  final Color THEME_ACTIVE;
  final Color THEME_INACTIVE;

  // --- THEME PALETTE COLORS ---
  final Color PALETTE_1;
  final Color PALETTE_2;
  final Color PALETTE_3;

  const AppThemePalette({
    required this.TYPE,
    required this.THEME_NAME,
    required this.THEME_SUBTITLE,
    required this.BRIGHTNESS,
    required this.PRIMARY_FONT,
    required this.CODE_FONT,
    required this.SHELL_BG,
    required this.ACTIVITY_BAR_BG,
    required this.EXPLORER_BG,
    required this.EDITOR_BG,
    required this.TASK_BAR_BG,
    required this.STATUS_BAR_BG,
    required this.TAB_BAR_BG,
    required this.TAB_ACTIVE_BG,
    required this.TAB_INACTIVE_BG,
    required this.TERMINAL_BG,
    required this.TERMINAL_PANEL_BG,
    required this.CARD_BG,
    required this.DIALOG_BG,
    required this.HOVER_BG,
    required this.BORDER_COLOR,
    required this.PRIMARY_ACCENT,
    required this.SECONDARY_ACCENT,
    required this.TEXT_PRIMARY,
    required this.TEXT_SECONDARY,
    required this.TEXT_MUTED,
    required this.TERMINAL_PROMPT_COLOR,
    required this.ICON_ACTIVE,
    required this.ICON_INACTIVE,
    required this.ACTIVITY_BAR_ICONS,
    required this.GRADIENT_BUTTON_ICON,
    required this.THEME_ACTIVE,
    required this.THEME_DESC_COLOR,
    required this.THEME_INACTIVE,
    required this.THEME_NAME_COLOR,
    required this.THEME_SELECT_BOUNDARY,
    required this.THEME_SELECT_CHECK,
    required this.PALETTE_1,
    required this.PALETTE_2,
    required this.PALETTE_3,
  });

  ThemeData toMaterialTheme() {
    return ThemeData(
      brightness: BRIGHTNESS,
      scaffoldBackgroundColor: SHELL_BG, // <-- Fixes gap color globally
      canvasColor: SHELL_BG,
      fontFamily: PRIMARY_FONT,
      colorScheme: ColorScheme(
        brightness: BRIGHTNESS,
        primary: PRIMARY_ACCENT,
        onPrimary: BRIGHTNESS == Brightness.dark ? Colors.white : Colors.black,
        secondary: SECONDARY_ACCENT,
        onSecondary:
            BRIGHTNESS == Brightness.dark ? Colors.white : Colors.black,
        error: const Color(0xFFEF4444),
        onError: Colors.white,
        surface: CARD_BG,
        onSurface: TEXT_PRIMARY,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: TEXT_PRIMARY, fontFamily: PRIMARY_FONT),
        bodyMedium: TextStyle(color: TEXT_PRIMARY, fontFamily: PRIMARY_FONT),
        bodySmall: TextStyle(color: TEXT_SECONDARY, fontFamily: PRIMARY_FONT),
        titleLarge: TextStyle(color: TEXT_PRIMARY, fontFamily: PRIMARY_FONT),
        titleMedium: TextStyle(color: TEXT_PRIMARY, fontFamily: PRIMARY_FONT),
      ),
      iconTheme: IconThemeData(color: ICON_INACTIVE),
      dividerColor: BORDER_COLOR,
    );
  }
}

class AppThemes {
  // 1. MODERN UI
  static const AppThemePalette MODERN_UI = AppThemePalette(
    TYPE: APP_THEME_TYPE.MODERN_UI,
    THEME_NAME: 'MODERN UI',
    THEME_SUBTITLE: 'Sleek slate surfaces with indigo & cyan accents',
    BRIGHTNESS: Brightness.dark,
    PRIMARY_FONT: 'Inter',
    CODE_FONT: 'Courier',
    SHELL_BG: Color(0xFF060A14),
    ACTIVITY_BAR_BG: Color(0xFF0B1120),
    EXPLORER_BG: Color(0xFF0F172A),
    EDITOR_BG: Color(0xFF111827),
    TASK_BAR_BG: Color(0xFF060A14),
    STATUS_BAR_BG: Color(0xFF0B1120),
    TAB_BAR_BG: Color(0xFF0F172A),
    TAB_ACTIVE_BG: Color(0xFF111827),
    TAB_INACTIVE_BG: Color(0xFF0F172A),
    TERMINAL_BG: Color(0xFF090E1A),
    TERMINAL_PANEL_BG: Color(0xFF0F172A),
    CARD_BG: Color(0xFF1E293B),
    DIALOG_BG: Color(0xFF151F32),
    HOVER_BG: Color(0xFF26354D),
    BORDER_COLOR: Color(0xFF334155),
    PRIMARY_ACCENT: Color(0xFF6366F1),
    SECONDARY_ACCENT: Color(0xFF22D3EE),
    TEXT_PRIMARY: Color(0xFFF8FAFC),
    TEXT_SECONDARY: Color(0xFFCBD5E1),
    TEXT_MUTED: Color(0xFF64748B),
    TERMINAL_PROMPT_COLOR: Color(0xFF38BDF8),
    ICON_ACTIVE: Color(0xFFFFFFFF),
    ICON_INACTIVE: Color(0xFF94A3B8),
    ACTIVITY_BAR_ICONS: Color(0xFF6E738D),
    GRADIENT_BUTTON_ICON: Color(0xFF6E738D),
    THEME_ACTIVE: Color(0xFF6E738D),
    THEME_DESC_COLOR: Color(0xFF6E738D),
    THEME_INACTIVE: Color(0xFF6E738D),
    THEME_NAME_COLOR: Color(0xFF6E738D),
    THEME_SELECT_BOUNDARY: Color(0xFF6E738D),
    THEME_SELECT_CHECK: Color(0xFF6E738D),
    PALETTE_1: Color(0xFFF8FAFC),
    PALETTE_2: Color(0xFF090E1A),
    PALETTE_3: Color(0xFF6E738D),
  );

  // 2. DARK THEME
  static const AppThemePalette DARK_THEME = AppThemePalette(
    TYPE: APP_THEME_TYPE.DARK_THEME,
    THEME_NAME: 'DARK THEME',
    THEME_SUBTITLE: 'Classic high-contrast carbon dark',
    BRIGHTNESS: Brightness.dark,
    PRIMARY_FONT: 'Roboto',
    CODE_FONT: 'Courier',
    SHELL_BG: Color(0xFF0A0A0A),
    ACTIVITY_BAR_BG: Color(0xFF181818),
    EXPLORER_BG: Color(0xFF1F1F1F),
    EDITOR_BG: Color(0xFF121212),
    TASK_BAR_BG: Color(0xFF0A0A0A),
    STATUS_BAR_BG: Color(0xFF007ACC),
    TAB_BAR_BG: Color(0xFF181818),
    TAB_ACTIVE_BG: Color(0xFF121212),
    TAB_INACTIVE_BG: Color(0xFF1E1E1E),
    TERMINAL_BG: Color(0xFF0D0D0D),
    TERMINAL_PANEL_BG: Color(0xFF181818),
    CARD_BG: Color(0xFF1E1E1E),
    DIALOG_BG: Color(0xFF1C1C1C),
    HOVER_BG: Color(0xFF2A2D2E),
    BORDER_COLOR: Color(0xFF3A3A3A),
    PRIMARY_ACCENT: Color(0xFF007ACC),
    SECONDARY_ACCENT: Color(0xFF4EC9B0),
    TEXT_PRIMARY: Color(0xFFE5E5E5),
    TEXT_SECONDARY: Color(0xFFCCCCCC),
    TEXT_MUTED: Color(0xFF858585),
    TERMINAL_PROMPT_COLOR: Color(0xFF4AF626),
    ICON_ACTIVE: Color(0xFFFFFFFF),
    ICON_INACTIVE: Color(0xFF9E9E9E),
    ACTIVITY_BAR_ICONS: Color(0xFF6E738D),
    GRADIENT_BUTTON_ICON: Color(0xFF6E738D),
    THEME_ACTIVE: Color(0xFF6E738D),
    THEME_DESC_COLOR: Color(0xFF6E738D),
    THEME_INACTIVE: Color(0xFF6E738D),
    THEME_NAME_COLOR: Color(0xFF6E738D),
    THEME_SELECT_BOUNDARY: Color(0xFF6E738D),
    THEME_SELECT_CHECK: Color(0xFF6E738D),
    PALETTE_1: Color(0xFF007ACC),
    PALETTE_2: Color(0xFF1C1C1C),
    PALETTE_3: Color(0xFF6E738D),
  );

  // 3. CURRENT THEME (existing midnight blue palette - Catppuccin Macchiato)
  static const AppThemePalette VS_CODE = AppThemePalette(
    TYPE: APP_THEME_TYPE.VS_CODE,
    THEME_NAME: 'VS_CODE',
    THEME_SUBTITLE: 'Original midnight blue portfolio palette',
    BRIGHTNESS: Brightness.dark,
    PRIMARY_FONT: 'Roboto',
    CODE_FONT: 'Courier',
    SHELL_BG: Color(0xFF181926),
    ACTIVITY_BAR_BG: Color(0xFF181926),
    EXPLORER_BG: Color(0xFF1E2030),
    EDITOR_BG: Color(0xFF181926),
    TASK_BAR_BG: Color(0xFF181926),
    STATUS_BAR_BG: Color(0xFF181926),
    TAB_BAR_BG: Color(0xFF1E2030),
    TAB_ACTIVE_BG: Color(0xFF24273A),
    TAB_INACTIVE_BG: Color(0xFF1E2030),
    TERMINAL_BG: Color(0xFF151515),
    TERMINAL_PANEL_BG: Color(0xFF1E1E1E),
    CARD_BG: Color(0xFF1E2030),
    DIALOG_BG: Color(0xFF1E2030),
    HOVER_BG: Color(0xFF363A4F),
    BORDER_COLOR: Color(0xFF5B6078),
    PRIMARY_ACCENT: Color(0xFF8AADF4),
    SECONDARY_ACCENT: Color(0xFFB7BDF8),
    TEXT_PRIMARY: Color(0xFFC6A0F6),
    TEXT_SECONDARY: Color(0xFFD8E1EC),
    TEXT_MUTED: Color(0xFF8087A2),
    TERMINAL_PROMPT_COLOR: Color(0xFF4AF626),
    ICON_ACTIVE: Color(0xFFFFFFFF),
    ICON_INACTIVE: Color(0xFFEEEEEE),
    ACTIVITY_BAR_ICONS: Color(0xFF6E738D),
    GRADIENT_BUTTON_ICON: Color(0xFF6E738D),
    THEME_ACTIVE: Color(0xFFCBCEDC),
    THEME_DESC_COLOR: Color(0xFF6E738D),
    THEME_INACTIVE: Color(0xFF6E738D),
    THEME_NAME_COLOR: Color(0xFF6E738D),
    THEME_SELECT_BOUNDARY: Color(0xFFC6A0F6),
    THEME_SELECT_CHECK: Color(0xFFEED49F),
    PALETTE_1: Color(0xFFC6A0F6),
    PALETTE_2: Color(0xFF1E2030),
    PALETTE_3: Color(0xFFEED49F),
  );

  // 4. HALLOWEEN THEME
  static const AppThemePalette HALLOWEEN_THEME = AppThemePalette(
    TYPE: APP_THEME_TYPE.HALLOWEEN_THEME,
    THEME_NAME: 'HALLOWEEN',
    THEME_SUBTITLE: 'Spooky purple shadows & pumpkin orange glow',
    BRIGHTNESS: Brightness.dark,
    PRIMARY_FONT: 'Roboto',
    CODE_FONT: 'Courier',
    SHELL_BG: Color(0xFF0A060E),
    ACTIVITY_BAR_BG: Color(0xFF140D1B),
    EXPLORER_BG: Color(0xFF1B1224),
    EDITOR_BG: Color(0xFF120B18),
    TASK_BAR_BG: Color(0xFF140D1B),
    STATUS_BAR_BG: Color(0xFFFF7518),
    TAB_BAR_BG: Color(0xFF1B1224),
    TAB_ACTIVE_BG: Color(0xFF120B18),
    TAB_INACTIVE_BG: Color(0xFF21162C),
    TERMINAL_BG: Color(0xFF0D0812),
    TERMINAL_PANEL_BG: Color(0xFF1B1224),
    CARD_BG: Color(0xFF231730),
    DIALOG_BG: Color(0xFF1E1329),
    HOVER_BG: Color(0xFF322145),
    BORDER_COLOR: Color(0xFF4A2C63),
    PRIMARY_ACCENT: Color(0xFFFF7518),
    SECONDARY_ACCENT: Color(0xFF9D4EDD),
    TEXT_PRIMARY: Color(0xFFF5EFE6),
    TEXT_SECONDARY: Color(0xFFD6C7E3),
    TEXT_MUTED: Color(0xFF8E7AA3),
    TERMINAL_PROMPT_COLOR: Color(0xFF7CFC00),
    ICON_ACTIVE: Color(0xFFFF7518),
    ICON_INACTIVE: Color(0xFFCBB8DE),
    ACTIVITY_BAR_ICONS: Color(0xFF6E738D),
    GRADIENT_BUTTON_ICON: Color(0xFF6E738D),
    THEME_ACTIVE: Color(0xFF6E738D),
    THEME_DESC_COLOR: Color(0xFF6E738D),
    THEME_INACTIVE: Color(0xFF6E738D),
    THEME_NAME_COLOR: Color(0xFF6E738D),
    THEME_SELECT_BOUNDARY: Color(0xFF6E738D),
    THEME_SELECT_CHECK: Color(0xFF6E738D),
    PALETTE_1: Color(0xFFFF7518),
    PALETTE_2: Color(0xFF1B1224),
    PALETTE_3: Color(0xFF7CFC00),
  );

  // 5. LIGHT THEME (Minimalistic Monochrome)
  static const AppThemePalette LIGHT_THEME = AppThemePalette(
    TYPE: APP_THEME_TYPE.LIGHT_THEME,
    THEME_NAME: 'LIGHT MINIMAL',
    THEME_SUBTITLE: 'Clean monochrome shades of white, grey & black',
    BRIGHTNESS: Brightness.light,
    PRIMARY_FONT: 'Inter',
    CODE_FONT: 'Courier',
    SHELL_BG: Color(0xFFDCDCDC),
    ACTIVITY_BAR_BG: Color(0xFFECECEC),
    EXPLORER_BG: Color(0xFFF5F5F5),
    EDITOR_BG: Color(0xFFFFFFFF),
    TASK_BAR_BG: Color(0xFFE5E5E5),
    STATUS_BAR_BG: Color(0xFF1A1A1A),
    TAB_BAR_BG: Color(0xFFF2F2F2),
    TAB_ACTIVE_BG: Color(0xFFFFFFFF),
    TAB_INACTIVE_BG: Color(0xFFEAEAEA),
    TERMINAL_BG: Color(0xFFFAFAFA),
    TERMINAL_PANEL_BG: Color(0xFFF0F0F0),
    CARD_BG: Color(0xFFF7F7F7),
    DIALOG_BG: Color(0xFFFFFFFF),
    HOVER_BG: Color(0xFFE4E4E4),
    BORDER_COLOR: Color(0xFFCCCCCC),
    PRIMARY_ACCENT: Color(0xFF111111),
    SECONDARY_ACCENT: Color(0xFF525252),
    TEXT_PRIMARY: Color(0xFF141414),
    TEXT_SECONDARY: Color(0xFF4A4A4A),
    TEXT_MUTED: Color(0xFF8A8A8A),
    TERMINAL_PROMPT_COLOR: Color(0xFF111111),
    ICON_ACTIVE: Color(0xFF000000),
    ICON_INACTIVE: Color(0xFF555555),
    ACTIVITY_BAR_ICONS: Color(0xFF6E738D),
    GRADIENT_BUTTON_ICON: Color(0xFF6E738D),
    THEME_ACTIVE: Color(0xFF6E738D),
    THEME_DESC_COLOR: Color(0xFF6E738D),
    THEME_INACTIVE: Color(0xFF6E738D),
    THEME_NAME_COLOR: Color(0xFF6E738D),
    THEME_SELECT_BOUNDARY: Color(0xFF6E738D),
    THEME_SELECT_CHECK: Color(0xFF6E738D),
    PALETTE_1: Color(0xFFC6A0F6),
    PALETTE_2: Color(0xFFC6A0F6),
    PALETTE_3: Color(0xFFC6A0F6),
  );

  static const List<AppThemePalette> ALL_THEMES = [
    VS_CODE,
    MODERN_UI,
    DARK_THEME,
    HALLOWEEN_THEME,
    LIGHT_THEME,
  ];
}
