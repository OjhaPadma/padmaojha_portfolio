import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
import '../../data/models/glance_item.dart';
import '../../data/models/hero_highlight.dart';
import '../../data/portfolio_content.dart';
import '../../widgets/animations/ambient_glow.dart';
import '../../widgets/animations/count_up_text.dart';
import '../../widgets/animations/scroll_reveal.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/section_container.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onContact});

  final VoidCallback onContact;

  /// Delay between consecutive hero text blocks, so they cascade in.
  static const _stagger = Duration(milliseconds: 90);

  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isMobile(context);
    final textTheme = Theme.of(context).textTheme;
    final tokens = context.tokens;

    final photo = ScrollReveal(
      delay: _stagger * 2,
      child: Semantics(
        label: 'Portrait of ${PortfolioContent.name}',
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset(
              PortfolioContent.profileImagePath,
              fit: BoxFit.cover,
              width: compact ? 220 : 280,
              height: compact ? 220 : 280,
            ),
          ),
        ),
      ),
    );

    // The positioning line is "Role | Secondary | Tertiary". The first part
    // is the headline role; the rest sits beneath it as supporting text.
    final titleParts = PortfolioContent.title.split(' | ');
    final primaryRole = titleParts.first;
    final supportingRoles = titleParts.skip(1).join('  ·  ');

    // Each block reveals in turn. Spacing is part of the block, so the
    // cascade and the layout stay in step.
    final blocks = <({Widget child, double gapAfter})>[
      (
        child: const _AvailabilityChip(label: PortfolioContent.availability),
        gapAfter: AppSpacing.sm,
      ),
      (
        child: Text(
          PortfolioContent.name,
          style: textTheme.displaySmall?.copyWith(fontSize: compact ? 36 : 48),
        ),
        gapAfter: AppSpacing.xs,
      ),
      (
        child: Text(
          primaryRole,
          style: textTheme.titleLarge?.copyWith(color: tokens.primaryText),
        ),
        gapAfter: AppSpacing.xxs,
      ),
      (
        child: Text(supportingRoles, style: textTheme.bodyMedium),
        gapAfter: AppSpacing.xxs,
      ),
      (
        child: Text(PortfolioContent.location, style: textTheme.bodySmall),
        gapAfter: AppSpacing.md,
      ),
      (
        child: Text(PortfolioContent.heroSummary, style: textTheme.bodyLarge),
        gapAfter: AppSpacing.lg,
      ),
      (
        child: Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            AppButton(
              label: 'Download Resume',
              icon: Icons.download_outlined,
              onPressed: UrlHelper.openResume,
            ),
            AppButton(
              label: 'Contact Me',
              outlined: true,
              icon: Icons.mail_outline,
              onPressed: onContact,
            ),
          ],
        ),
        gapAfter: AppSpacing.lg,
      ),
      (
        child: _ProofStrip(highlights: PortfolioContent.heroHighlights),
        gapAfter: 0,
      ),
    ];

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < blocks.length; i++)
          ScrollReveal(
            delay: _stagger * i,
            child: Padding(
              padding: EdgeInsets.only(bottom: blocks[i].gapAfter),
              child: blocks[i].child,
            ),
          ),
      ],
    );

    final glance = ScrollReveal(
      delay: _stagger * 3,
      child: const _GlanceCard(items: PortfolioContent.atAGlance),
    );

    final content = compact
        ? Column(
            children: [
              SizedBox(width: 220, child: photo),
              const SizedBox(height: AppSpacing.lg),
              copy,
              const SizedBox(height: AppSpacing.lg),
              glance,
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 5, child: copy),
              const SizedBox(width: AppSpacing.xl),
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    photo,
                    const SizedBox(height: AppSpacing.md),
                    glance,
                  ],
                ),
              ),
            ],
          );

    return Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(
            color: tokens.surface,
            child: AmbientGlow(
              primary: tokens.primary,
              secondary: tokens.accent,
            ),
          ),
        ),
        SectionContainer(child: content),
      ],
    );
  }
}

/// Small pill above the name that says the owner is available for work.
class _AvailabilityChip extends StatelessWidget {
  const _AvailabilityChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Semantics(
      label: 'Availability: $label',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xxs + 2,
            ),
            decoration: BoxDecoration(
              color: tokens.chip,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: tokens.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  label,
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge?.copyWith(color: tokens.chipText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Labelled quick facts, shown beneath the portrait.
class _GlanceCard extends StatelessWidget {
  const _GlanceCard({required this.items});

  final List<GlanceItem> items;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: tokens.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('At a glance', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.xs),
            Text(
              items[i].label,
              style: textTheme.bodySmall?.copyWith(color: tokens.muted),
            ),
            Text(items[i].value, style: textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}

/// A row of verified proof points. Numbers count up when the strip appears.
/// Wraps onto a 2×2 grid on narrow screens.
class _ProofStrip extends StatelessWidget {
  const _ProofStrip({required this.highlights});

  final List<HeroHighlight> highlights;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;

    Widget stat(HeroHighlight item) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CountUpText(
            value: item.value,
            style: textTheme.titleLarge?.copyWith(
              color: tokens.primary,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(item.label, style: textTheme.bodySmall),
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tokens.line)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Four equal columns when there is room; a 2×2 grid when narrow.
          if (constraints.maxWidth >= 520) {
            return Row(
              children: [
                for (final item in highlights) Expanded(child: stat(item)),
              ],
            );
          }
          final columnWidth = (constraints.maxWidth - AppSpacing.md) / 2;
          return Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              for (final item in highlights)
                SizedBox(width: columnWidth, child: stat(item)),
            ],
          );
        },
      ),
    );
  }
}
