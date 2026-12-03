import 'dart:ui';

import 'package:flutter/material.dart';

import 'theme.dart';

void zaNote(BuildContext context, String text) {
  final ScaffoldMessengerState m = ScaffoldMessenger.of(context);
  m.hideCurrentSnackBar();
  m.showSnackBar(SnackBar(content: Text(text)));
}

/// «Уменьшение прозрачности» в телефоне -> панели становятся плотными.
bool zaSolid(BuildContext context) =>
    MediaQuery.maybeOf(context)?.highContrast ?? false;

class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.radius = 26,
    this.blur = 22,
    this.onDark = false,
  });

  final Widget child;
  final double radius;
  final double blur;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final bool solid = zaSolid(context);
    final bool dark = onDark || Theme.of(context).brightness == Brightness.dark;
    final BorderRadius br = BorderRadius.circular(radius);
    final Color fill = dark ? const Color(0xFF14161C) : Colors.white;

    final Widget inner = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: br,
        color: solid ? fill : fill.withOpacity(dark ? 0.55 : 0.62),
        border: solid
            ? null
            : Border.all(color: Colors.white.withOpacity(dark ? 0.18 : 0.55)),
      ),
      child: child,
    );

    if (solid) return ClipRRect(borderRadius: br, child: inner);
    return ClipRRect(
      borderRadius: br,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: inner,
      ),
    );
  }
}

class GlassButton extends StatelessWidget {
  const GlassButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.expand = false,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final Color fg = dark ? Colors.white : ZaBrand.ink;
    return GlassPanel(
      radius: 18,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            constraints: const BoxConstraints(minHeight: 52, minWidth: 44),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (icon != null) ...<Widget>[
                  Icon(icon, size: 22, color: fg),
                  const SizedBox(width: 10),
                ],
                Flexible(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: fg, fontSize: 16, fontWeight: FontWeight.w600),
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

class StepNotice extends StatelessWidget {
  const StepNotice({
    super.key,
    required this.step,
    required this.title,
    required this.text,
  });

  final int step;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1D2027) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: dark ? const Color(0xFF2A2E37) : const Color(0xFFE6E8EE)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ZaBrand.red.withOpacity(0.10),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text('$step',
                style: const TextStyle(
                    color: ZaBrand.red,
                    fontWeight: FontWeight.w700,
                    fontSize: 15)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(text,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.35,
                      color: dark ? const Color(0xFFA8AEBB) : ZaBrand.muted,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Image.asset(ZaBrand.mark, width: 34, height: 34),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800)),
              if (subtitle != null)
                Text(subtitle!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFFA8AEBB)
                          : ZaBrand.muted,
                    )),
            ],
          ),
        ),
      ],
    );
  }
}
