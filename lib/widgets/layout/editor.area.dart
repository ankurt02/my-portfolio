import 'package:ankur_portfolio/constants/constants.dart';
import 'package:ankur_portfolio/widgets/layout/tab.bar.dart';
// import 'package:ankur_portfolio/widgets/layout/tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import 'package:ankur_portfolio/providers/theme.provider.dart'; 

class EditorArea extends StatelessWidget {
  final Widget child;

  const EditorArea({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final theme = context.watch<ThemeProvider>().currentTheme;

    return Material(
      color: theme.EDITOR_BG,
      child: Container(
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.only(top: 2, left: 4, bottom: 2, right: 4),
        decoration: BoxDecoration(
          // color: const Color(0xFF24273A),
          borderRadius: BorderRadius.all(ProjectBorders.layoutCornerRadius),
          // border: Border.all(
          //   color: Colors.yellow,
          //   width: WidthBrd().widthOfBorder
          // )
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.all(ProjectBorders.layoutCornerRadius),
          border: Border(
            bottom: BorderSide(color: theme.BORDER_COLOR, width: 0.5),
            left: BorderSide(color: theme.BORDER_COLOR, width: 0.5),
            top: BorderSide(color: theme.BORDER_COLOR, width: 0.5),
            right: BorderSide(color: theme.BORDER_COLOR, width: 0.5),
          ),
        ),
        width: screenWidth * (1540 / 1920),
        child: Column(
          children: [
            // Tab bar
            const EditorTabBar(),

            // Editor content
            Expanded(
              child: Container(
                color: theme.EDITOR_BG,
                child: Center(child: child),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
