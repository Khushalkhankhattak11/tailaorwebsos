import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';

class SettingsContentView extends StatelessWidget {
  const SettingsContentView({
    super.key,
    required this.content,
    required this.language,
    required this.onToggleSetting,
    required this.onLanguageChanged,
  });

  final SettingsContent content;
  final AppLanguage language;
  final ValueChanged<SettingsItem> onToggleSetting;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: 16,
          runSpacing: 16,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    content.title,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    content.subtitle,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save Changes'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(156, 46),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 980;
            final menu = _SettingsSectionRail(sections: content.sections);
            final cards = _SettingsCards(
              sections: content.sections,
              language: language,
              onToggleSetting: onToggleSetting,
              onLanguageChanged: onLanguageChanged,
            );

            if (!wide) {
              return Column(
                children: [menu, const SizedBox(height: 18), cards],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 292, child: menu),
                const SizedBox(width: 24),
                Expanded(child: cards),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _SettingsSectionRail extends StatelessWidget {
  const _SettingsSectionRail({required this.sections});

  final List<SettingsSection> sections;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: _glassDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 6, 6, 12),
            child: Text(
              'Settings Menu',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          for (var index = 0; index < sections.length; index++) ...[
            _RailItem(section: sections[index], active: index == 0),
            if (index != sections.length - 1) const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({required this.section, required this.active});

  final SettingsSection section;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: active
            ? AppColors.surfaceContainerHigh.withValues(alpha: 0.74)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: active
            ? Border.all(color: AppColors.primary.withValues(alpha: 0.18))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: active ? AppColors.primary : AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              section.icon,
              color: active ? Colors.white : AppColors.onSurfaceVariant,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  section.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: active ? AppColors.primary : AppColors.onSurface,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  '${section.items.length} settings',
                  style: const TextStyle(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: active ? AppColors.primary : AppColors.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _SettingsCards extends StatelessWidget {
  const _SettingsCards({
    required this.sections,
    required this.language,
    required this.onToggleSetting,
    required this.onLanguageChanged,
  });

  final List<SettingsSection> sections;
  final AppLanguage language;
  final ValueChanged<SettingsItem> onToggleSetting;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final section in sections) ...[
          _SettingsSectionCard(
            section: section,
            language: language,
            onToggleSetting: onToggleSetting,
            onLanguageChanged: onLanguageChanged,
          ),
          if (section != sections.last) const SizedBox(height: 18),
        ],
      ],
    );
  }
}

class _SettingsSectionCard extends StatelessWidget {
  const _SettingsSectionCard({
    required this.section,
    required this.language,
    required this.onToggleSetting,
    required this.onLanguageChanged,
  });

  final SettingsSection section;
  final AppLanguage language;
  final ValueChanged<SettingsItem> onToggleSetting;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: _glassDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(section.icon, color: AppColors.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      section.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      section.description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(color: AppColors.outlineVariant),
          const SizedBox(height: 6),
          for (final item in section.items) ...[
            _SettingsItemRow(item: item, onToggleSetting: onToggleSetting),
            if (item.key == 'language') ...[
              const SizedBox(height: 10),
              _LanguageSelector(
                language: language,
                onLanguageChanged: onLanguageChanged,
              ),
            ],
            if (item != section.items.last)
              const Divider(height: 18, color: AppColors.outlineVariant),
          ],
        ],
      ),
    );
  }
}

class _LanguageSelector extends StatelessWidget {
  const _LanguageSelector({
    required this.language,
    required this.onLanguageChanged,
  });

  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final option in AppLanguage.values)
          ChoiceChip(
            label: Text(option.label),
            selected: option == language,
            onSelected: (_) => onLanguageChanged(option),
            selectedColor: AppColors.primary.withValues(alpha: 0.14),
            labelStyle: TextStyle(
              color: option == language
                  ? AppColors.primary
                  : AppColors.onSurfaceVariant,
              fontWeight: FontWeight.w900,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(
                color: option == language
                    ? AppColors.primary
                    : AppColors.outlineVariant,
              ),
            ),
          ),
      ],
    );
  }
}

class _SettingsItemRow extends StatelessWidget {
  const _SettingsItemRow({required this.item, required this.onToggleSetting});

  final SettingsItem item;
  final ValueChanged<SettingsItem> onToggleSetting;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.surfaceLow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(_itemIcon(item), color: AppColors.primary, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.key,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          if (item.enabled == null)
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLow,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Text(
                  item.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: AppColors.onSurfaceVariant,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            )
          else
            Switch(
              value: item.enabled!,
              onChanged: (_) => onToggleSetting(item),
              activeThumbColor: AppColors.primary,
            ),
        ],
      ),
    );
  }

  IconData _itemIcon(SettingsItem item) {
    return switch (item.key) {
      'email' => Icons.mail_outline,
      'uid' => Icons.badge_outlined,
      'role' => Icons.work_outline,
      'approval' => Icons.verified_user_outlined,
      'language' => Icons.language,
      'currency' => Icons.payments_outlined,
      'order_reminders' => Icons.notifications_active_outlined,
      'email_login' => Icons.login,
      'two_step_verification' => Icons.lock_outline,
      _ => Icons.person_outline,
    };
  }
}

BoxDecoration _glassDecoration() {
  return BoxDecoration(
    color: Colors.white.withValues(alpha: 0.72),
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: AppColors.outlineVariant.withValues(alpha: 0.75)),
    boxShadow: [
      BoxShadow(
        color: const Color(0xFF1D2554).withValues(alpha: 0.05),
        blurRadius: 18,
        offset: const Offset(0, 10),
      ),
    ],
  );
}
