import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/motion.dart';
import '../../data/models/project.dart';
import '../../data/portfolio_content.dart';
import '../../widgets/animations/scroll_reveal.dart';
import '../../widgets/common/section_container.dart';
import 'project_case_study.dart';

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  /// The skill whose projects are listed below the chips, if any.
  String? _selected;

  IconData _iconFor(String name) {
    return switch (name) {
      'phone' => Icons.phone_iphone,
      'sync' => Icons.sync,
      'speed' => Icons.speed,
      'rocket' => Icons.rocket_launch_outlined,
      _ => Icons.work_outline,
    };
  }

  List<Project> _projectsFor(String skill) => [
    for (final project in PortfolioContent.projects)
      if (project.usesTech(skill)) project,
  ];

  void _toggle(String skill) {
    setState(() => _selected = _selected == skill ? null : skill);
  }

  Widget _skillChip(String skill) {
    // A skill with no project yet stays a plain, non-interactive chip, so
    // every chip that responds to a tap has something to show.
    if (_projectsFor(skill).isEmpty) {
      return Chip(label: Text(skill));
    }
    return Tooltip(
      message: 'Show projects that use $skill',
      child: ChoiceChip(
        label: Text(skill),
        selected: _selected == skill,
        onSelected: (_) => _toggle(skill),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selected;

    return SectionContainer(
      title: 'Skills & services',
      subtitle:
          'What I use day to day, and how I can help on a product or migration.',
      child: ScrollReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 900
                    ? 4
                    : constraints.maxWidth >= 600
                    ? 2
                    : 1;
                final width =
                    (constraints.maxWidth - (AppSpacing.sm * (columns - 1))) /
                    columns;
                return Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final service in PortfolioContent.services)
                      SizedBox(
                        width: width,
                        child: _ServiceCard(
                          title: service.title,
                          description: service.description,
                          icon: _iconFor(service.iconName),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            for (final group in PortfolioContent.skillGroups) ...[
              Text(group.title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [for (final item in group.items) _skillChip(item)],
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (selected != null)
              _ExplorerPanel(
                skill: selected,
                projects: _projectsFor(selected),
                onClose: () => _toggle(selected),
              ),
          ],
        ),
      ),
    );
  }
}

/// Lists the projects that use the selected skill. Each row opens the same
/// case-study dialog as the projects section.
class _ExplorerPanel extends StatelessWidget {
  const _ExplorerPanel({
    required this.skill,
    required this.projects,
    required this.onClose,
  });

  final String skill;
  final List<Project> projects;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);

    // Material, not a decorated Container, so the ListTile rows paint their
    // tap feedback on this surface.
    return Semantics(
      liveRegion: true,
      child: Material(
        color: tokens.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          side: BorderSide(color: tokens.line),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Projects using $skill',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: onClose,
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              for (final project in projects)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(project.name),
                  subtitle: Text(project.tagline),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showProjectDetails(context, project),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  const _ServiceCard({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: motionDuration(context, 180),
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: tokens.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          boxShadow: [
            BoxShadow(
              color: tokens.cardShadow,
              blurRadius: _hovered ? 24 : 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(widget.icon, color: tokens.primary),
              const SizedBox(height: AppSpacing.sm),
              Text(
                widget.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                widget.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
