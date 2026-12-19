import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class AddMenuOption {
  const AddMenuOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
}

/// The "+" button. Tapping it rotates it into an "×" and opens a menu card
/// above it. Everything runs off one animation controller, so it stays in sync.
class AddMenuButton extends StatefulWidget {
  const AddMenuButton({super.key, required this.size, required this.options});

  final double size;
  final List<AddMenuOption> options;

  @override
  State<AddMenuButton> createState() => _AddMenuButtonState();
}

class _AddMenuButtonState extends State<AddMenuButton>
    with SingleTickerProviderStateMixin {
  final LayerLink _link = LayerLink();
  OverlayEntry? _entry;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    reverseDuration: const Duration(milliseconds: 200),
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );

  void _toggle() => _entry == null ? _open() : _close();

  void _open() {
    HapticFeedback.selectionClick();
    _entry = OverlayEntry(builder: _buildOverlay);
    Overlay.of(context).insert(_entry!);
    setState(() {});
    _controller.forward();
  }

  Future<void> _close([VoidCallback? then]) async {
    if (_entry == null || _controller.status == AnimationStatus.reverse) return;
    await _controller.reverse();
    _entry?.remove();
    _entry = null;
    if (mounted) setState(() {});
    then?.call();
  }

  Widget _buildOverlay(BuildContext context) {
    return Stack(
      children: [
        // dim background, tap to close
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _close,
            child: FadeTransition(
              opacity: _curve,
              child: ColoredBox(color: Colors.black.withValues(alpha: 0.35)),
            ),
          ),
        ),

        // menu card, anchored above the button's right edge
        CompositedTransformFollower(
          link: _link,
          targetAnchor: Alignment.topRight,
          followerAnchor: Alignment.bottomRight,
          offset: const Offset(0, -8),
          showWhenUnlinked: false,
          child: _MenuCard(
            options: widget.options,
            animation: _curve,
            onSelect: (option) => _close(option.onTap),
          ),
        ),

        // the "×" copy, drawn exactly over the real button
        CompositedTransformFollower(
          link: _link,
          showWhenUnlinked: false,
          child: GestureDetector(
            onTap: _close,
            child: _PlusVisual(size: widget.size, turns: _curve),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _entry?.remove();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _link,
      child: GestureDetector(
        onTap: _toggle,
        // hidden while the overlay copy is showing, so shadows don't double up
        child: Opacity(
          opacity: _entry == null ? 1 : 0,
          child: _PlusVisual(size: widget.size, turns: _curve),
        ),
      ),
    );
  }
}

class _PlusVisual extends StatelessWidget {
  const _PlusVisual({required this.size, required this.turns});

  final double size;
  final Animation<double> turns;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: scheme.primary.withValues(alpha: 0.16), // soft halo
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(scheme.primary, Colors.white, 0.18)!,
              scheme.primary,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: scheme.primary.withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: RotationTransition(
          turns: turns.drive(Tween<double>(begin: 0, end: 0.125)), // 45°
          child: Icon(Icons.add_rounded, size: 32, color: scheme.onPrimary),
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.options,
    required this.animation,
    required this.onSelect,
  });

  final List<AddMenuOption> options;
  final Animation<double> animation;
  final ValueChanged<AddMenuOption> onSelect;

  static const double _width = 270;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    // the card starts slightly after the button begins rotating
    final cardAnim = animation.drive(CurveTween(curve: const Interval(0.1, 1)));

    return FadeTransition(
      opacity: cardAnim,
      child: SlideTransition(
        position: cardAnim.drive(
          Tween(begin: const Offset(0, 0.06), end: Offset.zero),
        ),
        child: ScaleTransition(
          scale: cardAnim.drive(Tween(begin: 0.88, end: 1.0)),
          alignment: Alignment.bottomRight,
          child: Container(
            width: _width,
            decoration: BoxDecoration(
              color: extra.glassCard,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF8D5A2B).withValues(alpha: 0.2),
                  blurRadius: 28,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Material(
              type: MaterialType.transparency,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < options.length; i++) ...[
                    _MenuRow(
                      option: options[i],
                      onTap: () => onSelect(options[i]),
                    ),
                    if (i != options.length - 1)
                      Divider(
                        height: 1,
                        thickness: 1,
                        indent: AppSpacing.lg,
                        endIndent: AppSpacing.lg,
                        color: extra.cardBorder.withValues(alpha: 0.6),
                      ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.option, required this.onTap});

  final AddMenuOption option;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md + 2,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option.title,
                    style: AppTextStyles.settingsRowLabel
                        .copyWith(color: scheme.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    option.subtitle,
                    style: AppTextStyles.promoSubtitle
                        .copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: extra.chipFill,
              ),
              child: Icon(option.icon, size: 20, color: scheme.primary),
            ),
          ],
        ),
      ),
    );
  }
}