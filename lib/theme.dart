// The look of StyleTS: colours, fonts, the app theme and a few shared
// widgets. Every screen uses these, so the whole app feels the same.
//
// Final task: appTheme() also builds a LIGHT version. Screens ask the theme
// for their text colour (context.ink(...)) instead of writing Colors.white,
// so the same screens work in both Dark and Light mode.
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import 'models.dart';

/// Base colours: a soft, slightly warm black (dark) and a warm paper white
/// (light).
class AppColors {
  static const bg = Color(0xFF0B0B0E);
  static const surface = Color(0xFF141418);
  static const surfaceHigh = Color(0xFF1D1D23);
  static const line = Color(0x1AFFFFFF); // white at 10%

  static const bgLight = Color(0xFFF6F3EF);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const surfaceHighLight = Color(0xFFEFEBE6);
  static const lineLight = Color(0x1F000000); // black at 12%
  static const inkLight = Color(0xFF16161B);

  /// StyleTS lilac, used before the user has picked an aesthetic.
  static const brand = Color(0xFFB8A1E3);
}

// Big headings use a serif font, like a fashion magazine.
// Android has no Georgia, but it maps that name to its built-in serif
// font, so no font files need to be downloaded.
const _serifFamily = 'Georgia';
const _serifFallback = ['serif', 'Noto Serif', 'Times New Roman'];

/// Text style for serif headings.
TextStyle serif(
  double size, {
  FontWeight weight = FontWeight.w700,
  FontStyle? style,
  Color? color,
  double height = 1.08,
}) => TextStyle(
  fontFamily: _serifFamily,
  fontFamilyFallback: _serifFallback,
  fontSize: size,
  fontWeight: weight,
  fontStyle: style,
  color: color,
  height: height,
  letterSpacing: -0.4,
);

/// Black or white: whichever is easier to read on top of [c].
Color onColor(Color c) =>
    ThemeData.estimateBrightnessForColor(c) == Brightness.dark
    ? Colors.white
    : const Color(0xFF111114);

/// [c] made easy to read as text on the background.
/// Dark mode: very dark colours are lightened.
/// Light mode: light colours are darkened.
Color readable(Color c, [Brightness on = Brightness.dark]) {
  if (on == Brightness.dark) {
    return c.computeLuminance() < 0.15 ? Color.lerp(c, Colors.white, 0.4)! : c;
  }
  return c.computeLuminance() > 0.25 ? Color.lerp(c, Colors.black, 0.4)! : c;
}

/// Small helpers so screens follow the current Light / Dark theme.
extension StyleContext on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  /// The main text colour (white in dark mode, ink in light mode) at [alpha].
  Color ink([double alpha = 1]) =>
      Theme.of(this).colorScheme.onSurface.withValues(alpha: alpha);

  /// [c] made easy to read on the current background.
  Color readableOn(Color c) => readable(c, Theme.of(this).brightness);
}

/// The app theme. [accent] is the colour of the user's aesthetic.
/// [brightness] chooses the Dark (default) or Light version.
ThemeData appTheme(Color accent, {Brightness brightness = Brightness.dark}) {
  final dark = brightness == Brightness.dark;
  final bg = dark ? AppColors.bg : AppColors.bgLight;
  final surface = dark ? AppColors.surface : AppColors.surfaceLight;
  final surfaceHigh = dark ? AppColors.surfaceHigh : AppColors.surfaceHighLight;
  final line = dark ? AppColors.line : AppColors.lineLight;
  final ink = dark ? Colors.white : AppColors.inkLight;
  final text = readable(accent, brightness);

  final on = onColor(accent);
  final scheme = ColorScheme.fromSeed(seedColor: accent, brightness: brightness)
      .copyWith(
        primary: accent,
        onPrimary: on,
        surface: surface,
        onSurface: ink,
        surfaceContainerHigh: surfaceHigh,
        surfaceContainerHighest: surfaceHigh,
        outlineVariant: line,
      );

  final field = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: line),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: bg,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ink.withValues(alpha: dark ? 0.05 : 0.04),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: field,
      enabledBorder: field,
      focusedBorder: field.copyWith(
        borderSide: BorderSide(color: accent, width: 1.6),
      ),
      labelStyle: TextStyle(color: ink.withValues(alpha: 0.6)),
      floatingLabelStyle: TextStyle(color: text, fontWeight: FontWeight.w600),
      hintStyle: TextStyle(color: ink.withValues(alpha: 0.3)),
      prefixIconColor: ink.withValues(alpha: 0.54),
      suffixIconColor: ink.withValues(alpha: 0.54),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: on,
        disabledBackgroundColor: ink.withValues(alpha: 0.08),
        disabledForegroundColor: ink.withValues(alpha: 0.38),
        minimumSize: const Size(64, 56),
        padding: const EdgeInsets.symmetric(horizontal: 28),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: text,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: accent,
      foregroundColor: on,
      shape: const StadiumBorder(),
      extendedTextStyle: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: surfaceHigh,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      dragHandleColor: ink.withValues(alpha: 0.24),
      modalBarrierColor: dark
          ? const Color(0xB3000000)
          : const Color(0x73000000),
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: surfaceHigh,
      contentTextStyle: TextStyle(color: ink),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: accent,
      selectionColor: accent.withValues(alpha: 0.35),
      selectionHandleColor: accent,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: text),
  );
}

