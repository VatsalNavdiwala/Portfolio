import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/responsive.dart';
import '../sections/academic_projects_section.dart';
import '../sections/about_section.dart';
import '../sections/achievements_section.dart';
import '../sections/contact_section.dart';
import '../sections/education_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../sections/tech_stack_section.dart';
import '../widgets/common/advanced_background.dart';
import '../widgets/common/glow_button.dart';
import '../widgets/common/mouse_glow_overlay.dart';
import '../widgets/common/section_container.dart';
import '../widgets/common/section_rail.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  final _scrollProgress = ValueNotifier(0.0);
  int _activeSection = 0;

  final _sectionKeys = <String, GlobalKey>{
    'hero': GlobalKey(),
    'about': GlobalKey(),
    'skills': GlobalKey(),
    'experience': GlobalKey(),
    'projects': GlobalKey(),
    'contact': GlobalKey(),
  };

  static const _railSections = [
    ('hero', 'Home'),
    ('about', 'About'),
    ('skills', 'Skills'),
    ('experience', 'Work'),
    ('projects', 'Projects'),
    ('contact', 'Contact'),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.offset;
    final progress = maxScroll > 0 ? current / maxScroll : 0.0;
    if ((progress - _scrollProgress.value).abs() > 0.005) {
      _scrollProgress.value = progress;
    }
    _updateActiveSection();
  }

  void _updateActiveSection() {
    var closest = 0;
    var minDist = double.infinity;
    for (var i = 0; i < _railSections.length; i++) {
      final key = _sectionKeys[_railSections[i].$1];
      final ctx = key?.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final pos = box.localToGlobal(Offset.zero);
      final dist = (pos.dy - 120).abs();
      if (dist < minDist) {
        minDist = dist;
        closest = i;
      }
    }
    if (closest != _activeSection) {
      setState(() => _activeSection = closest);
    }
  }

  void _scrollToSection(String section) {
    final key = _sectionKeys[section];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollProgress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final useCompactNav = !Responsive.isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: AdvancedBackground(
        child: MouseGlowOverlay(
          child: Stack(
            children: [
              CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    floating: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    toolbarHeight: 80,
                    bottom: PreferredSize(
                      preferredSize: const Size.fromHeight(8),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: ValueListenableBuilder<double>(
                          valueListenable: _scrollProgress,
                          builder: (context, progress, _) {
                            return ScrollProgressBar(progress: progress);
                          },
                        ),
                      ),
                    ),
                    flexibleSpace: useCompactNav
                        ? MobileNavBar(onNavTap: _scrollToSection)
                        : NavBar(onNavTap: _scrollToSection),
                  ),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys['hero'],
                      child: HeroSection(
                        onViewProjects: () => _scrollToSection('projects'),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys['about'],
                      child: const AboutSection(),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys['skills'],
                      child: const SkillsSection(),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys['experience'],
                      child: const ExperienceSection(),
                    ),
                  ),
                  const SliverToBoxAdapter(child: AchievementsSection()),
                  const SliverToBoxAdapter(child: SectionDivider()),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys['projects'],
                      child: const ProjectsSection(),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SectionDivider()),
                  const SliverToBoxAdapter(child: TechStackSection()),
                  const SliverToBoxAdapter(child: SectionDivider()),
                  const SliverToBoxAdapter(child: EducationSection()),
                  const SliverToBoxAdapter(child: AcademicProjectsSection()),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys['contact'],
                      child: const ContactSection(),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: FooterSection(
                      onBackToTop: () {
                        _scrollController.animateTo(
                          0,
                          duration: const Duration(milliseconds: 900),
                          curve: Curves.easeInOutCubic,
                        );
                      },
                    ),
                  ),
                ],
              ),
              SectionRail(
                activeIndex: _activeSection,
                labels: _railSections.map((e) => e.$2).toList(),
                onTap: (i) => _scrollToSection(_railSections[i].$1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
