import 'package:flutter/material.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

/// Screen 2: Onboarding — 3 pages (find, call, earn) with Skip and Next.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  final VoidCallback onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
    } else {
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    final pages = <(IconData, Color, Color, String, String)>[
      (
        Icons.search_rounded,
        AkColors.primaryTint,
        AkColors.primary,
        s.onboardFindTitle,
        s.onboardFindBody,
      ),
      (
        Icons.call_rounded,
        AkColors.accentTint,
        AkColors.onAccent,
        s.onboardCallTitle,
        s.onboardCallBody,
      ),
      (
        Icons.work_outline_rounded,
        AkColors.successTint,
        AkColors.success,
        s.onboardEarnTitle,
        s.onboardEarnBody,
      ),
    ];

    final isLast = _page == pages.length - 1;

    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: widget.onComplete,
            child: Text(s.skip),
          ),
          const SizedBox(width: AkSpacing.xs),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (index) => setState(() => _page = index),
              itemBuilder: (context, index) {
                final item = pages[index];
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AkSpacing.lg),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: AkSpacing.lg),
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          color: item.$2,
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(
                            color: AkColors.border,
                          ),
                        ),
                        child: Icon(item.$1, size: 72, color: item.$3),
                      ),
                      const SizedBox(height: AkSpacing.xl),
                      Text(
                        item.$4,
                        textAlign: TextAlign.center,
                        style: textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AkSpacing.sm),
                      Text(
                        item.$5,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyLarge?.copyWith(
                          color: AkColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AkSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (i) {
                final active = i == _page;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: active ? 28 : 10,
                  height: 10,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: active ? AkColors.primary : AkColors.borderStrong,
                    borderRadius: BorderRadius.circular(AkSpacing.radiusPill),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AkStickyBottomAction(
        child: AkButton(
          label: isLast ? s.getStarted : s.next,
          icon: isLast ? Icons.check_rounded : Icons.arrow_forward_rounded,
          onPressed: _next,
        ),
      ),
    );
  }
}
