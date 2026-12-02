import 'package:ankur_portfolio/constants/constants.dart';
import 'package:ankur_portfolio/providers/theme.provider.dart';
import 'package:ankur_portfolio/widgets/dialogs/theme.picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:ankur_portfolio/widgets/tooltip/side.tooltip.dart';
import 'package:provider/provider.dart';

class ActivityBar extends StatefulWidget {
  final VoidCallback onToggle;
  final VoidCallback onHomeTap;
  final bool isOpen;

  const ActivityBar({
    super.key,
    required this.onToggle,
    required this.onHomeTap,
    required this.isOpen,
  });

  @override
  State<ActivityBar> createState() => _ActivityBarState();
}

class _ActivityBarState extends State<ActivityBar> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final theme = context.watch<ThemeProvider>().currentTheme;
    return Container(
      margin: EdgeInsets.only(top: 2, left: 4, bottom: 2),
      decoration: BoxDecoration(
        color: theme.ACTIVITY_BAR_BG,
        borderRadius: BorderRadius.only(
          topLeft: ProjectBorders.layoutCornerRadius, 
          bottomLeft: ProjectBorders.layoutCornerRadius,
          topRight: widget.isOpen ? Radius.zero : ProjectBorders.layoutCornerRadius,
          bottomRight: widget.isOpen ? Radius.zero : ProjectBorders.layoutCornerRadius
        ),
        border: Border(
          bottom: BorderSide(color: Color(0xFF5b6078), width: 0.5),
          left: BorderSide(color: Color(0xFF5b6078), width: 0.5),
          top: BorderSide(color: Color(0xFF5b6078), width: 0.5),
          right: widget.isOpen ? BorderSide.none : BorderSide(color: Color(0xFF5b6078), width: 0.5),
          
        ),
      ),
      width: screenWidth * (54 / 1920),
      child: Padding(
        padding: const EdgeInsets.only(top: 10, left: 8, right: 8, bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // --- File Explorer Icon ---
            SideTooltip(
              message: "Explorer",
              child: GestureDetector(
                onTap: widget.onToggle,
                child: Icon(
                  Bootstrap.file_earmark,
                  weight: 1,
                  fill: 1,
                  color: widget.isOpen ?Colors.white : theme.ACTIVITY_BAR_ICONS,
                  size: 24,
                ),
              ),
            ),

            Gap(24),

            SideTooltip(
              message: "Terminal · ",
              messageStatus: "Build Pipeline Active",
              child: GestureDetector(
                onTap: () {},
                child: Icon(
                  Bootstrap.terminal,
                  weight: 1,
                  fill: 1,
                  color: theme.ACTIVITY_BAR_ICONS,
                  size: 24,
                ),
              ),
            ),

            const Spacer(),

            // --- Accounts / Home Icon ---
            SideTooltip(
              message: "Accounts (Home)",
              child: GestureDetector(
                onTap: widget.onHomeTap,
                child: Icon(
                  Bootstrap.person_circle,
                  weight: 1.5,
                  color: theme.ACTIVITY_BAR_ICONS,
                  size: 24,
                ),
              ),
            ),
            Gap(16),
           SideTooltip(
              message: "Switch Theme",
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => showThemePickerDialog(context),
                  child: SvgPicture.asset(
                    "assets/svg/color-swatch-svgrepo-com.svg",
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      theme.ICON_INACTIVE,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            const Gap(16),
            SideTooltip(
              message: "Settings · ",
              messageStatus: "Feature Upcoming",
              child: GestureDetector(
                onTap: widget.onHomeTap,
                child: SvgPicture.asset(
                  "assets/svg/settings01.svg",
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    theme.ACTIVITY_BAR_ICONS,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Side Tooltip Widget
