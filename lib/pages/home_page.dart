import 'package:material_ui/material_ui.dart';

import '../sections/contact_section.dart';
import '../sections/education_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../widgets/common/app_nav_bar.dart';
import '../widgets/common/glass_backdrop.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// Fraction of the viewport height, measured from its top, at which a
  /// section counts as "in view" for the nav indicator.
  static const _spyLine = 0.35;

  final _scrollController = ScrollController();
  final _bodyKey = GlobalKey();
  final _homeKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _contactKey = GlobalKey();

  bool _menuOpen = false;
  int _activeIndex = 0;

  /// While a nav-initiated scroll runs, the clicked item stays active instead
  /// of tracking every intermediate section.
  bool _programmaticScroll = false;

  late final List<NavItem> _navItems = [
    NavItem(label: 'Home', keyRef: _homeKey),
    NavItem(label: 'Skills', keyRef: _skillsKey),
    NavItem(label: 'Projects', keyRef: _projectsKey),
    NavItem(label: 'Experience', keyRef: _experienceKey),
    NavItem(label: 'Contact', keyRef: _contactKey),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateActiveSection);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateActiveSection());
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateActiveSection);
    _scrollController.dispose();
    super.dispose();
  }

  /// Marks the last section whose top has passed the spy line as active.
  void _updateActiveSection() {
    if (_programmaticScroll) return;

    final body = _bodyKey.currentContext?.findRenderObject();
    if (body is! RenderBox || !body.hasSize) return;

    final spyY =
        body.localToGlobal(Offset.zero).dy + body.size.height * _spyLine;

    var active = 0;
    for (var i = 0; i < _navItems.length; i++) {
      final box = _navItems[i].keyRef.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) continue;
      if (box.localToGlobal(Offset.zero).dy <= spyY) active = i;
    }

    if (active != _activeIndex) setState(() => _activeIndex = active);
  }

  Future<void> _scrollTo(GlobalKey key) async {
    final index = _navItems.indexWhere((item) => item.keyRef == key);
    final context = key.currentContext;
    setState(() {
      _menuOpen = false;
      if (index >= 0) _activeIndex = index;
      _programmaticScroll = true;
    });
    if (context != null) {
      await Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
        alignment: 0.02,
      );
    }
    if (!mounted) return;
    setState(() => _programmaticScroll = false);
    _updateActiveSection();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: GlassBackdrop()),
          Column(
            children: [
              AppNavBar(
                items: _navItems,
                activeIndex: _activeIndex,
                menuOpen: _menuOpen,
                onMenuToggle: () => setState(() => _menuOpen = !_menuOpen),
                onItemSelected: _scrollTo,
              ),
              Expanded(
                child: SelectionArea(
                  child: SingleChildScrollView(
                    key: _bodyKey,
                    controller: _scrollController,
                    child: Column(
                      children: [
                        KeyedSubtree(
                          key: _homeKey,
                          child: HeroSection(
                            onContact: () => _scrollTo(_contactKey),
                          ),
                        ),
                        KeyedSubtree(
                          key: _skillsKey,
                          child: const SkillsSection(),
                        ),
                        KeyedSubtree(
                          key: _projectsKey,
                          child: const ProjectsSection(),
                        ),
                        KeyedSubtree(
                          key: _experienceKey,
                          child: const ExperienceSection(),
                        ),
                        const EducationSection(),
                        KeyedSubtree(
                          key: _contactKey,
                          child: const ContactSection(),
                        ),
                        const FooterSection(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
