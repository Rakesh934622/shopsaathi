// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'शॉपसाथी';

  @override
  String get tagline => 'बोलें, फोटो लें, टैप करें।';

  @override
  String get navHome => 'होम';

  @override
  String get navChat => 'चैट';

  @override
  String get navKhata => 'खाता';

  @override
  String get navStock => 'स्टॉक';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get chooseLanguage => 'अपनी भाषा चुनें';

  @override
  String get loadStarterPack => 'स्टार्टर किराना पैक लोड करें (25 आइटम)';

  @override
  String get starterPackLoaded => 'स्टार्टर किराना पैक लोड हो गया!';

  @override
  String get todaysSales => 'आज की बिक्री';

  @override
  String get estimatedProfit => 'अनुमानित लाभ';

  @override
  String get promisedTomorrow => 'कल देने का वादा';

  @override
  String get lowStockAlerts => 'कम स्टॉक अलर्ट';

  @override
  String get draftRestockMessage => 'रीस्टॉक मैसेज ड्राफ्ट करें';

  @override
  String get totalOutstandingKhata => 'कुल बकाया खाता';

  @override
  String get tapToSpeak => 'बिक्री बोलने के लिए माइक दबाएं';

  @override
  String get listening => 'सुन रहा हूँ... रोकने के लिए दबाएं';

  @override
  String get typeSaleHint => 'या टाइप करें (जैसे: ₹30 चीनी, 450g तूर दाल)';

  @override
  String get chipSale => 'बिक्री';

  @override
  String get chipSupplierBill => 'सप्लायर बिल';

  @override
  String get confirmSale => 'पक्का करें';

  @override
  String get edit => 'बदलें';

  @override
  String get undo => 'वापस लें';

  @override
  String get saleRecorded => 'बिक्री दर्ज हुई';

  @override
  String get saleUndone => 'बिक्री रद्द हुई और स्टॉक वापस आया';

  @override
  String get addCredit => '+ उधार जोड़ें';

  @override
  String get recordPayment => '− भुगतान दर्ज करें';

  @override
  String get remind => 'याद दिलाएं';

  @override
  String get approve => 'मंज़ूर कर भेजें';

  @override
  String get discard => 'रद्द करें';

  @override
  String get offlineStatus => 'ऑफ़लाइन';

  @override
  String get syncingStatus => 'सिंक हो रहा है';

  @override
  String get syncedStatus => 'सिंक हो गया';

  @override
  String pendingItems(int count) {
    return '$count बाकी';
  }

  @override
  String get updatePrice => 'भाव बदलें';

  @override
  String get sellingPricePerUnit => 'बिक्री भाव (₹)';

  @override
  String get costPricePerUnit => 'खरीद भाव (₹)';

  @override
  String get save => 'सेव करें';

  @override
  String get confirmStockIn => 'स्टॉक-इन पक्का करें';

  @override
  String get autoConfirmHighConfidence =>
      'उच्च विश्वास वाली वॉइस बिक्री अपने-आप पक्की करें';

  @override
  String get simulateOffline => 'ऑफ़लाइन मोड (डेमो)';
}
