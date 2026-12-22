import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../core/theme/app_tokens.dart';
import '../core/utils/url_helper.dart';
import '../data/models/project.dart';

/// Opens the project's case study in a dialog. Sections with no content are
/// left out, so a project with only an overview shows just that.
Future<void> showProjectDetails(BuildContext context, Project project) {
  return showDialog<void>(
    context: context,
    builder: (_) => _CaseStudyDialog(project: project),
  );
}

class _CaseStudyDialog extends StatelessWidget {
  const _CaseStudyDialog({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final tokens = context.tokens;

    return Dialog(
      backgroundColor: tokens.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radius),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720, maxHeight: 720),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.xs,
                0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(project.name, style: textTheme.headlineSmall),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          project.platformLabel,
                          style: textTheme.bodySmall?.copyWith(
                            color: tokens.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: _Body(project: project),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Sections follow the case-study format: Overview, Problem, Audience, Tech
/// stack, Key features, My role, Challenges, Outcome, Visuals.
class _Body extends StatelessWidget {
  const _Body({required this.project});

  final Project project;

  static const _gap = SizedBox(height: AppSpacing.lg);

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[
      _Section(
        title: 'Overview',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              project.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (project.tech.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              _Tags(items: project.tech),
            ],
            if (project.links.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              _Links(links: project.links),
            ],
          ],
        ),
      ),
      if (project.problem != null)
        _Section(title: 'Problem', child: _Text(project.problem!)),
      if (project.audience != null)
        _Section(title: 'Audience', child: _Text(project.audience!)),
      if (project.techStack != null)
        _Section(title: 'Tech stack', child: _Text(project.techStack!)),
      if (project.features.isNotEmpty)
        _Section(
          title: project.featuresTitle,
          child: _Bullets(items: project.features),
        ),
      if (project.role.isNotEmpty)
        _Section(
          title: 'My role',
          child: _Bullets(items: project.role),
        ),
      if (project.challenges.isNotEmpty)
        _Section(
          title: 'Challenges',
          child: _Bullets(items: project.challenges),
        ),
      if (project.outcomes.isNotEmpty)
        _Section(
          title: 'Outcome',
          child: _Bullets(items: project.outcomes, icon: Icons.trending_up),
        ),
      if (project.screenshots.isNotEmpty)
        _Section(
          title: 'Visuals',
          child: _Screenshots(paths: project.screenshots),
        ),
      if (project.toConfirm.isNotEmpty)
        _ToConfirmNote(items: project.toConfirm),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < sections.length; i++) ...[
          if (i > 0) _gap,
          sections[i],
        ],
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.xs),
        child,
      ],
    );
  }
}

class _Text extends StatelessWidget {
  const _Text(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.bodyMedium);
  }
}

class _Bullets extends StatelessWidget {
  const _Bullets({required this.items, this.icon});

  final List<String> items;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final style = Theme.of(context).textTheme.bodyMedium;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: icon == null ? 8 : 3,
                    right: AppSpacing.xs,
                  ),
                  child: icon == null
                      ? Icon(Icons.circle, size: 6, color: tokens.primary)
                      : Icon(icon, size: 16, color: tokens.primary),
                ),
                Expanded(child: Text(item, style: style)),
              ],
            ),
          ),
      ],
    );
  }
}

/// Highlighted note listing details still to be confirmed. It is the only
/// place unfinished content appears, and it is easy to clear once confirmed.
class _ToConfirmNote extends StatelessWidget {
  const _ToConfirmNote({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: tokens.accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tokens.accent.withValues(alpha: 0.4)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.edit_note_outlined, color: tokens.accent),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                'To be confirmed: ${_joinList(items)}.',
                style: textTheme.bodySmall?.copyWith(color: tokens.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _joinList(List<String> items) {
    if (items.length <= 1) return items.join();
    return '${items.sublist(0, items.length - 1).join(', ')} and ${items.last}';
  }
}

class _Tags extends StatelessWidget {
  const _Tags({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [for (final item in items) Chip(label: Text(item))],
    );
  }
}

/// Real screenshots in a horizontal strip. Only the paths in the content are
/// shown, and the strip scrolls sideways when they do not fit.
class _Screenshots extends StatelessWidget {
  const _Screenshots({required this.paths});

  final List<String> paths;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < paths.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                paths[i],
                height: 360,
                fit: BoxFit.contain,
                semanticLabel: 'Screenshot ${i + 1} of ${paths.length}',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Buttons for a project's public pages. Each opens in a new tab.
class _Links extends StatelessWidget {
  const _Links({required this.links});

  final List<ProjectLink> links;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final link in links)
          OutlinedButton.icon(
            onPressed: () => UrlHelper.open(link.url),
            icon: const Icon(Icons.open_in_new, size: 16),
            label: Text(link.label),
          ),
      ],
    );
  }
}
