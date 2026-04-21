import 'package:flutter/widgets.dart';

enum AppLanguage { en, ar, fr }

AppLanguage appLanguageFromLocale(Locale locale) {
  switch (locale.languageCode) {
    case 'en':
      return AppLanguage.en;
    case 'ar':
      return AppLanguage.ar;
    default:
      return AppLanguage.fr;
  }
}

AppLanguage appLanguageFromContext(BuildContext context) {
  return appLanguageFromLocale(Localizations.localeOf(context));
}

extension AppLanguageX on AppLanguage {
  Locale get locale {
    switch (this) {
      case AppLanguage.en:
        return const Locale('en');
      case AppLanguage.ar:
        return const Locale('ar');
      case AppLanguage.fr:
        return const Locale('fr');
    }
  }

  String get code {
    switch (this) {
      case AppLanguage.en:
        return 'EN';
      case AppLanguage.ar:
        return 'AR';
      case AppLanguage.fr:
        return 'FR';
    }
  }

  String get displayName {
    switch (this) {
      case AppLanguage.en:
        return 'English';
      case AppLanguage.ar:
        return 'العربية';
      case AppLanguage.fr:
        return 'Français';
    }
  }

  String get countryCode {
    switch (this) {
      case AppLanguage.en:
        return 'GB';
      case AppLanguage.ar:
        return 'SA';
      case AppLanguage.fr:
        return 'FR';
    }
  }
}

class AppText {
  const AppText._();

  static String _pick(
    AppLanguage language, {
    required String en,
    required String ar,
    required String fr,
  }) {
    switch (language) {
      case AppLanguage.en:
        return en;
      case AppLanguage.ar:
        return ar;
      case AppLanguage.fr:
        return fr;
    }
  }

  static String darkMode(AppLanguage language) =>
      _pick(language, en: 'Dark mode', ar: 'الوضع الداكن', fr: 'Mode sombre');

  static String lightMode(AppLanguage language) =>
      _pick(language, en: 'Light mode', ar: 'الوضع الفاتح', fr: 'Mode clair');

  static String brandTitle(AppLanguage language) => _pick(
    language,
    en: 'Lab results delivered to your door',
    ar: 'نتائج المختبر تصل إلى باب منزلك',
    fr: 'Résultats de laboratoire livrés à votre porte',
  );

  static String brandDescription(AppLanguage language) => _pick(
    language,
    en:
        'Connect with delivery agents who collect your medical lab results and bring them safely to your home.',
    ar:
        'تواصل مع أعوان التوصيل الذين يستلمون نتائج التحاليل الطبية ويوصلونها بأمان إلى منزلك.',
    fr:
        'Connectez-vous avec des agents de livraison qui récupèrent vos résultats de laboratoire médical et les apportent en toute sécurité à votre domicile.',
  );

  static String patient(AppLanguage language) =>
      _pick(language, en: 'Patient', ar: 'مريض', fr: 'Patient');

  static String deliveryAgent(AppLanguage language) => _pick(
    language,
    en: 'Delivery agent',
    ar: 'عون توصيل',
    fr: 'Agent de livraison',
  );

  static String threeLanguages(AppLanguage language) =>
      _pick(language, en: '3 Languages', ar: '3 لغات', fr: '3 Langues');

  static String start(AppLanguage language) =>
      _pick(language, en: 'Get started', ar: 'ابدأ الآن', fr: 'Commencer');

  static String signIn(AppLanguage language) =>
      _pick(language, en: 'Sign in', ar: 'تسجيل الدخول', fr: 'Se connecter');

  static String back(AppLanguage language) =>
      _pick(language, en: 'Back', ar: 'رجوع', fr: 'Retour');

  static String chooseRole(AppLanguage language) => _pick(
    language,
    en: 'Choose your\nrole',
    ar: 'اختر\nدورك',
    fr: 'Sélectionnez votre\nrôle',
  );

  static String patientRoleTitle(AppLanguage language) =>
      _pick(language, en: 'I am a patient', ar: 'أنا مريض', fr: 'Je suis un patient');

  static String patientRoleDescription(AppLanguage language) => _pick(
    language,
    en: 'Request delivery of your results at home',
    ar: 'اطلب توصيل نتائجك إلى المنزل',
    fr: 'Demandez la livraison de résultats à domicile',
  );

  static String courierRoleTitle(AppLanguage language) => _pick(
    language,
    en: 'I am a delivery\nagent',
    ar: 'أنا عون\nتوصيل',
    fr: 'Je suis un agent\nde livraison',
  );

  static String courierRoleDescription(AppLanguage language) => _pick(
    language,
    en: 'Deliver lab results to patients',
    ar: 'قم بتوصيل نتائج المختبر للمرضى',
    fr: 'Livrez les résultats de laboratoire aux patients',
  );

