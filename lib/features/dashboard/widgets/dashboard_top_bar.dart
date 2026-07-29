import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';

class DashboardTopBar extends StatelessWidget {
  const DashboardTopBar({
    super.key,
    required this.searchHint,
    required this.adminName,
    required this.adminEmail,
    required this.language,
    required this.showMenuButton,
    required this.onMenuPressed,
    required this.onLanguageChanged,
  });

  final String searchHint;
  final String adminName;
  final String adminEmail;
  final AppLanguage language;
  final bool showMenuButton;
  final VoidCallback onMenuPressed;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    final isUrdu = language == AppLanguage.english;
    final menuButton = IconButton(
      tooltip: 'Menu',
      onPressed: onMenuPressed,
      icon: const Icon(Icons.menu),
    );
    final actions = _TopBarActions(
      adminName: adminName,
      adminEmail: adminEmail,
      language: language,
      onLanguageChanged: onLanguageChanged,
    );

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        border: const Border(
          bottom: BorderSide(color: AppColors.outlineVariant),
        ),
      ),
      child: Row(
        textDirection: TextDirection.ltr,
        children: [
          if (isUrdu)
            Flexible(
              child: Align(alignment: Alignment.centerLeft, child: actions),
            ),
          if (isUrdu) const Spacer(),
          if (showMenuButton && !isUrdu) ...[
            menuButton,
            const SizedBox(width: 8),
          ],
          if (!isUrdu) const Spacer(),
          if (!isUrdu)
            Flexible(
              child: Align(alignment: Alignment.centerRight, child: actions),
            ),
          if (showMenuButton && isUrdu) ...[
            const SizedBox(width: 8),
            menuButton,
          ],
        ],
      ),
    );
  }
}

class _TopBarActions extends StatelessWidget {
  const _TopBarActions({
    required this.adminName,
    required this.adminEmail,
    required this.language,
    required this.onLanguageChanged,
  });

  final String adminName;
  final String adminEmail;
  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    final textAlign = language == AppLanguage.english
        ? TextAlign.left
        : TextAlign.right;

    return Row(
      mainAxisSize: MainAxisSize.min,
      textDirection: TextDirection.ltr,
      children: [
        IconButton(
          tooltip: 'Notifications',
          onPressed: () {},
          icon: const Icon(Icons.notifications_outlined),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: TextDirection.ltr,
            children: [
              Flexible(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: language == AppLanguage.english
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.end,
                  children: [
                    Text(
                      adminName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: textAlign,
                      style: const TextStyle(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    // Text(
                    //   adminEmail,
                    //   maxLines: 1,
                    //   overflow: TextOverflow.ellipsis,
                    //   textAlign: textAlign,
                    //   style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    //     color: AppColors.onSurfaceVariant,
                    //   ),
                    // ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primaryContainer,
                child: Text(
                  adminName.characters.first,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
