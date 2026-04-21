import 'package:flutter/material.dart';

import 'package:labhome/app_brand.dart';
import 'package:labhome/app_language.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.currentLanguage,
    required this.onLanguageChanged,
  });

  final AppLanguage currentLanguage;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool pushNotify = true;
  bool smsNotify = true;
  bool emailNotify = false;

  @override
  Widget build(BuildContext context) {
    final language = widget.currentLanguage;
    const scaffoldBg = Color(0xFFF8FAFC);

    return Scaffold(
      backgroundColor: scaffoldBg,
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: HomeLabColors.primary,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileCard(),
                  const SizedBox(height: 24),
                  _buildSectionTitle(AppText.language(language)),
                  _buildLanguageCard(),
                  const SizedBox(height: 24),
                  _buildSectionTitle(AppText.notifications(language)),
                  _buildNotificationCard(),
                  const SizedBox(height: 24),
                  _buildSectionTitle(AppText.about(language)),
                  _buildAboutCard(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: HomeLabColors.primaryGradient,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.search, color: Colors.white),
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white24,
                child: Icon(Icons.person, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            AppText.settings(widget.currentLanguage),
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            AppText.profile(widget.currentLanguage),
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Stack(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: HomeLabColors.primaryLight,
                    child: Text(
                      'A',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: HomeLabColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ahmed Hassan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: HomeLabColors.primarySurface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        AppText.patient(widget.currentLanguage),
                        style: const TextStyle(
                          color: HomeLabColors.primary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.edit_outlined, color: Colors.grey),
            ],
          ),
          const Divider(height: 32),
          _buildInfoRow(Icons.email_outlined, 'user@labhome.com'),
          const SizedBox(height: 12),
          _buildInfoRow(Icons.phone_outlined, '+213 555 0101'),
        ],
      ),
    );
  }

  Widget _buildLanguageCard() {
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildLangItem(
            Icons.language,
            AppText.language(widget.currentLanguage),
            widget.currentLanguage.displayName,
            true,
            showCheck: true,
          ),
          _buildLangItem(
            null,
            AppLanguage.en.displayName,
            AppLanguage.en.countryCode,
            false,
            isSelected: widget.currentLanguage == AppLanguage.en,
            onTap: () => widget.onLanguageChanged(AppLanguage.en),
          ),
          _buildLangItem(
            null,
            AppLanguage.ar.displayName,
            AppLanguage.ar.countryCode,
            false,
            isSelected: widget.currentLanguage == AppLanguage.ar,
            onTap: () => widget.onLanguageChanged(AppLanguage.ar),
          ),
          _buildLangItem(
            Icons.star,
            AppLanguage.fr.displayName,
            AppLanguage.fr.countryCode,
            false,
            isSelected: widget.currentLanguage == AppLanguage.fr,
            onTap: () => widget.onLanguageChanged(AppLanguage.fr),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard() {
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildSwitchRow(
            Icons.notifications_outlined,
            AppText.pushNotifications(widget.currentLanguage),
            pushNotify,
            (v) => setState(() => pushNotify = v),
            HomeLabColors.primary,
          ),
          _buildSwitchRow(
            Icons.phone_android_outlined,
            AppText.smsNotifications(widget.currentLanguage),
            smsNotify,
            (v) => setState(() => smsNotify = v),
            HomeLabColors.primaryDark,
          ),
          _buildSwitchRow(
            Icons.mail_outline,
            AppText.emailNotifications(widget.currentLanguage),
            emailNotify,
            (v) => setState(() => emailNotify = v),
            HomeLabColors.warning,
          ),
        ],
      ),
    );
  }

  Widget _buildAboutCard() {
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildMenuLink(
            Icons.person_outline,
            AppText.editProfile(widget.currentLanguage),
          ),
          _buildMenuLink(
            Icons.shield_outlined,
            AppText.privacyPolicy(widget.currentLanguage),
          ),
          _buildMenuLink(
            Icons.help_outline,
            AppText.helpSupport(widget.currentLanguage),
          ),
          _buildMenuLink(Icons.info_outline, AppText.version(widget.currentLanguage)),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey),
        const SizedBox(width: 12),
        Text(text, style: const TextStyle(fontSize: 15, color: Colors.black87)),
      ],
    );
  }

  Widget _buildLangItem(
    IconData? icon,
    String title,
    String code,
    bool isHeader, {
    bool isSelected = false,
    bool showCheck = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: icon != null
          ? Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: HomeLabColors.primarySurface,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: HomeLabColors.primary),
            )
          : Text(
              code,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      subtitle: isHeader
          ? Text(code, style: const TextStyle(fontSize: 12))
          : null,
      trailing: (isSelected || showCheck)
          ? const Icon(Icons.check, color: HomeLabColors.primary, size: 20)
          : null,
    );
  }

  Widget _buildSwitchRow(
    IconData icon,
    String title,
    bool value,
    Function(bool) onChanged,
    Color iconCol,
  ) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconCol.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: iconCol),
      ),
      title: Text(title, style: const TextStyle(fontSize: 15)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: HomeLabColors.primary,
      ),
    );
  }

  Widget _buildMenuLink(IconData icon, String title) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: HomeLabColors.primarySurface,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: HomeLabColors.primary),
      ),
      title: Text(title, style: const TextStyle(fontSize: 15)),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: HomeLabColors.primary,
      unselectedItemColor: Colors.grey,
      showSelectedLabels: true,
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.settings),
          label: AppText.settings(widget.currentLanguage),
        ),
        const BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person_outline),
          label: AppText.profile(widget.currentLanguage),
        ),
      ],
    );
  }
}
