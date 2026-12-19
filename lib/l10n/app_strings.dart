enum AppLanguage {
  en('en', 'English', 'EN'),
  te('te', 'తెలుగు', 'తె'),
  hi('hi', 'हिंदी', 'हिं');

  final String code;
  final String label;
  final String shortLabel;
  const AppLanguage(this.code, this.label, this.shortLabel);
}

class AppStrings {
  /// Masks a phone number so sensitive user data is never exposed in full.
  static String maskPhone(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 4) return '••••';
    final last4 = digits.substring(digits.length - 4);
    return '•••• ••$last4';
  }

  static String formatRupees(int paise) {
    final bool negative = paise < 0;
    final int absPaise = paise.abs();
    final int rupees = absPaise ~/ 100;
    final int remPaise = absPaise % 100;

    final String formattedInt = _indianGrouping(rupees);
    final String prefix = negative ? '-₹' : '₹';
    if (remPaise == 0) {
      return '$prefix$formattedInt';
    }
    return '$prefix$formattedInt.${remPaise.toString().padLeft(2, '0')}';
  }

  static String _indianGrouping(int value) {
    final s = value.toString();
    if (s.length <= 3) return s;
    final last3 = s.substring(s.length - 3);
    var rest = s.substring(0, s.length - 3);
    final parts = <String>[];
    while (rest.length > 2) {
      parts.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) {
      parts.insert(0, rest);
    }
    return '${parts.join(',')},$last3';
  }

  static String get(AppLanguage lang, String key) {
    final map = _localized[lang] ?? _localized[AppLanguage.en]!;
    return map[key] ?? _localized[AppLanguage.en]![key] ?? key;
  }

  static const Map<AppLanguage, Map<String, String>> _localized = {
    AppLanguage.en: {
      'appName': 'ShopSaathi',
      'shopSubtitle': 'Sri Lakshmi Kirana Store',
      'navHome': 'Home',
      'navChat': 'Chat',
      'navKhata': 'Khata',
      'navStock': 'Stock',
      'navSettings': 'Settings',
      'todaysSales': "Today's Sales",
      'estProfit': 'Est. Profit',
      'totalKhata': 'Total Khata Due',
      'pendingApprovals': 'Pending Approvals',
      'promisedList': 'Promised to Pay',
      'lowStockAlerts': 'Low-Stock Alerts',
      'draftRestock': 'Draft Restock',
      'todaysBills': "Today's Bills (Price-Locked)",
      'noPromises': 'No payment promises yet today',
      'allStockHealthy': 'All items above low-stock level',
      'synced': 'Synced',
      'offline': 'Offline',
      'syncing': 'Syncing',
      'pendingSuffix': 'pending',
      'micHint': 'Tap Mic or type order in Telugu / Hindi / English...',
      'saleChip': 'Sale',
      'supplierBillChip': 'Supplier Bill (Stock In)',
      'confirmAndSave': 'Confirm & Save',
      'approveAndSend': 'Approve & Send',
      'edit': 'Edit',
      'discard': 'Discard',
      'undo': 'UNDO',
      'saleSavedUndo': 'Sale saved & stock updated',
      'khataTitle': 'Customer Khata',
      'addCredit': '+ Add Credit',
      'recordPayment': '- Record Payment',
      'remind': 'Remind',
      'simulateReply': 'Simulate Reply',
      'pendingBalance': 'Pending Due',
      'settled': 'Settled',
      'sortHighest': 'Highest Due',
      'sortOldest': 'Oldest Due',
      'stockTitle': 'Live Inventory',
      'starterPack': 'Load Starter Kirana Pack (25 items)',
      'editPrice': 'Edit Price',
      'priceHistory': 'Price History',
      'adjustStock': 'Adjust Stock',
      'settingsTitle': 'Settings & Sync',
      'language': 'App Language',
      'offlineModeSim': 'Offline Mode Simulator',
      'offlineModeDesc': 'Queue sales & khata locally without internet',
      'autoConfirm': 'Auto-confirm high confidence',
      'autoConfirmDesc': 'Skip confirmation card when AI confidence ≥ 95%',
      'syncQueue': 'Offline Sync Queue',
      'syncNow': 'Sync Now',
      'resetDemo': 'Reset Demo Data',
      'backendConfig': 'n8n & Serverpod Endpoints',
      'listening': 'Listening (Telugu / Hindi / English)... Tap to stop',
    },
    AppLanguage.te: {
      'appName': 'షాప్‌సాథీ (ShopSaathi)',
      'shopSubtitle': 'శ్రీ లక్ష్మి కిరాణా స్టోర్',
      'navHome': 'హోమ్',
      'navChat': 'చాట్',
      'navKhata': 'ఖాతా',
      'navStock': 'స్టాక్',
      'navSettings': 'సెట్టింగ్స్',
      'todaysSales': 'నేటి అమ్మకాలు',
      'estProfit': 'అంచనా లాభం',
      'totalKhata': 'మొత్తం బాకీ',
      'pendingApprovals': 'అనుమతి కోసం',
      'promisedList': 'డబ్బు ఇస్తామన్నవారు',
      'lowStockAlerts': 'తక్కువ స్టాక్ అలర్ట్',
      'draftRestock': 'ఆర్డర్ డ్రాఫ్ట్',
      'todaysBills': 'నేటి బిల్లులు (ధర లాక్)',
      'noPromises': 'ఈరోజు హామీలు లేవు',
      'allStockHealthy': 'అన్ని సరుకులు సరిపడా ఉన్నాయి',
      'synced': 'సింక్ అయింది',
      'offline': 'ఆఫ్‌లైన్',
      'syncing': 'సింక్ అవుతోంది',
      'pendingSuffix': 'పెండింగ్',
      'micHint': 'మైక్ నొక్కండి లేదా తెలుగు / హిందీ / ఇంగ్లీష్‌లో రాయండి...',
      'saleChip': 'అమ్మకం',
      'supplierBillChip': 'సప్లయర్ బిల్ (స్టాక్ ఇన్)',
      'confirmAndSave': 'నిర్ధారించి సేవ్ చేయండి',
      'approveAndSend': 'అనుమతించి పంపండి',
      'edit': 'మార్చు',
      'discard': 'వద్దు',
      'undo': 'వెనక్కి (UNDO)',
      'saleSavedUndo': 'అమ్మకం సేవ్ అయింది, స్టాక్ తగ్గింది',
      'khataTitle': 'కస్టమర్ ఖాతా',
      'addCredit': '+ బాకీ చేర్చు',
      'recordPayment': '- చెల్లింపు నమోదు',
      'remind': 'గుర్తు చేయి',
      'simulateReply': 'రిప్లై పరీక్షించు',
      'pendingBalance': 'ఇవ్వాల్సిన బాకీ',
      'settled': 'బాకీ లేదు',
      'sortHighest': 'ఎక్కువ బాకీ',
      'sortOldest': 'పాత బాకీ',
      'stockTitle': 'లైవ్ స్టాక్',
      'starterPack': 'స్టార్టర్ కిరాణా ప్యాక్ (25 ఐటమ్స్)',
      'editPrice': 'ధర మార్చు',
      'priceHistory': 'ధరల చరిత్ర',
      'adjustStock': 'స్టాక్ సర్దుబాటు',
      'settingsTitle': 'సెట్టింగ్స్ & సింక్',
      'language': 'యాప్ భాష',
      'offlineModeSim': 'ఆఫ్‌లైన్ మోడ్ సిమ్యులేటర్',
      'offlineModeDesc': 'ఇంటర్నెట్ లేకుండానే అమ్మకాలు సేవ్ చేయండి',
      'autoConfirm': 'ఆటో-కన్ఫర్మ్ (95%+)',
      'autoConfirmDesc': 'AI ఖచ్చితత్వం ఎక్కువగా ఉంటే నేరుగా సేవ్ చేయి',
      'syncQueue': 'ఆఫ్‌లైన్ సింక్ క్యూ',
      'syncNow': 'ఇప్పుడే సింక్ చేయి',
      'resetDemo': 'డెమో డేటా రీసెట్',
      'backendConfig': 'n8n & Serverpod సెట్టింగ్స్',
      'listening': 'వింటున్నాను (తెలుగు / హిందీ / EN)... ఆపడానికి నొక్కండి',
    },
    AppLanguage.hi: {
      'appName': 'शॉपसाथी (ShopSaathi)',
      'shopSubtitle': 'श्री लक्ष्मी किराना स्टोर',
      'navHome': 'होम',
      'navChat': 'चैट',
      'navKhata': 'खाता',
      'navStock': 'स्टॉक',
      'navSettings': 'सेटिंग्स',
      'todaysSales': 'आज की बिक्री',
      'estProfit': 'अनुमानित लाभ',
      'totalKhata': 'कुल उधार बाकी',
      'pendingApprovals': 'मंजूरी बाकी',
      'promisedList': 'भुगतान का वादा',
      'lowStockAlerts': 'कम स्टॉक अलर्ट',
      'draftRestock': 'ऑर्डर ड्राफ्ट',
      'todaysBills': 'आज के बिल (रेट लॉक)',
      'noPromises': 'आज कोई वादा नहीं है',
      'allStockHealthy': 'सभी सामान पर्याप्त हैं',
      'synced': 'सिंक हो गया',
      'offline': 'ऑफलाइन',
      'syncing': 'सिंक हो रहा है',
      'pendingSuffix': 'बाकी',
      'micHint': 'माइक दबाएं या हिंदी / तेलुगु / अंग्रेजी में लिखें...',
      'saleChip': 'बिक्री',
      'supplierBillChip': 'सप्लायर बिल (स्टॉक इन)',
      'confirmAndSave': 'पक्का करें और सेव करें',
      'approveAndSend': 'मंजूरी दें और भेजें',
      'edit': 'बदलें',
      'discard': 'हटाएं',
      'undo': 'वापस (UNDO)',
      'saleSavedUndo': 'बिक्री सेव हुई और स्टॉक अपडेट हुआ',
      'khataTitle': 'ग्राहक खाता',
      'addCredit': '+ उधार जोड़ें',
      'recordPayment': '- भुगतान लिखें',
      'remind': 'याद दिलाएं',
      'simulateReply': 'रिप्लाई टेस्ट करें',
      'pendingBalance': 'बाकी उधार',
      'settled': 'हिसाब बराबर',
      'sortHighest': 'सबसे ज्यादा उधार',
      'sortOldest': 'सबसे पुराना उधार',
      'stockTitle': 'लाइव स्टॉक',
      'starterPack': 'स्टार्टर किराना पैक (25 सामान)',
      'editPrice': 'रेट बदलें',
      'priceHistory': 'रेट का इतिहास',
      'adjustStock': 'स्टॉक सुधारें',
      'settingsTitle': 'सेटिंग्स और सिंक',
      'language': 'ऐप की भाषा',
      'offlineModeSim': 'ऑफलाइन मोड सिम्युलेटर',
      'offlineModeDesc': 'बिना इंटरनेट के बिक्री सेव करें',
      'autoConfirm': 'ऑटो-कन्फर्म (95%+)',
      'autoConfirmDesc': 'AI पूरा सही हो तो सीधे सेव करें',
      'syncQueue': 'ऑफलाइन सिंक कतार',
      'syncNow': 'अभी सिंक करें',
      'resetDemo': 'डेमो डेटा रीसेट',
      'backendConfig': 'n8n और Serverpod सेटिंग्स',
      'listening': 'सुन रहा हूँ (हिंदी / तेलुगु / EN)... रोकने के लिए दबाएं',
    },
  };
}
