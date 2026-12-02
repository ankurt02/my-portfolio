import 'package:ankur_portfolio/constants/constants.dart';
import 'package:ankur_portfolio/constants/project.colors.dart';
import 'package:ankur_portfolio/providers/tab.management.dart';
import 'package:ankur_portfolio/screens/links/socials.dart';
import 'package:ankur_portfolio/widgets/explorer%20cards/explorepanel.cardtwo.dart';
import 'package:ankur_portfolio/widgets/explorer%20cards/explorerpanel.cardone.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:ankur_portfolio/providers/theme.provider.dart';

class ExplorerPanel extends StatefulWidget {
  final List<SocialProfile> profiles;

  const ExplorerPanel({super.key, required this.profiles});

  @override
  State<ExplorerPanel> createState() => _ExplorerPanelState();
}

class _ExplorerPanelState extends State<ExplorerPanel> {
  void _handleFileTap(
    BuildContext context, {
    required String routePath,
    required String title,
    required String iconPath,
  }) {
    context.read<TabManager>().openTab(
      id: routePath,
      title: title,
      route: routePath,
      iconPath: iconPath,
    );

    context.go(routePath);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final String currentLocation = GoRouterState.of(context).uri.toString();
    final theme = context.watch<ThemeProvider>().currentTheme;

    return Container(
      margin: EdgeInsets.only(top: 2, right: 2, bottom: 2),
      decoration: BoxDecoration(
        color: theme.EXPLORER_BG,
        borderRadius: BorderRadius.only(
          topRight: ProjectBorders.layoutCornerRadius,
          bottomRight: ProjectBorders.layoutCornerRadius
        ),
        // border: Border.all(
          // color: Colors.lightGreenAccent,
        //   width: WidthBrd().widthOfBorder,
        // ),
        border: Border(
          bottom: BorderSide(color: theme.BORDER_COLOR, width: 0.5),
          right: BorderSide(color: theme.BORDER_COLOR, width: 0.5),
          top: BorderSide(color: theme.BORDER_COLOR, width: 0.5),
          left: BorderSide(color: theme.BORDER_COLOR, width: 0.3),
        )
      ),
      width: screenWidth * (280 / 1920),
      height: screenHeight - 48,
      child: SingleChildScrollView(
        child: Container(
          // color: Color(0xFF24273A),
          // decoration: BoxDecoration(
          //   border: Border.all(
          //     color: Colors.pink,
          //     width: 2
          //   )
          // ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 6, bottom: 2),
                child: Text(
                  "ankur_portfolio",
                  style: GoogleFonts.robotoFlex(
                    color: theme.TEXT_PRIMARY,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,

                  ),
                ),
              ),
              // Gap(2),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Column(
                  children: [
                    // --- ABOUT ---
                    ExplorerPanelCardOne(
                      iconName: FontAwesome.angle_down_solid,
                      tabName: 'ABOUT',
                      assetPath: 'assets/svg/folder.svg',
                      children: [
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/html5.svg",
                          tabName: "index.html",
                          isSelected: currentLocation == "/about/index.html",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/about/index.html',
                                title: 'index.html',
                                iconPath: 'assets/svg/html5.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/css.svg",
                          tabName: "skills.css",
                          isSelected: currentLocation == "/about/skills.css",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/about/skills.css',
                                title: 'skills.css',
                                iconPath: 'assets/svg/css.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/js.svg",
                          tabName: "education.js",
                          isSelected: currentLocation == "/about/education.js",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/about/education.js',
                                title: 'education.js',
                                iconPath: 'assets/svg/js.svg',
                              ),
                        ),
                      ],
                    ),
                
                    // --- EXPERIENCE ---
                    ExplorerPanelCardOne(
                      iconName: FontAwesome.angle_down_solid,
                      tabName: 'EXPERIENCE',
                      assetPath: 'assets/svg/folder.svg',
                      children: [
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/androidfull01.svg",
                          tabName: "android-developer.java",
                          isSelected: currentLocation == "/experience/android",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/experience/android',
                                title: 'android-developer.java',
                                iconPath: 'assets/svg/androidfull01.svg',
                              ),
                        ),
                      ],
                    ),
                
