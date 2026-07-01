import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';
import '../../auth/view_models/auth_view_model.dart';

class AppShellSidebar extends StatelessWidget {
  const AppShellSidebar({
    super.key,
    required this.brand,
    required this.items,
    required this.selectedItemId,
    required this.onItemSelected,
    required this.expanded,
  });

  final BrandContent brand;
  final List<NavItem> items;
  final String selectedItemId;
  final ValueChanged<String> onItemSelected;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    if (!expanded) return const SizedBox.shrink();

    return Material(
      color: AppColors.surface,
      child: Container(
        width: 256,
        decoration: const BoxDecoration(
          border: Border(right: BorderSide(color: AppColors.outlineVariant)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.straighten, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        brand.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        brand.caption,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, index) => const SizedBox(height: 4),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _NavTile(
                    item: item,
                    selected: item.id == selectedItemId,
                    onTap: () => onItemSelected(item.id),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Divider(color: AppColors.outlineVariant),
            TextButton.icon(
              onPressed: () async {
                await context.read<AuthViewModel>().logout();
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.error,
                alignment: Alignment.centerLeft,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final NavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.surfaceContainerHigh.withValues(alpha: 0.62)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: ListTile(
        dense: true,
        minLeadingWidth: 20,
        leading: Icon(
          item.icon,
          color: selected ? AppColors.primary : AppColors.onSurfaceVariant,
        ),
        title: Text(
          item.label,
          style: TextStyle(
            color: selected ? AppColors.primary : AppColors.onSurfaceVariant,
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
