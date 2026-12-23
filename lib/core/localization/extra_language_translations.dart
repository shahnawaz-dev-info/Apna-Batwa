import 'app_language.dart';

class ExtraLanguageTranslations {
  static String? lookup(String key, AppLanguage lang) {
    final map = _map[key];
    if (map == null) return null;
    return map[lang];
  }

  static const Map<String, Map<AppLanguage, String>> _map = {
    'app_name': {
      AppLanguage.urdu: 'اپنا بٹوا',
      AppLanguage.arabic: 'Apna Batwa',
      AppLanguage.punjabi: 'اپنا بٹوا',
    },
    'app_tagline': {
      AppLanguage.urdu: 'ذاتی مالیات، بجٹ اور کھاتہ ایپ',
      AppLanguage.arabic: 'تطبيق شخصي للمالية والميزانية والدفتر',
      AppLanguage.punjabi: 'پیسے، بجٹ تے کھاتہ مینجمنٹ ایپ',
    },
    'app_powered_by': {
      AppLanguage.urdu: 'اپنا بٹوا · 100% آف لائن سمارٹ والٹ',
      AppLanguage.arabic: 'Apna Batwa · يعمل بالكامل دون إنترنت',
      AppLanguage.punjabi: 'اپنا بٹوا · پورا آف لائن محفوظ نظام',
    },
    'common_cancel': {
      AppLanguage.urdu: 'منسوخ کریں',
      AppLanguage.arabic: 'إلغاء',
      AppLanguage.punjabi: 'رد کرو',
    },
    'common_delete': {
      AppLanguage.urdu: 'حذف کریں',
      AppLanguage.arabic: 'حذف',
      AppLanguage.punjabi: 'مٹا دیو',
    },
    'common_save': {
      AppLanguage.urdu: 'محفوظ کریں',
      AppLanguage.arabic: 'حفظ',
      AppLanguage.punjabi: 'محفوظ کرو',
    },
    'common_update': {
      AppLanguage.urdu: 'اپ ڈیٹ کریں',
      AppLanguage.arabic: 'تحديث',
      AppLanguage.punjabi: 'تبدیل کرو',
    },
    'common_ok': {
      AppLanguage.urdu: 'ٹھیک ہے',
      AppLanguage.arabic: 'حسناً',
      AppLanguage.punjabi: 'چنگا',
    },
    'common_show_all': {
      AppLanguage.urdu: 'سب دیکھیں',
      AppLanguage.arabic: 'عرض الكل',
      AppLanguage.punjabi: 'سارا ویکھو',
    },
    'tab_home': {
      AppLanguage.urdu: 'ہوم',
      AppLanguage.arabic: 'الرئيسية',
      AppLanguage.punjabi: 'گھر',
    },
    'tab_transactions': {
      AppLanguage.urdu: 'لین دین',
      AppLanguage.arabic: 'المعاملات',
      AppLanguage.punjabi: 'حساب کتاب',
    },
    'tab_khata': {
      AppLanguage.urdu: 'کھاتہ',
      AppLanguage.arabic: 'الدفتر',
      AppLanguage.punjabi: 'کھاتہ',
    },
    'tab_campus': {
      AppLanguage.urdu: 'کیمپس',
      AppLanguage.arabic: 'الجامعة',
      AppLanguage.punjabi: 'کیمپس',
    },
    'tab_reports': {
      AppLanguage.urdu: 'رپورٹس',
      AppLanguage.arabic: 'التقارير',
      AppLanguage.punjabi: 'رپورٹاں',
    },
    'tab_settings': {
      AppLanguage.urdu: 'سیٹنگز',
      AppLanguage.arabic: 'الإعدادات',
      AppLanguage.punjabi: 'سیٹنگاں',
    },
    'tab_income': {
      AppLanguage.urdu: 'آمدنی',
      AppLanguage.arabic: 'الدخل',
      AppLanguage.punjabi: 'آمدن',
    },
    'tab_expenses': {
      AppLanguage.urdu: 'اخراجات',
      AppLanguage.arabic: 'المصاريف',
      AppLanguage.punjabi: 'خرچہ',
    },
    'greeting_morning': {
      AppLanguage.urdu: 'صبح بخیر',
      AppLanguage.arabic: 'صباح الخير',
      AppLanguage.punjabi: 'صبح بخیر',
    },
    'greeting_afternoon': {
      AppLanguage.urdu: 'دوپہر بخیر',
      AppLanguage.arabic: 'مساء الخير',
      AppLanguage.punjabi: 'دوپہر بخیر',
    },
    'greeting_evening': {
      AppLanguage.urdu: 'شام بخیر',
      AppLanguage.arabic: 'مساء النور',
      AppLanguage.punjabi: 'شام بخیر',
    },
    'greeting_night': {
      AppLanguage.urdu: 'شب بخیر',
      AppLanguage.arabic: 'تصبح على خير',
      AppLanguage.punjabi: 'رات بخیر',
    },
    'dashboard_total_balance': {
      AppLanguage.urdu: 'کل دستیاب بیلنس',
      AppLanguage.arabic: 'الرصيد الإجمالي',
      AppLanguage.punjabi: 'کل بقایا پیسے',
    },
    'dashboard_money_in': {
      AppLanguage.urdu: 'رقم آئی',
      AppLanguage.arabic: 'دخل مالي',
      AppLanguage.punjabi: 'پیسے آئے',
    },
    'dashboard_expense': {
      AppLanguage.urdu: 'خرچہ',
      AppLanguage.arabic: 'مصروف',
      AppLanguage.punjabi: 'خرچہ',
    },
    'dashboard_total_expenses': {
      AppLanguage.urdu: 'کل اخراجات',
      AppLanguage.arabic: 'إجمالي المصاريف',
      AppLanguage.punjabi: 'کل خرچے',
    },
    'dashboard_you_owe': {
      AppLanguage.urdu: 'آپ نے دینے ہیں',
      AppLanguage.arabic: 'عليك للآخرين',
      AppLanguage.punjabi: 'تساں دینے نیں',
    },
    'dashboard_others_owe_you': {
      AppLanguage.urdu: 'لوگوں سے لینے ہیں',
      AppLanguage.arabic: 'لك عند الآخرين',
      AppLanguage.punjabi: 'لوکاں توں لینے نیں',
    },
    'dashboard_active_savings': {
      AppLanguage.urdu: 'مجموعی بچت',
      AppLanguage.arabic: 'إجمالي المدخرات',
      AppLanguage.punjabi: 'کل بچت',
    },
    'dashboard_recent_transactions': {
      AppLanguage.urdu: 'حالیہ لین دین',
      AppLanguage.arabic: 'أحدث المعاملات',
      AppLanguage.punjabi: 'تازہ حساب کتاب',
    },
    'dashboard_no_transactions': {
      AppLanguage.urdu: 'ابھی کوئی اندراج نہیں',
      AppLanguage.arabic: 'لا توجد معاملات بعد',
      AppLanguage.punjabi: 'اجے کوئی اندراج نہیں',
    },
    'dashboard_no_transactions_sub': {
      AppLanguage.urdu: 'آمدنی یا خرچہ شامل کرنے کے لیے اوپر بٹن دبائیں۔',
      AppLanguage.arabic: 'اضغط بالأعلى لإضافة أول دخل أو مصروف.',
      AppLanguage.punjabi: 'آمدن یا خرچہ لکھن لئی اتے بٹن دباؤ۔',
    },
    'dashboard_top_budget': {
      AppLanguage.urdu: 'ماہانہ بجٹ',
      AppLanguage.arabic: 'الميزانية الشهرية',
      AppLanguage.punjabi: 'ماہانہ بجٹ',
    },
    'dashboard_budget_used': {
      AppLanguage.urdu: 'استعمال شدہ بجٹ',
      AppLanguage.arabic: 'المستخدم من الميزانية',
      AppLanguage.punjabi: 'ورتیا ہویا بجٹ',
    },
    'dashboard_tip_title': {
      AppLanguage.urdu: 'آج کا مالی مشورہ',
      AppLanguage.arabic: 'نصيحة اليوم المالية',
      AppLanguage.punjabi: 'اج دا سوہنا مشورہ',
    },
    'dashboard_trend_higher': {
      AppLanguage.urdu: 'پچھلے ماہ سے زیادہ',
      AppLanguage.arabic: 'أعلى من الشهر الماضي',
      AppLanguage.punjabi: 'پچھلے مہینے نالوں ودھ',
    },
    'dashboard_trend_lower': {
      AppLanguage.urdu: 'پچھلے ماہ سے کم',
      AppLanguage.arabic: 'أقل من الشهر الماضي',
      AppLanguage.punjabi: 'پچھلے مہینے نالوں گھٹ',
    },
    'dashboard_exit_title': {
      AppLanguage.urdu: 'ایپ بند کریں؟',
      AppLanguage.arabic: 'إغلاق التطبيق؟',
      AppLanguage.punjabi: 'ایپ بند کرنی اے؟',
    },
    'dashboard_exit_message': {
      AppLanguage.urdu: 'کیا آپ اپنا بٹوا سے باہر جانا چاہتے ہیں؟',
      AppLanguage.arabic: 'هل تريد الخروج من Apna Batwa؟',
      AppLanguage.punjabi: 'کی تسی اپنا بٹوا بند کرنا چاہندے او؟',
    },
    'dashboard_exit_button': {
      AppLanguage.urdu: 'بند کریں',
      AppLanguage.arabic: 'خروج',
      AppLanguage.punjabi: 'بند کرو',
    },
    'card_quick_label': {
      AppLanguage.urdu: 'کارڈ',
      AppLanguage.arabic: 'البطاقة',
      AppLanguage.punjabi: 'کارڈ',
    },
    'card_screen_title': {
      AppLanguage.urdu: 'میرا ورچوئل کارڈ',
      AppLanguage.arabic: 'بطاقتي الافتراضية',
      AppLanguage.punjabi: 'میرا ورچوئل کارڈ',
    },
    'card_settings_sub': {
      AppLanguage.urdu: 'کارڈ، بینک تھیمز اور ہنگامی آئی ڈی',
      AppLanguage.arabic: 'البطاقة، الثيمات وبيانات الطوارئ',
      AppLanguage.punjabi: 'کارڈ، بینک تھیم تے ایمرجنسی کارڈ',
    },
    'card_controls_group': {
      AppLanguage.urdu: 'کارڈ کنٹرولز',
      AppLanguage.arabic: 'إعدادات البطاقة',
      AppLanguage.punjabi: 'کارڈ دی سیٹنگ',
    },
    'card_edit_holder': {
      AppLanguage.urdu: 'کارڈ ہولڈر کا نام',
      AppLanguage.arabic: 'اسم حامل البطاقة',
      AppLanguage.punjabi: 'کارڈ والے دا ناں',
    },
    'transactions_title': {
      AppLanguage.urdu: 'لین دین کی تفصیل',
      AppLanguage.arabic: 'سجل المعاملات',
      AppLanguage.punjabi: 'لین دین دی تفصیل',
    },
    'transactions_tab_all': {
      AppLanguage.urdu: 'سب',
      AppLanguage.arabic: 'الكل',
      AppLanguage.punjabi: 'سارے',
    },
    'transactions_tab_income': {
      AppLanguage.urdu: 'آمدنی',
      AppLanguage.arabic: 'الدخل',
      AppLanguage.punjabi: 'آمدن',
    },
    'transactions_tab_expenses': {
      AppLanguage.urdu: 'اخراجات',
      AppLanguage.arabic: 'المصاريف',
      AppLanguage.punjabi: 'خرچے',
    },
    'transactions_search_hint': {
      AppLanguage.urdu: 'نام یا نوٹ تلاش کریں...',
      AppLanguage.arabic: 'ابحث في المعاملات...',
      AppLanguage.punjabi: 'لبھو...',
    },
    'khata_title': {
      AppLanguage.urdu: 'کھاتہ اور ادھار',
      AppLanguage.arabic: 'الدفتر والديون',
      AppLanguage.punjabi: 'ادھار کھاتہ',
    },
    'khata_tab_borrowed': {
      AppLanguage.urdu: 'میں نے ادھار لیا',
      AppLanguage.arabic: 'استلفت',
      AppLanguage.punjabi: 'میں قرض لیا',
    },
    'khata_tab_lent': {
      AppLanguage.urdu: 'میں نے ادھار دیا',
      AppLanguage.arabic: 'أقرضت',
      AppLanguage.punjabi: 'میں قرض دتا',
    },
    'khata_btn_borrowed': {
      AppLanguage.urdu: 'ادھار لیا',
      AppLanguage.arabic: 'استلاف',
      AppLanguage.punjabi: 'قرض لیا',
    },
    'khata_btn_lent': {
      AppLanguage.urdu: 'ادھار دیا',
      AppLanguage.arabic: 'إقراض',
      AppLanguage.punjabi: 'قرض دتا',
    },
    'khata_manage_people': {
      AppLanguage.urdu: 'افراد منیج کریں',
      AppLanguage.arabic: 'إدارة الأشخاص',
      AppLanguage.punjabi: 'بندے سنبھالو',
    },
    'reports_title': {
      AppLanguage.urdu: 'رپورٹس اور تجزیہ',
      AppLanguage.arabic: 'التقارير والتحليلات',
      AppLanguage.punjabi: 'رپورٹاں تے حساب',
    },
    'settings_title': {
      AppLanguage.urdu: 'سیٹنگز',
      AppLanguage.arabic: 'الإعدادات',
      AppLanguage.punjabi: 'سیٹنگاں',
    },
    'settings_search_hint': {
      AppLanguage.urdu: 'سیٹنگز، بجٹ، تھیم تلاش کریں...',
      AppLanguage.arabic: 'ابحث في الإعدادات...',
      AppLanguage.punjabi: 'سیٹنگاں وچ لبھو...',
    },
    'settings_no_results': {
      AppLanguage.urdu: 'کوئی نتیجہ نہیں ملا',
      AppLanguage.arabic: 'لا توجد نتائج',
      AppLanguage.punjabi: 'کجھ نہیں لبھیا',
    },
    'settings_profile_title': {
      AppLanguage.urdu: 'پروفائل اور والٹ',
      AppLanguage.arabic: 'الملف الشخصي والمحفظة',
      AppLanguage.punjabi: 'پروفائل تے بٹوا',
    },
    'settings_profile_sub': {
      AppLanguage.urdu: 'نام، پرائیویسی اور کرنسی دیکھیں',
      AppLanguage.arabic: 'الاسم والخصوصية والعملة',
      AppLanguage.punjabi: 'ناں، رازداری تے کرنسی ویکھو',
    },
    'settings_dashboard_title': {
      AppLanguage.urdu: 'ڈیش بورڈ اور ماڈیولز',
      AppLanguage.arabic: 'لوحة التحكم والوحدات',
      AppLanguage.punjabi: 'ڈیش بورڈ تے ماڈیولز',
    },
    'settings_dashboard_sub': {
      AppLanguage.urdu: 'ڈیش بورڈ کے ماڈیولز اور حساب آن/آف کریں',
      AppLanguage.arabic: 'تفعيل وإيقاف وحدات الحسابات والميزانية',
      AppLanguage.punjabi: 'ڈیش بورڈ دے ماڈیولز تے حساب چالو یا بند کرو',
    },
    'settings_appearance_title': {
      AppLanguage.urdu: 'تھیم اور بینک کارڈز',
      AppLanguage.arabic: 'المظهر والسمات',
      AppLanguage.punjabi: 'تھیم تے بینک ڈیزائن',
    },
    'settings_language_title': {
      AppLanguage.urdu: 'زبان اور علاقہ',
      AppLanguage.arabic: 'اللغة والمنطقة',
      AppLanguage.punjabi: 'زبان تے علاقہ',
    },
    'settings_app_group': {
      AppLanguage.urdu: 'ایپ کی سیٹنگز',
      AppLanguage.arabic: 'إعدادات التطبيق',
      AppLanguage.punjabi: 'ایپ دیاں سیٹنگاں',
    },
    'settings_data_info_group': {
      AppLanguage.urdu: 'ڈیٹا اور معلومات',
      AppLanguage.arabic: 'البيانات والمعلومات',
      AppLanguage.punjabi: 'ڈیٹا تے جانکاری',
    },
    'settings_data_title': {
      AppLanguage.urdu: 'ڈیٹا، بیک اپ اور ایکسپورٹ',
      AppLanguage.arabic: 'البيانات والنسخ الاحتياطي',
      AppLanguage.punjabi: 'ڈیٹا، بیک اپ تے PDF',
    },
    'settings_about_title': {
      AppLanguage.urdu: 'ایپ کے بارے میں اور مدد',
      AppLanguage.arabic: 'حول التطبيق والدعم',
      AppLanguage.punjabi: 'ایپ بارے تے مدد',
    },
    'settings_bank_themes_title': {
      AppLanguage.urdu: 'بینک کارڈ تھیمز',
      AppLanguage.arabic: 'ثيمات البطاقة البنكية',
      AppLanguage.punjabi: 'بینک کارڈ تھیم',
    },
    'settings_hide_balances': {
      AppLanguage.urdu: 'بیلنس چھپائیں',
      AppLanguage.arabic: 'إخفاء الأرصدة',
      AppLanguage.punjabi: 'بیلنس لکاؤ',
    },
    'settings_hide_balances_sub': {
      AppLanguage.urdu: 'پرائیویسی کے لیے رقم کو خفیہ رکھیں',
      AppLanguage.arabic: 'إخفاء المبالغ للخصوصية',
      AppLanguage.punjabi: 'پرائیویسی لئی رقم نوں لکا کے رکھو',
    },
    'more_section_financial_tools': {
      AppLanguage.urdu: 'مالی ٹولز',
      AppLanguage.arabic: 'الأدوات المالية',
      AppLanguage.punjabi: 'پیسے دے ٹول',
    },
    'more_budget_title': {
      AppLanguage.urdu: 'ماہانہ بجٹ',
      AppLanguage.arabic: 'إدارة الميزانية',
      AppLanguage.punjabi: 'ماہانہ بجٹ',
    },
    'more_savings_title': {
      AppLanguage.urdu: 'بچت کے اہداف',
      AppLanguage.arabic: 'أهداف التوفير',
      AppLanguage.punjabi: 'بچت دے ٹارگٹ',
    },
    'more_recurring_title': {
      AppLanguage.urdu: 'خودکار بلز اور فیس',
      AppLanguage.arabic: 'المعاملات المتكررة',
      AppLanguage.punjabi: 'آپے چلن والے بل',
    },
    'more_wishlist_title': {
      AppLanguage.urdu: 'خواہشات اور راشن لسٹ',
      AppLanguage.arabic: 'قائمة الأمنيات والمشتريات',
      AppLanguage.punjabi: 'راشن تے شاپنگ لسٹ',
    },
    'more_app_language': {
      AppLanguage.urdu: 'ایپ کی زبان منتخب کریں',
      AppLanguage.arabic: 'اختر لغة التطبيق',
      AppLanguage.punjabi: 'ایپ دی زبان چنو',
    },
    'more_lang_english': {
      AppLanguage.urdu: 'انگریزی (English)',
      AppLanguage.arabic: 'الإنجليزية (English)',
      AppLanguage.punjabi: 'انگریزی (English)',
    },
    'more_lang_urdu': {
      AppLanguage.urdu: 'اردو (نستعلیق)',
      AppLanguage.arabic: 'الأردية (Urdu)',
      AppLanguage.punjabi: 'اردو (نستعلیق)',
    },
    'more_lang_roman_urdu': {
      AppLanguage.urdu: 'رومن اردو (Roman Urdu)',
      AppLanguage.arabic: 'أردو لاتيني (Roman Urdu)',
      AppLanguage.punjabi: 'رومن اردو (Roman Urdu)',
    },
    'more_lang_arabic': {
      AppLanguage.urdu: 'عربی (العربية)',
      AppLanguage.arabic: 'العربية',
      AppLanguage.punjabi: 'عربی (العربية)',
    },
    'more_lang_punjabi': {
      AppLanguage.urdu: 'پنجابی (شاہ مکھی)',
      AppLanguage.arabic: 'البنجابية (پنجابی)',
      AppLanguage.punjabi: 'پنجابی (شاہ مکھی)',
    },
    'more_notifications_title': {
      AppLanguage.urdu: 'اطلاعات اور الرٹس',
      AppLanguage.arabic: 'الإشعارات والتنبيهات',
      AppLanguage.punjabi: 'نوٹیفکیشن تے الرٹ',
    },
    'more_security_title': {
      AppLanguage.urdu: 'سیکیورٹی اور پن لاک',
      AppLanguage.arabic: 'الأمان والقفل',
      AppLanguage.punjabi: 'سیکیورٹی تے پِن لاک',
    },
    'more_backup_title': {
      AppLanguage.urdu: 'بیک اپ اور ری اسٹور',
      AppLanguage.arabic: 'النسخ الاحتياطي والاستعادة',
      AppLanguage.punjabi: 'بیک اپ تے بحالی',
    },
    'more_about_title': {
      AppLanguage.urdu: 'اپنا بٹوا کے بارے میں',
      AppLanguage.arabic: 'حول Apna Batwa',
      AppLanguage.punjabi: 'اپنا بٹوا بارے',
    },
    'more_theme_dark': {
      AppLanguage.urdu: 'ڈارک موڈ',
      AppLanguage.arabic: 'الوضع الداكن',
      AppLanguage.punjabi: 'کالا موڈ',
    },
    'more_theme_light': {
      AppLanguage.urdu: 'لائٹ موڈ',
      AppLanguage.arabic: 'الوضع الفاتح',
      AppLanguage.punjabi: 'چٹا موڈ',
    },
    'more_theme_system': {
      AppLanguage.urdu: 'سسٹم ڈیفالٹ',
      AppLanguage.arabic: 'تلقائي حسب النظام',
      AppLanguage.punjabi: 'فون دی سیٹنگ مطابق',
    },
    'whats_new_title': {
      AppLanguage.urdu: 'نئے فیچرز ورژن',
      AppLanguage.arabic: 'الجديد في الإصدار',
      AppLanguage.punjabi: 'نویاں تبدیلیاں ورژن',
    },
    'whats_new_subtitle': {
      AppLanguage.urdu: 'اپنا بٹوا کی تازہ ترین اپ ڈیٹس اور سہولیات۔',
      AppLanguage.arabic: 'أحدث التحسينات والميزات في Apna Batwa.',
      AppLanguage.punjabi: 'اپنا بٹوا دیاں تازہ سہولتاں تے فیچر۔',
    },
    'whats_new_got_it': {
      AppLanguage.urdu: 'سمجھ گیا! شروع کریں',
      AppLanguage.arabic: 'فهمت! لنبدأ',
      AppLanguage.punjabi: 'سمجھ آ گئی! چلو',
    },
    'fitness_hub_title': {
      AppLanguage.urdu: 'فٹنس، جم اور رننگ ٹریکر',
      AppLanguage.arabic: 'اللياقة، الجيم وتتبع الجري',
      AppLanguage.punjabi: 'جم تے دوڑ (کلومیٹر سفر)',
    },
    'fitness_running_tab': {
      AppLanguage.urdu: 'رننگ اور کلومیٹر سفر',
      AppLanguage.arabic: 'الجري والمسافة (كم)',
      AppLanguage.punjabi: 'دوڑ تے کلومیٹر سفر',
    },
    'fitness_gym_tab': {
      AppLanguage.urdu: 'جم اور ورزش',
      AppLanguage.arabic: 'تمارين الجيم',
      AppLanguage.punjabi: 'جم تے کثرت',
    },
    'fitness_total_distance': {
      AppLanguage.urdu: 'کل طے شدہ سفر (کلومیٹر)',
      AppLanguage.arabic: 'إجمالي المسافة المقطوعة',
      AppLanguage.punjabi: 'کل طے کیتا سفر (کلومیٹر)',
    },
    'cat_food': {
      AppLanguage.urdu: 'کھانا اور چائے',
      AppLanguage.arabic: 'طعام ومشروبات',
      AppLanguage.punjabi: 'روٹی تے چاہ',
    },
    'cat_transport': {
      AppLanguage.urdu: 'سفر اور کرایہ',
      AppLanguage.arabic: 'مواصلات',
      AppLanguage.punjabi: 'سفر تے کرایہ',
    },
    'cat_education': {
      AppLanguage.urdu: 'تعلیم اور کتابیں',
      AppLanguage.arabic: 'التعليم والكتب',
      AppLanguage.punjabi: 'پڑھائی تے کتاباں',
    },
    'cat_snacks': {
      AppLanguage.urdu: 'ناشتہ اور اسنیکس',
      AppLanguage.arabic: 'وجبات خفيفة',
      AppLanguage.punjabi: 'نکی بھکھ',
    },
    'cat_health': {
      AppLanguage.urdu: 'صحت اور علاج',
      AppLanguage.arabic: 'الصحة والعلاج',
      AppLanguage.punjabi: 'صحت تے علاج',
    },
    'cat_shopping': {
      AppLanguage.urdu: 'خریداری',
      AppLanguage.arabic: 'تسوق',
      AppLanguage.punjabi: 'شاپنگ',
    },
    'cat_other': {
      AppLanguage.urdu: 'دیگر',
      AppLanguage.arabic: 'أخرى',
      AppLanguage.punjabi: 'ہور',
    },
    'cat_home': {
      AppLanguage.urdu: 'گھر سے رقم',
      AppLanguage.arabic: 'مصروف الأهل',
      AppLanguage.punjabi: 'گھروں پیسے',
    },
    'cat_pocket_money': {
      AppLanguage.urdu: 'جیب خرچ',
      AppLanguage.arabic: 'مصروف شخصي',
      AppLanguage.punjabi: 'جیب خرچ',
    },
    'cat_salary': {
      AppLanguage.urdu: 'تنخواہ / ٹیوشن',
      AppLanguage.arabic: 'راتب / تدريس',
      AppLanguage.punjabi: 'تنخواہ / ٹیوشن',
    },
    'cat_freelancing': {
      AppLanguage.urdu: 'فری لانسنگ',
      AppLanguage.arabic: 'العمل الحر',
      AppLanguage.punjabi: 'فری لانسنگ',
    },
    'cat_scholarship': {
      AppLanguage.urdu: 'اسکالرشپ',
      AppLanguage.arabic: 'منحة دراسية',
      AppLanguage.punjabi: 'وظیفہ',
    },
    'pay_cash': {
      AppLanguage.urdu: 'نقد (کیش)',
      AppLanguage.arabic: 'نقداً',
      AppLanguage.punjabi: 'نقد کیش',
    },
    'pay_easypaisa': {
      AppLanguage.urdu: 'ایزی پیسہ',
      AppLanguage.arabic: 'إيزي بيسا',
      AppLanguage.punjabi: 'ایزی پیسہ',
    },
    'pay_jazzcash': {
      AppLanguage.urdu: 'جاز کیش',
      AppLanguage.arabic: 'جاز كاش',
      AppLanguage.punjabi: 'جاز کیش',
    },
    'pay_bank_transfer': {
      AppLanguage.urdu: 'بینک ٹرانسفر',
      AppLanguage.arabic: 'تحويل بنكي',
      AppLanguage.punjabi: 'بینک ٹرانسفر',
    },
    'pay_card': {
      AppLanguage.urdu: 'کارڈ',
      AppLanguage.arabic: 'بطاقة',
      AppLanguage.punjabi: 'کارڈ',
    },
  };
}
