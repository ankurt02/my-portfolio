import 'package:ankur_portfolio/themes/app.themes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ankur_portfolio/providers/theme.provider.dart';

void showThemePickerDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierColor: Colors.black54,
    useRootNavigator: true,
    builder: (context) => const _ThemePickerDialog(),
  );
}

class _ThemePickerDialog extends StatelessWidget {
  const _ThemePickerDialog();

  @override
  Widget build(BuildContext context) {
    final double SCREENWIDTH = MediaQuery.of(context).size.width;
    final double SCREENHEIGHT = MediaQuery.of(context).size.height;
    final themeProvider = context.watch<ThemeProvider>();
    final activeTheme = themeProvider.currentTheme;

    return Material(
      color: Colors.transparent,
      child: Center(
        child: Container(
          // backgroundColor: activeTheme.DIALOG_BG,
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(12),
          //   side: BorderSide(color: activeTheme.BORDER_COLOR, width: 1),
          // // ),
          // height: 300,
          // width: 450,
          decoration: BoxDecoration(
            color: activeTheme.DIALOG_BG,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: activeTheme.THEME_SELECT_BOUNDARY,
              width: 1
            )
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Color Theme',
                        style: TextStyle(
                          color: activeTheme.THEME_ACTIVE,
                          fontFamily: activeTheme.PRIMARY_FONT,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.1,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, size: 18, color: activeTheme.TEXT_MUTED),
                        onPressed: () => Navigator.of(context).pop(),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Divider(color: activeTheme.THEME_SELECT_BOUNDARY, height: 1),
                  const SizedBox(height: 8),
        
                  // Theme Options List
                  ...AppThemes.ALL_THEMES.map((palette) {
                    final isSelected = palette.TYPE == activeTheme.TYPE;
        
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        hoverColor: activeTheme.HOVER_BG,
                        onTap: () {
                          context.read<ThemeProvider>().setTheme(palette);
                          Navigator.of(context).pop();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? activeTheme.HOVER_BG
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isSelected
                                  ? activeTheme.THEME_ACTIVE
                                  : Colors.transparent,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              // 3-dot color preview swatch
                              _ThemeColorPreview(palette: palette),
                              const SizedBox(width: 12),
        
                              // Theme name & subtitle
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      palette.THEME_NAME,
                                      style: TextStyle(
                                        color: activeTheme.THEME_ACTIVE,
                                        fontFamily: activeTheme.PRIMARY_FONT,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      palette.THEME_SUBTITLE,
                                      style: TextStyle(
                                        color: activeTheme.THEME_DESC_COLOR,
                                        fontFamily: activeTheme.PRIMARY_FONT,
                                        fontSize: 11.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
        
                              // Active check icon
                              if (isSelected)
                                Icon(
                                  Icons.check_circle,
                                  size: 18,
                                  color: activeTheme.THEME_SELECT_CHECK,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemeColorPreview extends StatelessWidget {
  final AppThemePalette palette;
  const _ThemeColorPreview({required this.palette});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: palette.EDITOR_BG,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: palette.BORDER_COLOR),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _dot(palette.PALETTE_3),
          const SizedBox(width: 3),
          _dot(palette.PALETTE_2),
          const SizedBox(width: 3),
          _dot(palette.PALETTE_1),
        ],
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}