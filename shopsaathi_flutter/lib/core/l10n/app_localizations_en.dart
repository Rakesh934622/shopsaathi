// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'ShopSaathi';

  @override
  String get tagline => 'Talk, snap, tap. Your shop runs itself.';

  @override
  String get navHome => 'Home';

  @override
  String get navChat => 'Chat';

  @override
  String get navKhata => 'Khata';

  @override
  String get navStock => 'Stock';

  @override
  String get navSettings => 'Settings';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get loadStarterPack => 'Load Starter Kirana Pack (25 items)';

  @override
  String get starterPackLoaded => 'Starter Kirana Pack loaded!';

  @override
  String get todaysSales => 'Today\'s Sales';

  @override
  String get estimatedProfit => 'Estimated Profit';

  @override
  String get promisedTomorrow => 'Promised Today / Tomorrow';

  @override
  String get lowStockAlerts => 'Low-Stock Alerts';

  @override
  String get draftRestockMessage => 'Draft restock message';

  @override
  String get totalOutstandingKhata => 'Total Outstanding Khata';

  @override
  String get tapToSpeak => 'Tap Mic to speak sale';

  @override
  String get listening => 'Listening... tap to stop';

  @override
  String get typeSaleHint => 'Or type sale (e.g. ₹30 sugar, 450g toor dal)';

  @override
  String get chipSale => 'Sale';

  @override
  String get chipSupplierBill => 'Supplier Bill';

  @override
  String get confirmSale => 'Confirm Sale';

  @override
  String get edit => 'Edit';

  @override
  String get undo => 'UNDO';

  @override
  String get saleRecorded => 'Sale recorded';

  @override
  String get saleUndone => 'Sale reversed & stock restored';

  @override
  String get addCredit => '+ Add Credit';

  @override
  String get recordPayment => '− Record Payment';

  @override
  String get remind => 'Remind';

  @override
  String get approve => 'Approve & Send';

  @override
  String get discard => 'Discard';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get syncingStatus => 'Syncing';

  @override
  String get syncedStatus => 'Synced';

  @override
  String pendingItems(int count) {
    return '$count pending';
  }

  @override
  String get updatePrice => 'Update Price';

  @override
  String get sellingPricePerUnit => 'Selling Price (₹)';

  @override
  String get costPricePerUnit => 'Cost Price (₹)';

  @override
  String get save => 'Save';

  @override
  String get confirmStockIn => 'Confirm Stock-In';

  @override
  String get autoConfirmHighConfidence =>
      'Auto-confirm high-confidence voice sales';

  @override
  String get simulateOffline => 'Offline Mode (Demo Toggle)';
}
