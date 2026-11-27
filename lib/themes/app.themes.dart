// ignore_for_file: non_constant_identifier_names, constant_identifier_names, camel_case_types

import 'package:flutter/material.dart';

enum APP_THEME_TYPE {
  VSCODE_THEME,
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

  const AppThemePalette({
    required this.TYPE,
    required this.THEME_NAME,
    required this.THEME_SUBTITLE,
    required this.BRIGHTNESS,
    required this.PRIMARY_FONT,
    required this.CODE_FONT,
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
  });

  /// Converts this palette into a Flutter Material ThemeData
  ThemeData toMaterialTheme() {
    return ThemeData(
      brightness: BRIGHTNESS,
      scaffoldBackgroundColor: EDITOR_BG,
      fontFamily: PRIMARY_FONT,
      colorScheme: ColorScheme(
        brightness: BRIGHTNESS,
        primary: PRIMARY_ACCENT,
        onPrimary: BRIGHTNESS == Brightness.dark ? Colors.white : Colors.black,
        secondary: SECONDARY_ACCENT,
        onSecondary: BRIGHTNESS == Brightness.dark ? Colors.white : Colors.black,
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
  // 1. MODERN UI THEME (Deep Slate + Crisp Indigo/Cyan)
  static const AppThemePalette MODERN_UI = AppThemePalette(
    TYPE: APP_THEME_TYPE.MODERN_UI,
    THEME_NAME: 'MODERN UI',
    THEME_SUBTITLE: 'Sleek slate surfaces with indigo & cyan accents',
    BRIGHTNESS: Brightness.dark,
    PRIMARY_FONT: 'Inter',
    CODE_FONT: 'Courier',
    ACTIVITY_BAR_BG: Color(0xFF0B1120),
    EXPLORER_BG: Color(0xFF0F172A),
    EDITOR_BG: Color(0xFF111827),
    TASK_BAR_BG: Color(0xFF0B1120),
    STATUS_BAR_BG: Color(0xFF1E293B),
    TAB_BAR_BG: Color(0xFF0F172A),
    TAB_ACTIVE_BG: Color(0xFF111827),
    TAB_INACTIVE_BG: Color(0xFF0F172A),
    TERMINAL_BG: Color(0xFF090E1A),
    TERMINAL_PANEL_BG: Color(0xFF0F172A),
    CARD_BG: Color(0xFF1E293B),
    DIALOG_BG: Color(0xFF151F32),
    HOVER_BG: Color(0xFF26354D),
    BORDER_COLOR: Color(0xFF334155),
    PRIMARY_ACCENT: Color(0xFF6366F1),   // Indigo
    SECONDARY_ACCENT: Color(0xFF22D3EE), // Cyan
    TEXT_PRIMARY: Color(0xFFF8FAFC),
    TEXT_SECONDARY: Color(0xFFCBD5E1),
    TEXT_MUTED: Color(0xFF64748B),
    TERMINAL_PROMPT_COLOR: Color(0xFF38BDF8),
    ICON_ACTIVE: Color(0xFFFFFFFF),
    ICON_INACTIVE: Color(0xFF94A3B8),
  );

  // 2. DARK THEME (Classic VS Code Pure Dark)
  static const AppThemePalette DARK_THEME = AppThemePalette(
    TYPE: APP_THEME_TYPE.DARK_THEME,
    THEME_NAME: 'DARK THEME',
    THEME_SUBTITLE: 'Classic high-contrast carbon dark',
    BRIGHTNESS: Brightness.dark,
    PRIMARY_FONT: 'Roboto',
    CODE_FONT: 'Courier',
    ACTIVITY_BAR_BG: Color(0xFF181818),
    EXPLORER_BG: Color(0xFF1F1F1F),
    EDITOR_BG: Color(0xFF121212),
    TASK_BAR_BG: Color(0xFF181818),
    STATUS_BAR_BG: Color(0xFF007ACC),
    TAB_BAR_BG: Color(0xFF181818),
    TAB_ACTIVE_BG: Color(0xFF121212),
    TAB_INACTIVE_BG: Color(0xFF1E1E1E),
    TERMINAL_BG: Color(0xFF0D0D0D),
    TERMINAL_PANEL_BG: Color(0xFF181818),
    CARD_BG: Color(0xFF1E1E1E),
    DIALOG_BG: Color(0xFF1C1C1C),
    HOVER_BG: Color(0xFF2A2D2E),
    BORDER_COLOR: Color(0xFF2E2E2E),
    PRIMARY_ACCENT: Color(0xFF007ACC),
    SECONDARY_ACCENT: Color(0xFF4EC9B0),
    TEXT_PRIMARY: Color(0xFFE5E5E5),
    TEXT_SECONDARY: Color(0xFFCCCCCC),
    TEXT_MUTED: Color(0xFF858585),
    TERMINAL_PROMPT_COLOR: Color(0xFF4AF626),
    ICON_ACTIVE: Color(0xFFFFFFFF),
    ICON_INACTIVE: Color(0xFF9E9E9E),
  );

  // 3. CURRENT THEME (Your existing Midnight Blue / Catppuccin Macchiato colors)
  static const AppThemePalette CURRENT_THEME = AppThemePalette(
    TYPE: APP_THEME_TYPE.VSCODE_THEME,
    THEME_NAME: 'CURRENT THEME',
    THEME_SUBTITLE: 'Original midnight blue portfolio palette',
    BRIGHTNESS: Brightness.dark,
    PRIMARY_FONT: 'Roboto',
    CODE_FONT: 'Courier',
    ACTIVITY_BAR_BG: Color(0xFF181926),
    EXPLORER_BG: Color(0xFF1E2030),
    EDITOR_BG: Color(0xFF24273A),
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
    BORDER_COLOR: Color(0xFF363A4F),
    PRIMARY_ACCENT: Color(0xFF007ACC),
    SECONDARY_ACCENT: Color(0xFFB7BDF8),
    TEXT_PRIMARY: Color(0xFFCAD3F5),
    TEXT_SECONDARY: Color(0xFFA5ADCB),
    TEXT_MUTED: Color(0xFF8087A2),
    TERMINAL_PROMPT_COLOR: Color(0xFF4AF626),
    ICON_ACTIVE: Color(0xFFFFFFFF),
    ICON_INACTIVE: Color(0xFFEEEEEE),
  );

  // 4. HALLOWEEN THEME (Spooky Midnight Purple + Pumpkin Orange + Toxic Green)
  static const AppThemePalette HALLOWEEN_THEME = AppThemePalette(
    TYPE: APP_THEME_TYPE.HALLOWEEN_THEME,
    THEME_NAME: 'HALLOWEEN',
    THEME_SUBTITLE: 'Spooky purple shadows & pumpkin orange glow',
    BRIGHTNESS: Brightness.dark,
    PRIMARY_FONT: 'Roboto',
    CODE_FONT: 'Courier',
    ACTIVITY_BAR_BG: Color(0xFF140D1B),
    EXPLORER_BG: Color(0xFF1B1224),
    EDITOR_BG: Color(0xFF120B18),
    TASK_BAR_BG: Color(0xFF140D1B),
    STATUS_BAR_BG: Color(0xFFFF7518), // Pumpkin Orange
    TAB_BAR_BG: Color(0xFF1B1224),
    TAB_ACTIVE_BG: Color(0xFF120B18),
    TAB_INACTIVE_BG: Color(0xFF21162C),
    TERMINAL_BG: Color(0xFF0D0812),
    TERMINAL_PANEL_BG: Color(0xFF1B1224),
    CARD_BG: Color(0xFF231730),
    DIALOG_BG: Color(0xFF1E1329),
    HOVER_BG: Color(0xFF322145),
    BORDER_COLOR: Color(0xFF4A2C63),
    PRIMARY_ACCENT: Color(0xFFFF7518),   // Pumpkin Orange
    SECONDARY_ACCENT: Color(0xFF9D4EDD), // Witch Purple
    TEXT_PRIMARY: Color(0xFFF5EFE6),     // Ghostly Off-White
    TEXT_SECONDARY: Color(0xFFD6C7E3),
    TEXT_MUTED: Color(0xFF8E7AA3),
    TERMINAL_PROMPT_COLOR: Color(0xFF7CFC00), // Toxic Slime Green
    ICON_ACTIVE: Color(0xFFFF7518),
    ICON_INACTIVE: Color(0xFFCBB8DE),
  );

  // 5. LIGHT THEME (Minimalistic Monochrome — White, Off-White, Greys, Black)
  static const AppThemePalette LIGHT_THEME = AppThemePalette(
    TYPE: APP_THEME_TYPE.LIGHT_THEME,
    THEME_NAME: 'LIGHT MINIMAL',
    THEME_SUBTITLE: 'Clean monochrome shades of white, grey & black',
    BRIGHTNESS: Brightness.light,
    PRIMARY_FONT: 'Inter',
    CODE_FONT: 'Courier',
    ACTIVITY_BAR_BG: Color(0xFFECECEC),
    EXPLORER_BG: Color(0xFFF5F5F5),      // Off-white
    EDITOR_BG: Color(0xFFFFFFFF),        // Pure White
    TASK_BAR_BG: Color(0xFFE5E5E5),
    STATUS_BAR_BG: Color(0xFF1A1A1A),    // Matte Black bar for crisp contrast
    TAB_BAR_BG: Color(0xFFF2F2F2),
    TAB_ACTIVE_BG: Color(0xFFFFFFFF),
    TAB_INACTIVE_BG: Color(0xFFEAEAEA),
    TERMINAL_BG: Color(0xFFFAFAFA),
    TERMINAL_PANEL_BG: Color(0xFFF0F0F0),
    CARD_BG: Color(0xFFF7F7F7),
    DIALOG_BG: Color(0xFFFFFFFF),
    HOVER_BG: Color(0xFFE4E4E4),
    BORDER_COLOR: Color(0xFFD6D6D6),
    PRIMARY_ACCENT: Color(0xFF111111),   // Deep Black
    SECONDARY_ACCENT: Color(0xFF525252), // Charcoal Grey
    TEXT_PRIMARY: Color(0xFF141414),
    TEXT_SECONDARY: Color(0xFF4A4A4A),
    TEXT_MUTED: Color(0xFF8A8A8A),
    TERMINAL_PROMPT_COLOR: Color(0xFF111111),
    ICON_ACTIVE: Color(0xFF000000),
    ICON_INACTIVE: Color(0xFF666666),
  );

  static const List<AppThemePalette> ALL_THEMES = [
    CURRENT_THEME,
    MODERN_UI,
    DARK_THEME,
    HALLOWEEN_THEME,
    LIGHT_THEME,
  ];
}