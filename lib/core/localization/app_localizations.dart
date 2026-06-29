import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  static const List<Locale> supportedLocales = [
    Locale('en', ''),
    Locale('ar', ''),
  ];

  static bool isRTL(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar';
  }

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'Coptic Orthodox Digital Companion',
      'see_of_st_mark': 'See of Saint Mark',
      'home': 'Home',
      'bible': 'Holy Bible',
      'agpeya': 'Agpeya Hours',
      'liturgy': 'Liturgies',
      'hymns': 'Hymns Library',
      'advisor': 'AI Advisor',
      'settings': 'Settings',
      'disclaimer': 'AI advice does not replace your Father of Confession.',
      'daily_verse': 'Daily Spiritual Anchor',
      'commemorations': 'Today\'s Synaxarium Commemorations',
      'parish_finder': 'Parish Locator',
      'find_nearest_parish': 'Find Nearest Parish',
      'nearest_parish_sub': 'Locate holy liturgies, vespers, and father confessionals near you instantly.',
      'succession_st_mark': 'Succession of Saint Mark',
      'clear_chat': 'Clear Dialogue',
      'ask_assistant': 'Ask about Creed, Liturgy, Agpeya canonical rituals...',
      'display_arabic': 'Display Arabic Translation',
      'display_arabic_sub': 'Show parallel Arabic text in Liturgies & Hymns',
      'system_arabic': 'System Arabic UI Language',
      'system_arabic_sub': 'Toggle entire application layout to Arabic (العربية)',
      'reading_font_size': 'Reading Font Size',
      'offline_sync': 'Offline Cache Sync',
      'offline_sync_sub': 'Save read chapters, hymnal tracks, and prayers on device',
      'clear_cache': 'Clear Saved Scripture Caches',
      'freed_storage': 'Freed storage: 4.2 MB',
      'history_popes': 'History of the Popes',
      'church_traditions': 'Church Traditions',
      'coptic_creed': 'Coptic Creed',
      'prime_hour': 'First Hour (Prime)',
      'terce_hour': 'Third Hour (Terce)',
      'sext_hour': 'Sixth Hour (Sext)',
    },
    'ar': {
      'app_title': 'الرفيق الرقمي للكنيسة القبطية الأرثوذكسية',
      'see_of_st_mark': 'كرسي القديس مرقس الرسول',
      'home': 'الرئيسية',
      'bible': 'الكتاب المقدس',
      'agpeya': 'السبع صلوات (الأجبية)',
      'liturgy': 'القداسات الإلهية',
      'hymns': 'مكتبة الألحان',
      'advisor': 'المساعد الروحي',
      'settings': 'الإعدادات',
      'disclaimer': 'الاستشارات الروحية الذكية لا بديل لها عن إرشاد أب اعترافك.',
      'daily_verse': 'الآية اليومية الهادية',
      'commemorations': 'السنكسار - تذكارات اليوم السعيد',
      'parish_finder': 'محدد الكنائس',
      'find_nearest_parish': 'ابحث عن أقرب كنيسة',
      'nearest_parish_sub': 'حدد مواقع القداسات والعشيات واعترافات الآباء الأجلاء بالقرب منك فورًا.',
      'succession_st_mark': 'سلسلة باباوات الكرسي المرقسي',
      'clear_chat': 'مسح المحادثة',
      'ask_assistant': 'اسأل عن قانون الإيمان، الطقوس، الأجبية...',
      'display_arabic': 'عرض الترجمة العربية للألحان',
      'display_arabic_sub': 'عرض النصوص العربية بالتوازي في القداسات ومكتبة الألحان',
      'system_arabic': 'واجهة التطبيق باللغة العربية',
      'system_arabic_sub': 'تبديل واجهة التطبيق بالكامل إلى اللغة العربية',
      'reading_font_size': 'حجم خط القراءة والصلوات',
      'offline_sync': 'مزامنة التخزين المؤقت دون اتصال',
      'offline_sync_sub': 'حفظ الإصحاحات، مسارات الألحان، والصلوات على جهازك',
      'clear_cache': 'تفريغ الذاكرة المؤقتة للأسفار',
      'freed_storage': 'المساحة المحررة: ٤.٢ ميجابايت',
      'history_popes': 'تاريخ باباوات الإسكندرية',
      'church_traditions': 'طقوس وتقاليد الكنيسة العريقة',
      'coptic_creed': 'قانون الإيمان الأرثوذكسي القبطي',
      'prime_hour': 'صلاة باكر (الساعة الأولى)',
      'terce_hour': 'صلاة الساعة الثالثة',
      'sext_hour': 'صلاة الساعة السادسة',
    }
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
