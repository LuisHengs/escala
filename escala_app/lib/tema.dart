import 'package:material_ui/material_ui.dart';

/// As cores do app, num lugar só. Vieram do logo da paróquia (amarelo) e de
/// um azul-noite para os textos. Verde, azul e âmbar são só para estados.
abstract final class Cores {
  static const tinta = Color(0xFF1F2A44); // texto, ícones, botão escuro
  static const tinta2 = Color(0xFF566079); // texto secundário
  static const creme = Color(0xFFFBF8F1); // fundo das telas
  static const linha = Color(0xFFEAE3D2); // bordas e divisórias
  static const ouro = Color(0xFFFFD213); // amarelo do logo: ação principal
  static const ouroSuave = Color(0xFFFFF3BF);
  static const ouroTexto = Color(0xFF5E4700); // texto sobre o ouro suave
  static const verde = Color(0xFF1B6E45); // presença confirmada
  static const verdeSuave = Color(0xFFE2F3EA);
  static const azul = Color(0xFF2457A6); // troca aberta
  static const azulSuave = Color(0xFFE5EDFA);
}

/// O tema do app. Toda decisão visual (cores, botões, cartões, barras) fica
/// aqui, para as telas não repetirem estilo.
ThemeData temaDoApp() {
  const cantos14 = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(14)),
  );
  const textoBotao = TextStyle(
    fontFamily: 'Nunito',
    fontSize: 16,
    fontWeight: FontWeight.w800,
  );

  final esquema = ColorScheme.fromSeed(seedColor: Cores.tinta).copyWith(
    primary: Cores.tinta,
    onPrimary: Colors.white,
    primaryContainer: Cores.ouroSuave,
    onPrimaryContainer: Cores.tinta,
    secondary: Cores.ouro,
    onSecondary: Cores.tinta,
    secondaryContainer: Cores.ouro,
    onSecondaryContainer: Cores.tinta,
    surface: Cores.creme,
    onSurface: Cores.tinta,
    onSurfaceVariant: Cores.tinta2,
    outline: Cores.tinta2,
    outlineVariant: Cores.linha,
  );

  final bordaCampo = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: const BorderSide(color: Cores.linha),
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: esquema,
    scaffoldBackgroundColor: Cores.creme,
    appBarTheme: const AppBarTheme(
      backgroundColor: Cores.creme,
      foregroundColor: Cores.tinta,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'Fraunces',
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: Cores.tinta,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 1,
      shadowColor: Cores.tinta.withValues(alpha: 0.12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Cores.linha),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (estados) => estados.contains(WidgetState.disabled)
              ? const Color(0xFFEFEBE0)
              : Cores.ouro,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (estados) => estados.contains(WidgetState.disabled)
              ? Cores.tinta2
              : Cores.tinta,
        ),
        minimumSize: const WidgetStatePropertyAll(Size(64, 48)),
        shape: const WidgetStatePropertyAll(cantos14),
        textStyle: const WidgetStatePropertyAll(textoBotao),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        foregroundColor: const WidgetStatePropertyAll(Cores.tinta),
        side: const WidgetStatePropertyAll(
          BorderSide(color: Cores.tinta, width: 1.5),
        ),
        minimumSize: const WidgetStatePropertyAll(Size(64, 48)),
        shape: const WidgetStatePropertyAll(cantos14),
        textStyle: const WidgetStatePropertyAll(textoBotao),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: const WidgetStatePropertyAll(Cores.tinta),
        textStyle: const WidgetStatePropertyAll(
          TextStyle(
            fontFamily: 'Nunito',
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Cores.ouro,
      foregroundColor: Cores.tinta,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: Cores.ouro,
      height: 80,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (estados) => TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: estados.contains(WidgetState.selected)
              ? Cores.tinta
              : Cores.tinta2,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (estados) => IconThemeData(
          color: estados.contains(WidgetState.selected)
              ? Cores.tinta
              : Cores.tinta2,
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Cores.tinta,
      contentTextStyle: const TextStyle(color: Colors.white, fontSize: 15),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: bordaCampo,
      enabledBorder: bordaCampo,
      focusedBorder: bordaCampo.copyWith(
        borderSide: const BorderSide(color: Cores.tinta, width: 2),
      ),
    ),
    dividerTheme: const DividerThemeData(color: Cores.linha),
    listTileTheme: const ListTileThemeData(
      iconColor: Cores.tinta,
      textColor: Cores.tinta,
    ),
  );

  // Letras: Nunito em tudo; Fraunces (negrito) nos títulos grandes. Os títulos
  // de lista e de cartão (titleMedium e titleSmall) ficam em Nunito.
  final corpo = base.textTheme.apply(
    fontFamily: 'Nunito',
    bodyColor: Cores.tinta,
    displayColor: Cores.tinta,
  );
  TextStyle? titulo(TextStyle? estilo) =>
      estilo?.copyWith(fontFamily: 'Fraunces', fontWeight: FontWeight.w700);

  return base.copyWith(
    textTheme: corpo.copyWith(
      displayLarge: titulo(corpo.displayLarge),
      displayMedium: titulo(corpo.displayMedium),
      displaySmall: titulo(corpo.displaySmall),
      headlineLarge: titulo(corpo.headlineLarge),
      headlineMedium: titulo(corpo.headlineMedium),
      headlineSmall: titulo(corpo.headlineSmall),
      titleLarge: titulo(corpo.titleLarge),
    ),
  );
}
