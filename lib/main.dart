import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:labhome/app_brand.dart';
import 'package:labhome/app_language.dart';
import 'package:labhome/create_request_screen.dart';
import 'package:labhome/my_orders_screen.dart';
import 'package:labhome/order_models.dart';
import 'package:labhome/order_details_screen.dart';
import 'package:labhome/patient_dashboard_screen.dart';
import 'package:labhome/settings_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final savedLanguageCode = preferences.getString(_languagePreferenceKey);
  final initialLanguage = _languageFromCode(savedLanguageCode);

  runApp(LabhomeApp(initialLanguage: initialLanguage));
}

const _languagePreferenceKey = 'selected_language';

AppLanguage _languageFromCode(String? code) {
  switch (code) {
    case 'en':
      return AppLanguage.en;
    case 'ar':
      return AppLanguage.ar;
    case 'fr':
    default:
      return AppLanguage.fr;
  }
}

class AppRoutes {
  static const onboarding = '/';
  static const roleSelection = '/role-selection';
  static const login = '/login';
  static const experimentalAccess = '/experimental-access';
  static const patientDashboard = '/patient-dashboard';
  static const settings = '/settings';
  static const myOrders = '/my-orders';
  static const createRequest = '/create-request';
  static const orderDetails = '/order-details';
}

class LabhomeApp extends StatefulWidget {
  const LabhomeApp({super.key, required this.initialLanguage});

  final AppLanguage initialLanguage;

  @override
  State<LabhomeApp> createState() => _LabhomeAppState();
}

class _LabhomeAppState extends State<LabhomeApp> {
  bool isDarkMode = true;
  late AppLanguage currentLanguage;

  @override
  void initState() {
    super.initState();
    currentLanguage = widget.initialLanguage;
  }

  void _setDarkMode(bool value) {
    setState(() => isDarkMode = value);
  }