  static String loginTitle(AppLanguage language) =>
      _pick(language, en: 'Login', ar: 'تسجيل الدخول', fr: 'Connexion');

  static String loginSubtitle(AppLanguage language) => _pick(
    language,
    en: 'Login as a patient',
    ar: 'سجّل الدخول كمريض',
    fr: 'Connexion en tant que patient',
  );

  static String loginByEmail(AppLanguage language) => _pick(
    language,
    en: 'Login\nwith email',
    ar: 'الدخول\nبالبريد',
    fr: 'Connexion\npar e-mail',
  );

  static String loginByGoogle(AppLanguage language) => _pick(
    language,
    en: 'Login\nwith Google',
    ar: 'الدخول\nبواسطة Google',
    fr: 'Connexion\npar Google',
  );

  static String emailLabel(AppLanguage language) => _pick(
    language,
    en: 'Email address',
    ar: 'البريد الإلكتروني',
    fr: 'Adresse e-mail',
  );

  static String passwordLabel(AppLanguage language) =>
      _pick(language, en: 'Password', ar: 'كلمة المرور', fr: 'Mot de passe');

  static String forgotPassword(AppLanguage language) => _pick(
    language,
    en: 'Forgot password?',
    ar: 'هل نسيت كلمة المرور؟',
    fr: 'Mot de passe oublié ?',
  );

  static String language(AppLanguage language) =>
      _pick(language, en: 'Language', ar: 'اللغة', fr: 'Langue');

  static String settings(AppLanguage language) => _pick(
    language,
    en: 'Settings',
    ar: 'الإعدادات',
    fr: 'Paramètres',
  );

  static String profile(AppLanguage language) =>
      _pick(language, en: 'Profile', ar: 'الملف الشخصي', fr: 'Profil');

  static String notifications(AppLanguage language) => _pick(
    language,
    en: 'Notifications',
    ar: 'الإشعارات',
    fr: 'Notifications',
  );

  static String about(AppLanguage language) =>
      _pick(language, en: 'About', ar: 'حول', fr: 'À PROPOS');

  static String pushNotifications(AppLanguage language) => _pick(
    language,
    en: 'Push notifications',
    ar: 'إشعارات الدفع',
    fr: 'Notifications push',
  );

  static String smsNotifications(AppLanguage language) => _pick(
    language,
    en: 'SMS notifications',
    ar: 'إشعارات SMS',
    fr: 'Notifications SMS',
  );

  static String emailNotifications(AppLanguage language) => _pick(
    language,
    en: 'Email notifications',
    ar: 'إشعارات البريد الإلكتروني',
    fr: 'Notifications e-mail',
  );

  static String editProfile(AppLanguage language) => _pick(
    language,
    en: 'Edit profile',
    ar: 'تعديل الملف الشخصي',
    fr: 'Modifier le profil',
  );

  static String privacyPolicy(AppLanguage language) => _pick(
    language,
    en: 'Privacy policy',
    ar: 'سياسة الخصوصية',
    fr: 'Politique de confidentialité',
  );

  static String helpSupport(AppLanguage language) => _pick(
    language,
    en: 'Help and support',
    ar: 'المساعدة والدعم',
    fr: 'Aide et support',
  );

  static String version(AppLanguage language) =>
      _pick(language, en: 'Version 1.0.0', ar: 'الإصدار 1.0.0', fr: 'Version 1.0.0');

  static String createRequest(AppLanguage language) => _pick(
    language,
    en: 'Create request',
    ar: 'إنشاء طلب',
    fr: 'Créer une demande',
  );

  static String labName(AppLanguage language) => _pick(
    language,
    en: 'Laboratory name',
    ar: 'اسم المختبر',
    fr: 'Nom du laboratoire',
  );

  static String labAddress(AppLanguage language) => _pick(
    language,
    en: 'Laboratory address',
    ar: 'عنوان المختبر',
    fr: 'Adresse du laboratoire',
  );

  static String deliveryAddress(AppLanguage language) => _pick(
    language,
    en: 'Delivery address',
    ar: 'عنوان التوصيل',
    fr: 'Adresse de livraison',
  );

  static String useCurrentLocation(AppLanguage language) => _pick(
    language,
    en: 'Use current location',
    ar: 'استخدم الموقع الحالي',
    fr: 'Utiliser la position actuelle',
  );

  static String uploadLabDocument(AppLanguage language) => _pick(
    language,
    en: 'Upload lab document',
    ar: 'تحميل وثيقة المختبر',
    fr: 'Télécharger le document du labo',
  );

  static String uploadLabDescription(AppLanguage language) => _pick(
    language,
    en: 'Take a photo or upload the laboratory receipt/form.',
    ar: 'التقط صورة أو حمّل وصل أو استمارة المختبر.',
    fr: 'Prenez une photo ou téléchargez le reçu/formulaire du laboratoire',
  );

