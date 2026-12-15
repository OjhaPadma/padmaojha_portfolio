import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/url_helper.dart';
import '../../data/portfolio_content.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;

    final t = context.tokens;
    final textTheme = Theme.of(context).textTheme;
    final mutedText = textTheme.bodyMedium?.copyWith(
      color: t.footerText.withValues(alpha: 0.7),
    );

    return ColoredBox(
      color: t.footerBackground,
      child: Align(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.maxContentWidth,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.lg,
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.sm,
              children: [
                Text('© $year ${PortfolioContent.name}', style: mutedText),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'LinkedIn',
                      onPressed: () =>
                          UrlHelper.open(PortfolioContent.linkedInUrl),
                      icon: Icon(Icons.work_outline, color: t.footerText),
                    ),
                    IconButton(
                      tooltip: 'GitHub',
                      onPressed: () =>
                          UrlHelper.open(PortfolioContent.githubUrl),
                      icon: Icon(Icons.code, color: t.footerText),
                    ),
                    IconButton(
                      tooltip: 'Email',
                      onPressed: () => UrlHelper.open(
                        PortfolioContent.mailto,
                        newTab: false,
                      ),
                      icon: Icon(Icons.mail_outline, color: t.footerText),
                    ),
                    TextButton(
                      onPressed: UrlHelper.openResume,
                      child: Text(
                        'Resume',
                        style: TextStyle(color: t.footerText),
                      ),
                    ),
                  ],
                ),
                Text('Built with Flutter', style: mutedText),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
