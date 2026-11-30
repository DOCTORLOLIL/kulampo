import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Kulampo look: purple, colorful and young. Rubik font (Hebrew, Arabic, Latin, Cyrillic).
class AppTheme {
  static const Color purple = Color(0xFF7B2FF7);
  static const Color deepPurple = Color(0xFF4A0FB0);
  static const Color pink = Color(0xFFFF3D8B);
  static const Color yellow = Color(0xFFFFC93C);

  static const LinearGradient gradient =
      LinearGradient(colors: [deepPurple, purple, pink], begin: AlignmentDirectional.topStart, end: AlignmentDirectional.bottomEnd);

  static ThemeData _build(Brightness b) {
    final cs = ColorScheme.fromSeed(
      seedColor: purple,
      primary: b == Brightness.light ? purple : null,
      secondary: pink,
      tertiary: yellow,
      brightness: b,
    );
    final base = ThemeData(useMaterial3: true, colorScheme: cs);
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
    return base.copyWith(
      textTheme: GoogleFonts.rubikTextTheme(base.textTheme),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.rubik(fontSize: 22, fontWeight: FontWeight.w700, color: cs.onSurface),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: cs.surfaceContainerLow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
      filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(shape: shape, minimumSize: const Size(48, 48), padding: const EdgeInsets.symmetric(horizontal: 20))),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(shape: shape, minimumSize: const Size(48, 48))),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surfaceContainerHighest.withValues(alpha: 0.5),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      chipTheme: base.chipTheme.copyWith(shape: const StadiumBorder()),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: cs.primaryContainer,
        labelTextStyle: WidgetStatePropertyAll(GoogleFonts.rubik(fontSize: 12, fontWeight: FontWeight.w500)),
      ),
      listTileTheme: const ListTileThemeData(minVerticalPadding: 10),
    );
  }

  static final ThemeData light = _build(Brightness.light);
  static final ThemeData dark = _build(Brightness.dark);
}

/// Purple-to-pink header strip used on main screens.
class GradientHeader extends StatelessWidget {
  const GradientHeader({super.key, required this.child, this.padding = const EdgeInsets.all(20)});
  final Widget child;
  final EdgeInsetsGeometry padding;
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        decoration: BoxDecoration(gradient: AppTheme.gradient, borderRadius: BorderRadius.circular(22)),
        margin: const EdgeInsets.all(12),
        padding: padding,
        child: DefaultTextStyle.merge(style: const TextStyle(color: Colors.white), child: IconTheme.merge(data: const IconThemeData(color: Colors.white), child: child)),
      );
}