  static String takePhoto(AppLanguage language) =>
      _pick(language, en: 'Take a photo', ar: 'التقاط صورة', fr: 'Prendre une photo');

  static String chooseFile(AppLanguage language) =>
      _pick(language, en: 'Choose a file', ar: 'اختر ملفًا', fr: 'Choisir un fichier');

  static String greeting(AppLanguage language) =>
      _pick(language, en: 'Hello 👋', ar: 'مرحبًا 👋', fr: 'Bonjour 👋');

  static String activeOrders(AppLanguage language) => _pick(
    language,
    en: 'Active\norders',
    ar: 'الطلبات\nالنشطة',
    fr: 'Commandes\nactives',
  );

  static String totalDeliveries(AppLanguage language) => _pick(
    language,
    en: 'Total\ndeliveries',
    ar: 'إجمالي\nالطلبيات',
    fr: 'Livraisons\ntotales',
  );

  static String delivered(AppLanguage language) =>
      _pick(language, en: 'Delivered', ar: 'تم التسليم', fr: 'Livrée');

  static String rating(AppLanguage language) =>
      _pick(language, en: 'Rating', ar: 'التقييم', fr: 'Note');

  static String availableRequests(AppLanguage language, int count) => _pick(
    language,
    en: 'Available requests ($count)',
    ar: 'الطلبات المتاحة ($count)',
    fr: 'Demandes disponibles ($count)',
  );

  static String myDeliveries(AppLanguage language, int count) => _pick(
    language,
    en: 'My deliveries ($count)',
    ar: 'توصيلاتي ($count)',
    fr: 'Mes livraisons ($count)',
  );

  static String labAddressPrefix(AppLanguage language) =>
      _pick(language, en: 'Laboratory address', ar: 'عنوان المختبر', fr: 'Adresse du laboratoire');

  static String deliveryAddressPrefix(AppLanguage language) =>
      _pick(language, en: 'Delivery address', ar: 'عنوان التوصيل', fr: 'Adresse de livraison');

  static String acceptRequest(AppLanguage language) => _pick(
    language,
    en: 'Accept request',
    ar: 'قبول الطلب',
    fr: 'Accepter la demande',
  );

  static String viewDetails(AppLanguage language) =>
      _pick(language, en: 'View details', ar: 'عرض التفاصيل', fr: 'Voir les détails');

  static String rejectRequest(AppLanguage language) => _pick(
    language,
    en: 'Reject request',
    ar: 'رفض الطلب',
    fr: 'Refuser la demande',
  );

  static String copyNumber(AppLanguage language) =>
      _pick(language, en: 'Copy number', ar: 'نسخ الرقم', fr: 'Copier le numéro');

  static String noAvailableRequests(AppLanguage language) => _pick(
    language,
    en: 'No available requests',
    ar: 'لا توجد طلبات متاحة',
    fr: 'Aucune demande disponible',
  );

  static String noAcceptedDeliveries(AppLanguage language) => _pick(
    language,
    en: 'No accepted deliveries',
    ar: 'لا توجد توصيلات مقبولة',
    fr: 'Aucune livraison acceptée',
  );

  static String newRequestsAppearHere(AppLanguage language) => _pick(
    language,
    en: 'New requests will appear here.',
    ar: 'ستظهر الطلبات الجديدة هنا.',
    fr: 'Les nouvelles demandes apparaîtront ici.',
  );

  static String acceptedOrdersAppearHere(AppLanguage language) => _pick(
    language,
    en: 'Accepted orders will appear here.',
    ar: 'ستظهر الطلبات المقبولة هنا.',
    fr: 'Les commandes acceptées apparaîtront ici.',
  );

  static String orderAcceptedSuccess(AppLanguage language) => _pick(
    language,
    en: 'Order accepted successfully.',
    ar: 'تم قبول الطلب بنجاح.',
    fr: 'Commande acceptée avec succès.',
  );

  static String rejectRequestTitle(AppLanguage language) => _pick(
    language,
    en: 'Reject request',
    ar: 'رفض الطلب',
    fr: 'Refuser la demande',
  );

  static String rejectRequestMessage(AppLanguage language) => _pick(
    language,
    en: 'Do you really want to reject this delivery request?',
    ar: 'هل تريد حقًا رفض طلب التوصيل هذا؟',
    fr: 'Voulez-vous vraiment refuser cette demande de livraison ?',
  );

  static String cancel(AppLanguage language) =>
      _pick(language, en: 'Cancel', ar: 'إلغاء', fr: 'Annuler');

  static String requestRejected(AppLanguage language) => _pick(
    language,
    en: 'The request has been rejected.',
    ar: 'تم رفض الطلب.',
    fr: 'La demande a été refusée.',
  );

