import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/widgets/gallary.dart';
import 'package:portfolio/portfolio/screens/skill_section_widgets.dart';
import '../../bloc/portfolio_bloc.dart';
import '../../widgets/header.dart';
import '../../widgets/stats.dart';
import '../../widgets/projects.dart';
import '../../widgets/contact.dart';
import '../../widgets/footer.dart';
import '../../widgets/side_nav.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _galleryKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  String _activeSection = "About";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PortfolioBloc()..add(StartStatsCounter()),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Row(
          children: [
            SideNav(
              active: _activeSection,
              onSelect: (section) {
                // 👇 Pehle active update karo
                setState(() {
                  _activeSection = section;
                });

                // 👇 Fir scrollTo call karo
                switch (section) {
                  case "About":
                    _scrollTo(_aboutKey);
                    break;
                  case "Skills":
                    _scrollTo(_skillsKey);
                    break;
                  case "Projects":
                    _scrollTo(_projectsKey);
                    break;
                  case "Gallery":
                    _scrollTo(_galleryKey);
                    break;
                  case "Contact":
                    _scrollTo(_contactKey);
                    break;
                }
              },
            ),

            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    HeaderSection(onArrowTap: () => _scrollTo(_skillsKey)),
                    StatsSection(key: _aboutKey),
                    SkillsSection(key: _skillsKey),
                    ProjectsSection(key: _projectsKey),
                    GallerySection(key: _galleryKey),
                    ContactSection(key: _contactKey),
                    const FooterSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