/// An icon for each aesthetic.
IconData aestheticIcon(String id) => switch (id) {
  'grunge' => Icons.grain,
  'indie' => Icons.headphones,
  'rock_punk' => Icons.bolt,
  'soft_boy' => Icons.spa_outlined,
  'y2k' => Icons.auto_awesome,
  'dark_academia' => Icons.menu_book,
  'streetwear' => Icons.skateboarding,
  _ => Icons.checkroom,
};

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// '2026-11-27T15:39:12.000' -> '27 Nov 2026'
String formatDate(String iso) {
  final d = DateTime.tryParse(iso);
  return d == null ? '' : '${d.day} ${_months[d.month - 1]} ${d.year}';
}

/// 'demo@test.com' -> 'Demo'
String displayName(String email) {
  final name = email
      .split('@')
      .first
      .split(RegExp(r'[._\-+0-9]'))
      .firstWhere((part) => part.isNotEmpty, orElse: () => email);
  return name[0].toUpperCase() + name.substring(1);
}

// ======================= SHARED WIDGETS =======================

/// Background with a soft coloured glow in the corner.
/// When [color] changes (a new aesthetic), the glow fades to the new colour.
class GlowBackground extends StatelessWidget {
  const GlowBackground({
    super.key,
    required this.color,
    this.extra = const [],
    required this.child,
  });

  final Color color;

  /// Optional extra glows for the other corners.
  final List<Color> extra;
  final Widget child;

  static const _spots = [
    Alignment(1.3, -0.2),
    Alignment(-1.2, 0.9),
    Alignment(1.1, 1.2),
  ];

  Widget _glow(Alignment center, Color c, double alpha, double radius) {
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: center,
              radius: radius,
              colors: [
                c.withValues(alpha: alpha),
                c.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = context.isDark;
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: color),
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
        builder: (context, c, child) => Stack(
          fit: StackFit.expand,
          children: [
            _glow(
              const Alignment(-1.0, -1.1),
              c ?? color,
              dark ? 0.38 : 0.30,
              1.1,
            ),
            for (var i = 0; i < extra.length && i < _spots.length; i++)
              _glow(_spots[i], extra[i], dark ? 0.2 : 0.16, 0.9),
            child!,
          ],
        ),
        child: child,
      ),
    );
  }
}

/// A frosted-glass card.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    this.padding = const EdgeInsets.all(20),
    required this.child,
  });

  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = context.isDark;
    final radius = BorderRadius.circular(28);
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: dark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.white.withValues(alpha: 0.62),
            borderRadius: radius,
            border: Border.all(
              color: dark
                  ? Colors.white.withValues(alpha: 0.10)
                  : Colors.black.withValues(alpha: 0.08),
            ),
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Small spaced-out capitals above a heading ("eyebrow" text in magazines).
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 2.2,
        color: color ?? context.ink(0.6),
      ),
    );
  }
}

/// Rounded tag showing an aesthetic, e.g. [ Rock Punk ⇄].
class StylePill extends StatelessWidget {
  const StylePill({
    super.key,
    required this.aesthetic,
    this.onTap,
    this.trailing,
  });

  final Aesthetic aesthetic;
  final VoidCallback? onTap;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    final c = Color(aesthetic.color);
    final shape = StadiumBorder(
      side: BorderSide(color: c.withValues(alpha: 0.55)),
    );
    return Material(
      color: c.withValues(alpha: 0.16),
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 14, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                aestheticIcon(aesthetic.id),
                size: 16,
                color: context.readableOn(c),
              ),
              const SizedBox(width: 8),
              Text(
                aesthetic.name,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: context.ink(),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 6),
                Icon(trailing, size: 16, color: context.ink(0.6)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Red message box for errors.
class ErrorBanner extends StatelessWidget {
  const ErrorBanner(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: cs.error.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.error.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: cs.error, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: cs.error, fontSize: 13.5),
            ),
          ),
        ],
      ),
    );
  }
}
