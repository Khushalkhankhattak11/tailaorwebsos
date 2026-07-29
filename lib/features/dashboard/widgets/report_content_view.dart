import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';
import 'stat_card.dart';

class ReportContentView extends StatelessWidget {
  const ReportContentView({
    super.key,
    required this.content,
    required this.language,
  });

  final ReportContent content;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          content.title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content.subtitle,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 24),
        _ReportStats(stats: content.stats),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;
            final children = [
              Expanded(
                child: _RevenuePanel(
                  bars: content.salesBars,
                  language: language,
                ),
              ),
              const SizedBox(width: 18, height: 18),
              Expanded(
                child: _InsightsPanel(
                  insights: content.insights,
                  language: language,
                ),
              ),
            ];

            return isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: children,
                  )
                : Column(
                    children: [
                      _RevenuePanel(
                        bars: content.salesBars,
                        language: language,
                      ),
                      const SizedBox(height: 18),
                      _InsightsPanel(
                        insights: content.insights,
                        language: language,
                      ),
                    ],
                  );
          },
        ),
      ],
    );
  }
}

class _ReportStats extends StatelessWidget {
  const _ReportStats({required this.stats});

  final List<DashboardStat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 3
            : constraints.maxWidth >= 620
            ? 2
            : 1;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            mainAxisExtent: 158,
          ),
          itemBuilder: (context, index) => StatCard(stat: stats[index]),
        );
      },
    );
  }
}

class _RevenuePanel extends StatelessWidget {
  const _RevenuePanel({required this.bars, required this.language});

  final List<ReportBar> bars;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      title: _reportText(language, 'revenueByCategory'),
      child: Column(
        children: bars
            .map(
              (bar) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          bar.label,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const Spacer(),
                        Text(
                          bar.value,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        minHeight: 10,
                        value: bar.percent,
                        backgroundColor: AppColors.surfaceContainerHigh,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _InsightsPanel extends StatelessWidget {
  const _InsightsPanel({required this.insights, required this.language});

  final List<String> insights;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      title: _reportText(language, 'keyInsights'),
      child: Column(
        children: insights
            .map(
              (insight) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLow,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.insights, color: AppColors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        insight,
                        style: const TextStyle(
                          color: AppColors.onSurfaceVariant,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

String _reportText(AppLanguage language, String key) {
  return switch ((language, key)) {
    (_, 'revenueByCategory') => 'Revenue by Category',
    (_, 'keyInsights') => 'Key Insights',
    _ => key,
  };
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}
