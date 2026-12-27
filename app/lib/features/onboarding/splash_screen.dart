import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/l10n/ak_localizations.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';

/// Screen 1: Splash (logo, name, under 2s session check).
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onFinished,
  });

  final VoidCallback onFinished;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1400), () {
      if (mounted) widget.onFinished();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AkColors.primary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AkSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: AkColors.accent,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.handyman_rounded,
                    size: 52,
                    color: AkColors.onAccent,
                  ),
                ),
                const SizedBox(height: AkSpacing.lg),
                Text(
                  l10n.appName,
                  textAlign: TextAlign.center,
                  style: textTheme.displaySmall?.copyWith(
                    color: AkColors.textOnDark,
                  ),
                ),
                const SizedBox(height: AkSpacing.xs),
                Text(
                  s.splashTagline,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    color: AkColors.textOnDark.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: AkSpacing.xl),
                const SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(AkColors.accent),
                  ),
                ),
                const SizedBox(height: AkSpacing.sm),
                Text(
                  s.splashLoading,
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: AkColors.textOnDark.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
