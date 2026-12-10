import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/motion.dart';
import '../../data/models/project.dart';
import '../../data/portfolio_content.dart';
import '../../widgets/animations/scroll_reveal.dart';
import '../../widgets/common/section_container.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.tokens.surface,
      child: SectionContainer(
        title: 'Projects',
        subtitle: 'A short sample of shipped work across Flutter and Android.',
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 1024
                ? 3
                : constraints.maxWidth >= 600
                ? 2
                : 1;
            final width =
                (constraints.maxWidth - (AppSpacing.sm * (columns - 1))) /
                columns;
            // Each card reveals as it scrolls in, staggered within a row.
            return Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (var i = 0; i < PortfolioContent.projects.length; i++)
                  SizedBox(
                    width: width,
                    child: ScrollReveal(
                      delay: Duration(milliseconds: 90 * (i % columns)),
                      child: ProjectCard(project: PortfolioContent.projects[i]),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: motionDuration(context, 180),
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: context.tokens.canvas,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          boxShadow: [
            BoxShadow(
              color: context.tokens.cardShadow,
              blurRadius: _hovered ? 22 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProjectBanner(
              name: project.name,
              label: project.platformLabel,
              zoomed: _hovered,
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    project.tagline,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final tech in project.tech.take(5))
                        Chip(label: Text(tech)),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextButton(
                    onPressed: () => _showDetails(context, project),
                    child: const Text('View details'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetails(BuildContext context, Project project) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(project.name),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520, maxHeight: 480),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(project.platformLabel),
                  const SizedBox(height: AppSpacing.sm),
                  Text(project.description),
                  if (project.highlights.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.sm),
                    for (final bullet in project.highlights)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('•  '),
                            Expanded(child: Text(bullet)),
                          ],
                        ),
                      ),
                  ],
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final tech in project.tech) Chip(label: Text(tech)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}

class _ProjectBanner extends StatelessWidget {
  const _ProjectBanner({
    required this.name,
    required this.label,
    required this.zoomed,
  });

  final String name;
  final String label;

  /// Slightly enlarges the banner while the card is hovered. The banner is
  /// clipped, so the zoom stays inside the card.
  final bool zoomed;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radius),
      ),
      child: SizedBox(
        height: 148,
        width: double.infinity,
        child: AnimatedScale(
          scale: zoomed ? 1.06 : 1,
          duration: motionDuration(context, 400),
          curve: Curves.easeOutCubic,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primaryDark, AppColors.accent],
                // Fixed brand gradient; white text stays legible in both themes.
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    name.substring(0, 1),
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  Text(
                    label,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
