// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appName => 'షాప్‌సాథీ';

  @override
  String get tagline => 'మాట్లాడండి, ఫోటో తీయండి, ట్యాప్ చేయండి.';

  @override
  String get navHome => 'హోమ్';

  @override
  String get navChat => 'చాట్';

  @override
  String get navKhata => 'ఖాతా';

  @override
  String get navStock => 'స్టాక్';

  @override
  String get navSettings => 'సెట్టింగ్స్';

  @override
  String get chooseLanguage => 'మీ భాషను ఎంచుకోండి';

  @override
  String get loadStarterPack =>
      'స్టార్టర్ కిరాణా ప్యాక్ లోడ్ చేయండి (25 వస్తువులు)';

  @override
  String get starterPackLoaded => 'స్టార్టర్ కిరాణా ప్యాక్ లోడ్ అయింది!';

  @override
  String get todaysSales => 'నేటి అమ్మకాలు';

  @override
  String get estimatedProfit => 'అంచనా లాభం';

  @override
  String get promisedTomorrow => 'రేపు ఇస్తామన్న వారు';

  @override
  String get lowStockAlerts => 'తక్కువ స్టాక్ అలర్ట్‌లు';

  @override
  String get draftRestockMessage => 'రీస్టాక్ మెసేజ్ డ్రాఫ్ట్ చేయండి';

  @override
  String get totalOutstandingKhata => 'మొత్తం రావాల్సిన ఖాతా';

  @override
  String get tapToSpeak => 'అమ్మకం చెప్పడానికి మైక్ నొక్కండి';

  @override
  String get listening => 'వింటున్నాను... ఆపడానికి నొక్కండి';

  @override
  String get typeSaleHint =>
      'లేదా టైప్ చేయండి (ఉదా: ₹30 చక్కెర, 450g కందిపప్పు)';

  @override
  String get chipSale => 'అమ్మకం';

  @override
  String get chipSupplierBill => 'సప్లయర్ బిల్';

  @override
  String get confirmSale => 'నిర్ధారించండి';

  @override
  String get edit => 'మార్చండి';

  @override
  String get undo => 'వెనక్కి';

  @override
  String get saleRecorded => 'అమ్మకం నమోదైంది';

  @override
  String get saleUndone => 'అమ్మకం రద్దయింది & స్టాక్ తిరిగి వచ్చింది';

  @override
  String get addCredit => '+ అప్పు రాయండి';

  @override
  String get recordPayment => '− జమ రాయండి';

  @override
  String get remind => 'గుర్తుచేయండి';

  @override
  String get approve => 'అనుమతించి పంపండి';

  @override
  String get discard => 'రద్దు చేయండి';

  @override
  String get offlineStatus => 'ఆఫ్‌లైన్';

  @override
  String get syncingStatus => 'సింక్ అవుతోంది';

  @override
  String get syncedStatus => 'సింక్ అయింది';

  @override
  String pendingItems(int count) {
    return '$count పెండింగ్';
  }

  @override
  String get updatePrice => 'ధర మార్చండి';

  @override
  String get sellingPricePerUnit => 'అమ్మకపు ధర (₹)';

  @override
  String get costPricePerUnit => 'కొనుగోలు ధర (₹)';

  @override
  String get save => 'సేవ్ చేయండి';

  @override
  String get confirmStockIn => 'స్టాక్-ఇన్ నిర్ధారించండి';

  @override
  String get autoConfirmHighConfidence =>
      'అధిక నమ్మకం ఉన్న వాయిస్ అమ్మకాలను ఆటో-నిర్ధారించండి';

  @override
  String get simulateOffline => 'ఆఫ్‌లైన్ మోడ్ (డెమో)';
}
