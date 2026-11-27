import 'package:ankur_portfolio/constants/constants.dart';
import 'package:ankur_portfolio/widgets/layout/tab.bar.dart';
// import 'package:ankur_portfolio/widgets/layout/tab_bar.dart';
import 'package:flutter/material.dart';

class EditorArea extends StatelessWidget {
  final Widget child;

  const EditorArea({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Material(
      color: const Color(0xFF181926),
      child: Container(
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.only(top: 2, left: 4, bottom: 2, right: 4),
        decoration: BoxDecoration(
          // color: const Color(0xFFFFC107),
          borderRadius: BorderRadius.all(ProjectBorders.layoutCornerRadius),
          // border: Border.all(
          //   color: Colors.yellow,
          //   width: WidthBrd().widthOfBorder
          // )
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.all(ProjectBorders.layoutCornerRadius),
          border: Border(
            bottom: BorderSide(color: Color(0xFF5b6078), width: 0.5),
            left: BorderSide(color: Color(0xFF5b6078), width: 0.5),
            top: BorderSide(color: Color(0xFF5b6078), width: 0.5),
            right: BorderSide(color: Color(0xFF5b6078), width: 0.5),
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
                color: const Color(0xFF24273A),
                child: Center(child: child),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
