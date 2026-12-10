import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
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

    final content = compact
        ? Column(
            children: [
              SizedBox(width: 220, child: photo),
              const SizedBox(height: AppSpacing.lg),
              copy,
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 5, child: copy),
              const SizedBox(width: AppSpacing.xl),
              Expanded(flex: 3, child: photo),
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
