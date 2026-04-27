import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

// ── Gradient button
class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final LinearGradient? gradient;
  const GradientButton({
    super.key, required this.text, required this.onTap, this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(
          gradient: gradient ?? AppTheme.roseGradient,
          borderRadius: AppTheme.buttonRadius,
        ),
        child: Center(
          child: Text(text, style: const TextStyle(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
        ),
      ),
    );
  }
}

// ── Section header
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const SectionHeader({super.key, required this.title, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Row(
        children: [
          Text(title, style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppTheme.textMid, letterSpacing: 0.5, fontSize: 11, fontWeight: FontWeight.w600,
          )),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Text(action!, style: const TextStyle(
                  fontSize: 12, color: AppTheme.rose, fontWeight: FontWeight.w500)),
            ),
        ],
      ),
    );
  }
}

// ── Empty state
class EmptyState extends StatelessWidget {
  final String emoji, title, subtitle;
  final String? buttonText;
  final VoidCallback? onButton;
  const EmptyState({
    super.key,
    required this.emoji, required this.title, required this.subtitle,
    this.buttonText, this.onButton,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 56)),
            const SizedBox(height: 16),
            Text(title, style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(subtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.textMid),
                textAlign: TextAlign.center),
            if (buttonText != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(onPressed: onButton, child: Text(buttonText!)),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Info card
class InfoCard extends StatelessWidget {
  final String icon, text;
  final Color? color, bg;
  const InfoCard({super.key, required this.icon, required this.text, this.color, this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg ?? AppTheme.sageLight,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: (color ?? AppTheme.sage).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(child: Text(text,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.5))),
        ],
      ),
    );
  }
}

// ── Shimmer loading placeholder
class ShimmerBox extends StatefulWidget {
  final double width, height;
  final BorderRadius? radius;
  const ShimmerBox({super.key, required this.width, required this.height, this.radius});

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 0.9).animate(_ctrl);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: AppTheme.border.withOpacity(_anim.value),
          borderRadius: widget.radius ?? BorderRadius.circular(8),
        ),
      ),
    );
  }
}

// ── Reinforcement confetti-style celebration
class CelebrationBanner extends StatefulWidget {
  final String message;
  const CelebrationBanner({super.key, required this.message});

  @override
  State<CelebrationBanner> createState() => _CelebrationBannerState();
}

class _CelebrationBannerState extends State<CelebrationBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _scale = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: AppTheme.roseGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Text('🎉', style: TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(widget.message, style: const TextStyle(
                  color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500, height: 1.4)),
            ),
          ],
        ),
      ),
    );
  }
}