                    // --- PROJECTS ---
                    ExplorerPanelCardOne(
                      iconName: FontAwesome.angle_down_solid,
                      tabName: "PROJECTS",
                      assetPath: 'assets/svg/folder.svg',
                      children: [
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/dart.svg",
                          tabName: "ShikamaruAI.dart",
                          isSelected: currentLocation == "/projects/shikamaruAi",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/projects/shikamaruAi',
                                title: 'ShikamaruAI.dart',
                                iconPath: 'assets/svg/dart.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/kotlin01.svg",
                          tabName: "CorporateAi.kt",
                          isSelected: currentLocation == "/projects/corporateAi",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/projects/corporateAi',
                                title: 'CorporateAi.kt',
                                iconPath: 'assets/svg/kotlin01.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/jupyter.svg",
                          tabName: "PriceLens.ipynb",
                          isSelected: currentLocation == "/projects/priceLense",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/projects/priceLense',
                                title: 'PriceLens.ipynb',
                                iconPath: 'assets/svg/jupyter.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/python.svg",
                          tabName: "EncryptIt.py",
                          isSelected: currentLocation == "/projects/encryptIt",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/projects/encryptIt',
                                title: 'EncryptIt.py',
                                iconPath: 'assets/svg/python.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/golang.svg",
                          customColor: Color(0xFF00ACD7),
                          tabName: "tokenCounter.go",
                          isSelected: currentLocation == "/projects/tokencounter",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/projects/tokencounter',
                                title: 'token_counter.go',
                                iconPath: 'assets/svg/golang.svg',
                              ),
                        ),
                      ],
                    ),
                
                    // --- SOCIAL LINKS ---
                    ExplorerPanelCardOne(
                      iconName: FontAwesome.angle_down_solid,
                      tabName: "SOCIAL LINKS",
                      assetPath: 'assets/svg/folder.svg',
                      children: [
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/linkedin.svg",
                          tabName: "LinkedIn.url",
                          isSelected: currentLocation == "/social/linkedin",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/social/linkedin',
                                title: 'LinkedIn.url',
                                iconPath: 'assets/svg/linkedin.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/twitter.svg",
                          tabName: "Twitter.json",
                          isSelected: currentLocation == "/social/twitter",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/social/twitter',
                                title: 'Twitter.json',
                                iconPath: 'assets/svg/twitter.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/gmail.svg",
                          tabName: "Gmail.eml",
                          isSelected: currentLocation == "/social/gmail",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/social/gmail',
                                title: 'Gmail.eml',
                                iconPath: 'assets/svg/gmail.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/github.svg",
                          tabName: "Github.md",
                          isSelected: currentLocation == "/social/github",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/social/github',
                                title: 'Github.md',
                                iconPath: 'assets/svg/github.svg',
                              ),
                        ),
                      ],
                    ),
                
                    // --- CERTIFICATES ---
                    ExplorerPanelCardOne(
                      iconName: FontAwesome.angle_down_solid,
                      tabName: "CERTIFICATES",
                      assetPath: 'assets/svg/folder.svg',
                      children: [
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/microsoft-svgrepo-com.svg",
                          tabName: "MS Azure AI-900",
                          isSelected: currentLocation == "/certificates/azure",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/certificates/azure',
                                title: 'MS Azure AI-900',
                                iconPath: 'assets/svg/brave.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/oracle-svgrepo-com.svg",
                          tabName: "Oracle Cloud Infrastructure",
                          isSelected: currentLocation == "/certificates/oracle",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/certificates/oracle',
                                title: 'Oracle Cloud Infrastructure',
                                iconPath: 'assets/svg/chrome.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/oracle-svgrepo-com.svg",
                          tabName: "Oracle Cloud Infrastructure - AI",
                          isSelected: currentLocation == "/certificates/oracle-ai",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/certificates/oracle-ai',
                                title: 'Oracle Cloud Infrastructure - AI',
                                iconPath: 'assets/svg/edge01.svg',
                              ),
                        ),
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/amd-link-svgrepo-com.svg",
                          customColor: Colors.white,
                          tabName: "AMD ROCm Certified Associate",
                          isSelected: currentLocation == "/certificates/amd",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/certificates/amd',
                                title: 'AMD ROCm',
                                iconPath: 'assets/svg/amd-svgrepo-com.svg',
                              ),
                        ),
                      ],
                    ),
                
                    // --- MISC ---
                    ExplorerPanelCardOne(
                      iconName: FontAwesome.angle_down_solid,
                      tabName: "MISC",
                      assetPath: 'assets/svg/folder.svg',
                      children: [
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/folder3.svg",
                          tabName: "Miscellaneous",
                          isSelected: currentLocation.startsWith("/misc"),
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/misc',
                                title: 'Miscellaneous',
                                iconPath: 'assets/svg/folder3.svg',
                              ),
                        ),
                      ],
                    ),
                
                    // --- RESUME ---
                    ExplorerPanelCardOne(
                      iconName: FontAwesome.angle_down_solid,
                      tabName: "RESUME",
                      assetPath: 'assets/svg/folder.svg',
                      children: [
                        ExplorePanelCardTwo(
                          assetPath: "assets/svg/pdf.svg",
                          tabName: "Resume.pdf",
                          isSelected: currentLocation == "/resume",
                          onTap:
                              () => _handleFileTap(
                                context,
                                routePath: '/resume',
                                title: 'Resume.pdf',
                                iconPath: 'assets/svg/pdf.svg',
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
