import 'package:ankur_portfolio/constants/constants.dart';
import 'package:ankur_portfolio/providers/theme.provider.dart';
import 'package:ankur_portfolio/widgets/buttons/gradient.button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class TokenCounterScreen extends StatefulWidget {
  const TokenCounterScreen({super.key});

  @override
  State<TokenCounterScreen> createState() => _TokenCounterScreenState();
}

class _TokenCounterScreenState extends State<TokenCounterScreen> {
  final String _projectUrl = Links.tokencounter;

  Future<void> _launchProjectUrl() async {
    if (!await launchUrl(
      Uri.parse(_projectUrl),
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $_projectUrl');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().currentTheme;
    return Container(
      decoration: const BoxDecoration(color: Color(0xFFE0E0E0)),
      child: Column(
        children: [
          Gap(12),
          Text(
            "LLM Token Counter",
            style: GoogleFonts.ibmPlexMono(
              color: Colors.grey.shade800,
              fontSize: 36,
              fontWeight: FontWeight.w500,
            ),
          ),
          Gap(4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Currently available for Windows (x64) only",
                style: GoogleFonts.roboto(
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey.shade800,
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/BackendIcon02.json",
                height: 120,
                width: 120,
              ),
              const Gap(18),
              Text(
                "Crafting project showcase.",
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ],
          ),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // const Gap(64),
                Spacer(),
                Text(
                  "Download the offline Windows release:",
                  style: GoogleFonts.spaceMono(
                    color: Colors.black87,
                    fontSize: 14,
                  ),
                ),
                const Gap(8),
                GradientBorderButton(
                  title: "Download Release",
                  icon: Icon(
                    Icons.file_download_rounded,
                    color: theme.GRADIENT_BUTTON_ICON,
                  ),
                  onTap: _launchProjectUrl,
                ),
                Gap(32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
