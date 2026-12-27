import 'package:flutter/material.dart';
import '../core/l10n/ak_localizations.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';
import 'ak_button.dart';

/// Skeleton loading card for worker lists (low-network friendly, no heavy shaders).
class AkSkeletonList extends StatelessWidget {
  const AkSkeletonList({
    super.key,
    this.itemCount = 2,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(itemCount, (index) {
        return Padding(
          padding: EdgeInsets.only(bottom: index == itemCount - 1 ? 0 : AkSpacing.sm),
          child: Container(
            padding: AkSpacing.cardPadding,
            decoration: BoxDecoration(
              color: AkColors.surface,
              borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
              border: Border.all(color: AkColors.border),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SkeletonBox(width: 56, height: 56, radius: 28),
                SizedBox(width: AkSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SkeletonBox(width: 150, height: 18),
                      SizedBox(height: AkSpacing.xs),
                      _SkeletonBox(width: 110, height: 14),
                      SizedBox(height: AkSpacing.sm),
                      Row(
                        children: [
                          _SkeletonBox(width: 72, height: 24, radius: 99),
                          SizedBox(width: AkSpacing.xs),
                          _SkeletonBox(width: 84, height: 24, radius: 99),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({
    required this.width,
    required this.height,
    this.radius = 6,
  });

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AkColors.skeletonBase,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// Clear empty state view with optional action button.
class AkEmptyState extends StatelessWidget {
  const AkEmptyState({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.search_off_rounded,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AkSpacing.lg),
      decoration: BoxDecoration(
        color: AkColors.surface,
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        border: Border.all(color: AkColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: AkColors.surfaceMuted,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 30, color: AkColors.textSecondary),
          ),
          const SizedBox(height: AkSpacing.sm),
          Text(title, textAlign: TextAlign.center, style: textTheme.titleMedium),
          const SizedBox(height: AkSpacing.xxs),
          Text(subtitle, textAlign: TextAlign.center, style: textTheme.bodyMedium),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: AkSpacing.md),
            AkButton(
              label: actionLabel!,
              icon: Icons.radar_rounded,
              variant: AkButtonVariant.secondary,
              expand: false,
              onPressed: onAction,
            ),
          ],
        ],
      ),
    );
  }
}

/// Error state view with explicit retry button.
class AkErrorState extends StatelessWidget {
  const AkErrorState({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onRetry,
    this.retryLabel,
  });

  final String title;
  final String subtitle;
  final VoidCallback onRetry;
  final String? retryLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AkSpacing.lg),
      decoration: BoxDecoration(
        color: AkColors.errorTint,
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        border: Border.all(color: AkColors.error.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 36,
            color: AkColors.error,
          ),
          const SizedBox(height: AkSpacing.sm),
          Text(
            title,
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(color: AkColors.error),
          ),
          const SizedBox(height: AkSpacing.xxs),
          Text(subtitle, textAlign: TextAlign.center, style: textTheme.bodyMedium),
          const SizedBox(height: AkSpacing.md),
          AkButton(
            label: retryLabel ?? l10n.retryButton,
            icon: Icons.refresh_rounded,
            variant: AkButtonVariant.primary,
            expand: false,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

/// Offline notice banner indicating cached categories remain usable (NFR-012).
class AkOfflineBanner extends StatelessWidget {
  const AkOfflineBanner({
    super.key,
    this.message,
    this.onRetry,
  });

  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AkSpacing.sm,
        vertical: AkSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AkColors.warningTint,
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        border: Border.all(color: AkColors.accent.withValues(alpha: 0.5)),
      ),
      child: Wrap(
        spacing: AkSpacing.sm,
        runSpacing: AkSpacing.xs,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.wifi_off_rounded,
                size: 22,
                color: AkColors.warning,
              ),
              const SizedBox(width: AkSpacing.xs),
              Flexible(
                child: Text(
                  message ?? l10n.offlineBanner,
                  softWrap: true,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AkColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          if (onRetry != null)
            AkButton(
              label: l10n.retryButton,
              icon: Icons.refresh_rounded,
              variant: AkButtonVariant.secondary,
              expand: false,
              onPressed: onRetry,
            ),
        ],
      ),
    );
  }
}
