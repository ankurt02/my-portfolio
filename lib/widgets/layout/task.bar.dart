import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:ankur_portfolio/providers/theme.provider.dart';
import 'package:provider/provider.dart';

class TaskBar extends StatefulWidget {
  const TaskBar({super.key});

  @override
  State<TaskBar> createState() => _TaskBarState();
}

class _TaskBarState extends State<TaskBar> {
  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().currentTheme;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      height: 32,
      width: screenWidth,
      decoration: BoxDecoration(color: theme.TASK_BAR_BG),

      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: SvgPicture.asset(
              "assets/svg/vscode.svg",
              height: 20,
              width: 20,
            ),
          ),

          Spacer(),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 145),
            decoration: BoxDecoration(
              color: theme.CARD_BG,
              // border: Border.all(
              //   color: theme.BORDER_COLOR,
              // ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Transform.flip(
                  flipX: true,
                  child: Icon(
                    FontAwesome.magnifying_glass_solid,
                    color: Colors.grey.shade300,
                    weight: 0.5,
                    fontWeight: FontWeight.w100,
                    size: 12,
                  ),
                ),
                Gap(14),
                Text(
                  "ankur_tiwary",
                  style: GoogleFonts.roboto(
                    color: theme.TEXT_SECONDARY,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          Spacer(),
        ],
      ),
    );
  }
}