  Future<void> _setLanguage(AppLanguage language) async {
    setState(() => currentLanguage = language);
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_languagePreferenceKey, language.locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.onboarding,
      locale: currentLanguage.locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
        Locale('fr'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: HomeLabColors.primary,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: HomeLabColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: HomeLabColors.primary,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: HomeLabColors.darkBackground,
        canvasColor: HomeLabColors.darkSurface,
        cardColor: HomeLabColors.darkCard,
        dividerColor: Colors.white12,
        appBarTheme: const AppBarTheme(
          backgroundColor: HomeLabColors.darkBackground,
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: HomeLabColors.darkCard,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: HomeLabColors.darkOutline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: HomeLabColors.darkOutline),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: HomeLabColors.primary, width: 2),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: HomeLabColors.darkCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      routes: {
        AppRoutes.onboarding: (context) => OnboardingScreen(
          isDarkMode: isDarkMode,
          currentLanguage: currentLanguage,
          onThemeModeChanged: _setDarkMode,
          onLanguageChanged: _setLanguage,
        ),
        AppRoutes.roleSelection: (context) => RoleSelectionScreen(
          currentLanguage: currentLanguage,
        ),
        AppRoutes.login: (context) => LoginScreen(currentLanguage: currentLanguage),
        AppRoutes.experimentalAccess: (context) => const ExperimentalAccessScreen(),
        AppRoutes.patientDashboard: (context) => const PatientDashboardScreen(),
        AppRoutes.settings: (context) => SettingsScreen(
          currentLanguage: currentLanguage,
          onLanguageChanged: _setLanguage,
        ),
        AppRoutes.myOrders: (context) => const MyOrdersScreen(),
        AppRoutes.createRequest: (context) => const CreateRequestScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.orderDetails) {
          final order = settings.arguments is DeliveryOrder
              ? settings.arguments! as DeliveryOrder
              : sampleDeliveryOrder;

          return MaterialPageRoute<void>(
            builder: (context) => OrderDetailsScreen(order: order),
            settings: settings,
          );
        }

        return null;
      },
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.isDarkMode,
    required this.currentLanguage,
    required this.onThemeModeChanged,
    required this.onLanguageChanged,
  });

  final bool isDarkMode;
  final AppLanguage currentLanguage;
  final ValueChanged<bool> onThemeModeChanged;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = widget.isDarkMode;
    final language = widget.currentLanguage;
    final backgroundColor = isDarkMode
        ? HomeLabColors.darkBackground
        : HomeLabColors.background;
    final cardColor = isDarkMode
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.white;
    final primaryTextColor = isDarkMode
        ? Colors.white
        : HomeLabColors.primaryDeep;
    final secondaryTextColor = isDarkMode ? Colors.white70 : Colors.black54;
    final chipBorder = isDarkMode ? Colors.white12 : Colors.black12;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildThemeToggle(isDarkMode),
                    _buildLanguageSelector(isDarkMode),
                  ],
                ),
                const SizedBox(height: 30),
                _buildLogo(isDarkMode),
                const SizedBox(height: 30),
                Text(
                  'LABHOME',
                  style: TextStyle(
                    color: primaryTextColor,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppText.brandTitle(language),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: primaryTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppText.brandDescription(language),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: secondaryTextColor,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 32),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _buildFeatureChip(
                      AppText.patient(language),
                      cardColor,
                      chipBorder,
                      secondaryTextColor,
                    ),
                    _buildFeatureChip(
                      AppText.deliveryAgent(language),
                      cardColor,
                      chipBorder,
                      secondaryTextColor,
                    ),
                    _buildFeatureChip(
                      AppText.threeLanguages(language),
                      cardColor,
                      chipBorder,
                      secondaryTextColor,
                    ),
                  ],
                ),
                const SizedBox(height: 48),
                _buildPrimaryButton(AppText.start(language), () {
                  Navigator.of(context).pushNamed(AppRoutes.roleSelection);
                }),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.login);
                  },
                  style: TextButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: Text(
                    AppText.signIn(language),
                    style: TextStyle(
                      color: isDarkMode
                          ? HomeLabColors.primaryLight
                          : HomeLabColors.primaryDark,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThemeToggle(bool isDarkMode) {
    final language = widget.currentLanguage;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.white.withValues(alpha: 0.08)
            : Colors.black.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isDarkMode ? Colors.white12 : Colors.black12,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isDarkMode
                ? AppText.darkMode(language)
                : AppText.lightMode(language),
            style: TextStyle(
              color: isDarkMode ? Colors.white : HomeLabColors.primaryDeep,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
          const SizedBox(width: 8),
          Switch.adaptive(
            value: isDarkMode,
            activeThumbColor: HomeLabColors.primary,
            activeTrackColor: HomeLabColors.primary.withValues(alpha: 0.4),
            onChanged: widget.onThemeModeChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector(bool dark) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: dark
            ? Colors.white.withValues(alpha: 0.1)
            : Colors.black.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _langBtn(AppLanguage.en, dark),
          _langBtn(AppLanguage.ar, dark),
          _langBtn(AppLanguage.fr, dark),
        ],
      ),
    );
  }

  Widget _langBtn(AppLanguage language, bool dark) {
    final selected = widget.currentLanguage == language;

    return GestureDetector(
      onTap: () => widget.onLanguageChanged(language),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? HomeLabColors.primaryDark : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          language.code,
          style: TextStyle(
            color: selected
                ? Colors.white
                : (dark ? Colors.white38 : Colors.black38),
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(bool dark) {
    final shadowColor = dark
        ? Colors.black.withValues(alpha: 0.28)
        : HomeLabColors.primaryDeep.withValues(alpha: 0.12);

    return SizedBox(
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            bottom: 18,
            child: IgnorePointer(
              child: Container(
                width: 220,
                height: 34,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: shadowColor,
                      blurRadius: 34,
                      spreadRadius: 6,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Image.asset(
              'assets/illustration.png',
              height: 320,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
              isAntiAlias: true,
              gaplessPlayback: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureChip(
    String label,
    Color bg,
    Color border,
    Color text,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: text,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton(String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: HomeLabColors.primaryGradient,
        ),
        boxShadow: [
          BoxShadow(
            color: HomeLabColors.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key, required this.currentLanguage});

  final AppLanguage currentLanguage;

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final language = widget.currentLanguage;
    final backgroundColor = isDarkMode
        ? HomeLabColors.darkBackground
        : Colors.white;
    final cardColor = isDarkMode ? HomeLabColors.darkCard : Colors.white;
    final titleColor = isDarkMode ? Colors.white : const Color(0xFF12181F);
    final subtitleColor = isDarkMode ? Colors.white70 : Colors.black54;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: titleColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppText.back(language),
          style: TextStyle(
            color: titleColor,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: HomeLabColors.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.science_outlined,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              AppText.chooseRole(language),
              style: TextStyle(
                color: titleColor,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              AppText.brandTitle(language),
              style: TextStyle(color: subtitleColor, fontSize: 16, height: 1.4),
            ),
            const SizedBox(height: 40),
            _buildRoleCard(
              title: AppText.patientRoleTitle(language),
              description: AppText.patientRoleDescription(language),
              icon: Icons.medical_services_outlined,
              iconBgColor: HomeLabColors.primaryLight,
              iconColor: HomeLabColors.primary,
              cardColor: cardColor,
              textColor: titleColor,
              subTextColor: subtitleColor,
              isDarkMode: isDarkMode,
              onTap: () {
                Navigator.of(context).pushNamed(AppRoutes.login);
              },
            ),
            const SizedBox(height: 20),
            _buildRoleCard(
              title: AppText.courierRoleTitle(language),
              description: AppText.courierRoleDescription(language),
              icon: Icons.local_shipping_outlined,
              iconBgColor: const Color(0xFFFFE9B1),
              iconColor: const Color(0xFFE5A500),
              cardColor: cardColor,
              textColor: titleColor,
              subTextColor: subtitleColor,
              isDarkMode: isDarkMode,
              onTap: () {},
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleCard({
    required String title,
    required String description,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required Color cardColor,
    required Color textColor,
    required Color subTextColor,
    required bool isDarkMode,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
          border: isDarkMode
              ? Border.all(color: Colors.white.withValues(alpha: 0.05))
              : null,
        ),
        child: Row(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: isDarkMode
                    ? iconColor.withValues(alpha: 0.15)
                    : iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(color: subTextColor, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.currentLanguage});

  final AppLanguage currentLanguage;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isEmailSelected = true;
  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final language = widget.currentLanguage;
    final bgColor = isDarkMode ? HomeLabColors.darkBackground : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final subTextColor = isDarkMode ? Colors.white70 : Colors.black54;
    final inputFillColor = isDarkMode ? HomeLabColors.darkCard : Colors.white;
    final inputBorderColor = isDarkMode
        ? HomeLabColors.darkOutline
        : Colors.grey.shade300;
    final toggleBgColor = isDarkMode
        ? HomeLabColors.darkSurface
        : Colors.grey.shade200;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppText.back(language),
          style: TextStyle(color: textColor, fontSize: 18),
        ),
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                color: HomeLabColors.primaryLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.medical_services_outlined,
                color: HomeLabColors.primary,
                size: 40,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              AppText.loginTitle(language),
              style: TextStyle(
                color: textColor,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppText.loginSubtitle(language),
              style: TextStyle(color: subTextColor, fontSize: 16),
            ),
            const SizedBox(height: 32),
            Container(
              height: 56,
              decoration: BoxDecoration(
                color: toggleBgColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      AnimatedAlign(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        alignment: isEmailSelected
                            ? Alignment.centerLeft
                            : Alignment.centerRight,
                        child: Container(
                          width: constraints.maxWidth / 2,
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? HomeLabColors.primaryDark
                                : HomeLabColors.primarySurface,
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () =>
                                  setState(() => isEmailSelected = true),
                              borderRadius: BorderRadius.circular(30),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.email_outlined,
                                      size: 20,
                                      color: isEmailSelected
                                          ? (isDarkMode
                                                ? Colors.white
                                          : HomeLabColors.primaryDark)
                                          : subTextColor,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      AppText.loginByEmail(language),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: isEmailSelected
                                            ? (isDarkMode
                                                  ? Colors.white
                                              : HomeLabColors.primaryDark)
                                            : subTextColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                        height: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              onTap: () =>
                                  setState(() => isEmailSelected = false),
                              borderRadius: BorderRadius.circular(30),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'G',
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      AppText.loginByGoogle(language),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: !isEmailSelected
                                            ? (isDarkMode
                                                  ? Colors.white
                                                  : Colors.black87)
                                            : subTextColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                        height: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            _buildInputLabel(AppText.emailLabel(language), textColor),
            const SizedBox(height: 8),
            TextFormField(
              style: TextStyle(color: textColor),
              decoration: InputDecoration(
                hintText: 'name@example.com',
                hintStyle: TextStyle(
                  color: subTextColor.withValues(alpha: 0.5),
                ),
                prefixIcon: Icon(Icons.email_outlined, color: subTextColor),
                filled: true,
                fillColor: inputFillColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: inputBorderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: inputBorderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: HomeLabColors.primary,
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildInputLabel(AppText.passwordLabel(language), textColor),
            const SizedBox(height: 8),
            TextFormField(
              obscureText: obscurePassword,
              style: TextStyle(color: textColor),
              decoration: InputDecoration(
                hintText: '••••••••',
                hintStyle: TextStyle(
                  color: subTextColor.withValues(alpha: 0.5),
                ),
                prefixIcon: Icon(Icons.lock_outline, color: subTextColor),
                suffixIcon: IconButton(
                  icon: Icon(
                    obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: subTextColor,
                  ),
                  onPressed: () {
                    setState(() => obscurePassword = !obscurePassword);
                  },
                ),
                filled: true,
                fillColor: inputFillColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: inputBorderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: inputBorderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: HomeLabColors.primary,
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: Text(
                  AppText.forgotPassword(language),
                  style: const TextStyle(
                    color: HomeLabColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: HomeLabColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  AppText.loginTitle(language),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.experimentalAccess);
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: HomeLabColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  AppText.experimentalRegistration(language),
                  style: const TextStyle(
                    color: HomeLabColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputLabel(String text, Color color) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class ExperimentalAccessScreen extends StatelessWidget {
  const ExperimentalAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final language = appLanguageFromContext(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDarkMode ? HomeLabColors.darkCard : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final subTextColor = isDarkMode ? Colors.white70 : Colors.black54;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppText.experimentalAccessTitle(language)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppText.experimentalAccessTitle(language),
              style: TextStyle(
                color: textColor,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              AppText.experimentalAccessDescription(language),
              style: TextStyle(color: subTextColor, height: 1.5),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildAccessTile(
                    context,
                    title: AppText.openDashboard(language),
                    icon: Icons.dashboard_outlined,
                    surfaceColor: surfaceColor,
                    routeName: AppRoutes.patientDashboard,
                  ),
                  _buildAccessTile(
                    context,
                    title: AppText.openOrders(language),
                    icon: Icons.inventory_2_outlined,
                    surfaceColor: surfaceColor,
                    routeName: AppRoutes.myOrders,
                  ),
                  _buildAccessTile(
                    context,
                    title: AppText.openCreateRequest(language),
                    icon: Icons.add_box_outlined,
                    surfaceColor: surfaceColor,
                    routeName: AppRoutes.createRequest,
                  ),
                  _buildAccessTile(
                    context,
                    title: AppText.openSettings(language),
                    icon: Icons.settings_outlined,
                    surfaceColor: surfaceColor,
                    routeName: AppRoutes.settings,
                  ),
                  _buildAccessTile(
                    context,
                    title: AppText.openOrderDetails(language),
                    icon: Icons.description_outlined,
                    surfaceColor: surfaceColor,
                    routeName: AppRoutes.orderDetails,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccessTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color surfaceColor,
    required String routeName,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: HomeLabColors.primarySurface,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: HomeLabColors.primary),
        ),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () {
          if (routeName == AppRoutes.orderDetails) {
            Navigator.of(context).pushNamed(
              routeName,
              arguments: sampleDeliveryOrder,
            );
            return;
          }
          Navigator.of(context).pushNamed(routeName);
        },
      ),
    );
  }
}