  static String copiedNumber(AppLanguage language, String phone) => _pick(
    language,
    en: 'Number copied: $phone',
    ar: 'تم نسخ الرقم: $phone',
    fr: 'Numéro copié: $phone',
  );

  static String home(AppLanguage language) =>
      _pick(language, en: 'Home', ar: 'الرئيسية', fr: 'Accueil');

  static String orders(AppLanguage language) =>
      _pick(language, en: 'My orders', ar: 'طلباتي', fr: 'Mes commandes');

  static String deliveries(AppLanguage language) =>
      _pick(language, en: 'My deliveries', ar: 'توصيلاتي', fr: 'Mes livraisons');

  static String profileNav(AppLanguage language) =>
      _pick(language, en: 'Profile', ar: 'الملف الشخصي', fr: 'Mon profil');

  static String orderDetails(AppLanguage language) => _pick(
    language,
    en: 'Order details',
    ar: 'تفاصيل الطلب',
    fr: 'Détails de la commande',
  );

  static String orderStatus(AppLanguage language) => _pick(
    language,
    en: 'Order status',
    ar: 'حالة الطلب',
    fr: 'Statut de la commande',
  );

  static String patientSection(AppLanguage language) =>
      _pick(language, en: 'Patient', ar: 'المريض', fr: 'Patient');

  static String labNameLabel(AppLanguage language) => _pick(
    language,
    en: 'Laboratory name',
    ar: 'اسم المختبر',
    fr: 'Nom du laboratoire',
  );

  static String additionalNotes(AppLanguage language) => _pick(
    language,
    en: 'Additional notes (optional)',
    ar: 'ملاحظات إضافية (اختياري)',
    fr: 'Notes supplémentaires (optionnel)',
  );

  static String orderAlreadyAccepted(AppLanguage language) => _pick(
    language,
    en: 'Order already accepted',
    ar: 'تم قبول الطلب بالفعل',
    fr: 'Commande déjà acceptée',
  );

  static String activeOrdersSection(AppLanguage language) => _pick(
    language,
    en: 'Active orders',
    ar: 'الطلبات النشطة',
    fr: 'Commandes actives',
  );

  static String requestDelivery(AppLanguage language) => _pick(
    language,
    en: 'Request delivery',
    ar: 'طلب توصيل',
    fr: 'Demander une livraison',
  );

  static String requestDeliveryDescription(AppLanguage language) => _pick(
    language,
    en: 'Request delivery of your results at home',
    ar: 'اطلب توصيل نتائجك إلى المنزل',
    fr: 'Demandez la livraison de résultats à domicile',
  );

  static String seeAll(AppLanguage language) =>
      _pick(language, en: 'See all', ar: 'عرض الكل', fr: 'Voir tout');

  static String pendingStatus(AppLanguage language) =>
      _pick(language, en: 'Pending', ar: 'قيد الانتظار', fr: 'En attente');

  static String inTransitStatus(AppLanguage language) =>
      _pick(language, en: 'On the way', ar: 'في الطريق', fr: 'En route');

  static String experimentalRegistration(AppLanguage language) => _pick(
    language,
    en: 'Experimental registration',
    ar: 'تسجيل تجريبي',
    fr: 'Inscription expérimentale',
  );

  static String experimentalAccessTitle(AppLanguage language) => _pick(
    language,
    en: 'Experimental access',
    ar: 'وصول تجريبي',
    fr: 'Accès expérimental',
  );

  static String experimentalAccessDescription(AppLanguage language) => _pick(
    language,
    en: 'Use these shortcuts to preview the remaining screens while the full registration flow is still in progress.',
    ar: 'استخدم هذه الاختصارات لمعاينة الشاشات المتبقية بينما لا يزال مسار التسجيل الكامل قيد التطوير.',
    fr: 'Utilisez ces raccourcis pour prévisualiser les écrans restants pendant que le parcours d’inscription complet est encore en cours de développement.',
  );

  static String openDashboard(AppLanguage language) => _pick(
    language,
    en: 'Open dashboard',
    ar: 'افتح لوحة التحكم',
    fr: 'Ouvrir le tableau de bord',
  );

  static String openOrders(AppLanguage language) => _pick(
    language,
    en: 'Open orders',
    ar: 'افتح الطلبات',
    fr: 'Ouvrir les commandes',
  );

  static String openCreateRequest(AppLanguage language) => _pick(
    language,
    en: 'Open request creation',
    ar: 'افتح إنشاء الطلب',
    fr: 'Ouvrir la création de demande',
  );

  static String openSettings(AppLanguage language) => _pick(
    language,
    en: 'Open settings',
    ar: 'افتح الإعدادات',
    fr: 'Ouvrir les paramètres',
  );

  static String openOrderDetails(AppLanguage language) => _pick(
    language,
    en: 'Open order details',
    ar: 'افتح تفاصيل الطلب',
    fr: 'Ouvrir les détails de la commande',
  );
}