import '../l10n/app_strings.dart';
import '../models/shop_models.dart';

class StarterPackItemDef {
  final Item item;
  final int sellPricePaise;
  final int costPricePaise;
  final int initialStockBase;

  const StarterPackItemDef({
    required this.item,
    required this.sellPricePaise,
    required this.costPricePaise,
    required this.initialStockBase,
  });
}

class StarterPackData {
  static final List<StarterPackItemDef> items = [
    StarterPackItemDef(
      item: Item(
        id: 'sugar',
        names: {
          AppLanguage.en: 'Sugar',
          AppLanguage.te: 'చక్కెర (Sugar)',
          AppLanguage.hi: 'चीनी (Sugar)',
        },
        aliases: ['sugar', 'chakkera', 'cheeni', 'shakkar', 'చక్కెర', 'चीनी'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 5000,
      ),
      sellPricePaise: 5000, // ₹50/kg
      costPricePaise: 4200, // ₹42/kg
      initialStockBase: 18500, // 18.5 kg
    ),
    StarterPackItemDef(
      item: Item(
        id: 'toor_dal',
        names: {
          AppLanguage.en: 'Toor Dal',
          AppLanguage.te: 'కందిపప్పు (Toor Dal)',
          AppLanguage.hi: 'तूर दाल (Toor Dal)',
        },
        aliases: [
          'toor dal',
          'toor',
          'dal',
          'kandipappu',
          'pappu',
          'arhar',
          'కందిపప్పు',
          'तूर दाल',
        ],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 4000,
      ),
      sellPricePaise: 14000, // ₹140/kg
      costPricePaise: 11800,
      initialStockBase: 12400, // 12.4 kg
    ),
    StarterPackItemDef(
      item: Item(
        id: 'sunflower_oil',
        names: {
          AppLanguage.en: 'Sunflower Oil',
          AppLanguage.te: 'సన్‌ఫ్లవర్ ఆయిల్',
          AppLanguage.hi: 'सूरजमुखी तेल (Oil)',
        },
        aliases: ['sunflower oil', 'oil', 'nune', 'tel', 'నూనె', 'तेल'],
        baseUnit: BaseUnit.ml,
        lowStockThresholdBase: 5000,
      ),
      sellPricePaise: 14000, // ₹140/L
      costPricePaise: 12200,
      initialStockBase: 3000, // 3 L (intentionally low for Low-Stock demo!)
    ),
    StarterPackItemDef(
      item: Item(
        id: 'sona_rice',
        names: {
          AppLanguage.en: 'Sona Masoori Rice',
          AppLanguage.te: 'సోనా మసూరి బియ్యం',
          AppLanguage.hi: 'सोना मसूरी चावल',
        },
        aliases: ['rice', 'sona masoori', 'biyyam', 'chawal', 'బియ్యం', 'चावल'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 10000,
      ),
      sellPricePaise: 6200, // ₹62/kg
      costPricePaise: 5200,
      initialStockBase: 45000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'atta',
        names: {
          AppLanguage.en: 'Wheat Flour (Atta)',
          AppLanguage.te: 'గోధుమ పిండి (Atta)',
          AppLanguage.hi: 'गेहूं का आटा (Atta)',
        },
        aliases: ['atta', 'wheat flour', 'godhuma pindi', 'pindi', 'आटा'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 5000,
      ),
      sellPricePaise: 4600,
      costPricePaise: 3800,
      initialStockBase: 14000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'tea_powder',
        names: {
          AppLanguage.en: 'Tea Powder',
          AppLanguage.te: 'టీ పొడి (Tea)',
          AppLanguage.hi: 'चाय पत्ती (Tea)',
        },
        aliases: ['tea', 'tea powder', 'chai', 'tea podi', 'టీ పొడి', 'चाय'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 1000,
      ),
      sellPricePaise: 32000, // ₹320/kg
      costPricePaise: 26000,
      initialStockBase: 2500,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'salt',
        names: {
          AppLanguage.en: 'Iodized Salt',
          AppLanguage.te: 'ఉప్పు (Salt)',
          AppLanguage.hi: 'नमक (Salt)',
        },
        aliases: ['salt', 'uppu', 'namak', 'ఉప్పు', 'नमक'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 3000,
      ),
      sellPricePaise: 2800,
      costPricePaise: 2000,
      initialStockBase: 10000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'moong_dal',
        names: {
          AppLanguage.en: 'Moong Dal',
          AppLanguage.te: 'పెసరపప్పు (Moong Dal)',
          AppLanguage.hi: 'मूंग दाल',
        },
        aliases: ['moong dal', 'moong', 'pesarapappu', 'मूंग दाल'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 2000,
      ),
      sellPricePaise: 13000,
      costPricePaise: 11000,
      initialStockBase: 6000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'chana_dal',
        names: {
          AppLanguage.en: 'Chana Dal',
          AppLanguage.te: 'శనగపప్పు (Chana Dal)',
          AppLanguage.hi: 'चना दाल',
        },
        aliases: ['chana dal', 'chana', 'sanagapappu', 'चना दाल'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 2000,
      ),
      sellPricePaise: 9600,
      costPricePaise: 8200,
      initialStockBase: 5500,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'urad_dal',
        names: {
          AppLanguage.en: 'Urad Dal',
          AppLanguage.te: 'మినప్పప్పు (Urad Dal)',
          AppLanguage.hi: 'उड़द दाल',
        },
        aliases: ['urad dal', 'urad', 'minapappu', 'उड़द दाल'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 2000,
      ),
      sellPricePaise: 14500,
      costPricePaise: 12500,
      initialStockBase: 4000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'besan',
        names: {
          AppLanguage.en: 'Besan (Gram Flour)',
          AppLanguage.te: 'శనగపిండి (Besan)',
          AppLanguage.hi: 'बेसन',
        },
        aliases: ['besan', 'gram flour', 'sanagapindi', 'बेसन'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 2000,
      ),
      sellPricePaise: 10000,
      costPricePaise: 8500,
      initialStockBase: 4000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'poha',
        names: {
          AppLanguage.en: 'Poha (Flattened Rice)',
          AppLanguage.te: 'అటుకులు (Poha)',
          AppLanguage.hi: 'पोहा',
        },
        aliases: ['poha', 'atukulu', 'పోహా', 'पोहा'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 2000,
      ),
      sellPricePaise: 6000,
      costPricePaise: 4800,
      initialStockBase: 3500,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'rava',
        names: {
          AppLanguage.en: 'Bombay Rava (Sooji)',
          AppLanguage.te: 'బొంబాయి రవ్వ',
          AppLanguage.hi: 'सूजी (Rava)',
        },
        aliases: ['rava', 'sooji', 'suji', 'ravva', 'రవ్వ', 'सूजी'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 2000,
      ),
      sellPricePaise: 5400,
      costPricePaise: 4400,
      initialStockBase: 5000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'milk',
        names: {
          AppLanguage.en: 'Toned Milk (Packet)',
          AppLanguage.te: 'పాలు (Milk)',
          AppLanguage.hi: 'दूध (Milk)',
        },
        aliases: ['milk', 'paalu', 'doodh', 'పాలు', 'दूध'],
        baseUnit: BaseUnit.ml,
        lowStockThresholdBase: 3000,
      ),
      sellPricePaise: 6400, // ₹64/L
      costPricePaise: 5800,
      initialStockBase: 8000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'curd',
        names: {
          AppLanguage.en: 'Fresh Curd',
          AppLanguage.te: 'పెరుగు (Curd)',
          AppLanguage.hi: 'दही (Curd)',
        },
        aliases: ['curd', 'perugu', 'dahi', 'పెరుగు', 'दही'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 1500,
      ),
      sellPricePaise: 8000,
      costPricePaise: 7000,
      initialStockBase: 3000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'eggs',
        names: {
          AppLanguage.en: 'Farm Eggs',
          AppLanguage.te: 'గుడ్లు (Eggs)',
          AppLanguage.hi: 'अंडे (Eggs)',
        },
        aliases: ['egg', 'eggs', 'gudlu', 'ande', 'గుడ్లు', 'अंडे'],
        baseUnit: BaseUnit.pcs,
        lowStockThresholdBase: 24,
      ),
      sellPricePaise: 700, // ₹7/pc
      costPricePaise: 550,
      initialStockBase: 60,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'turmeric',
        names: {
          AppLanguage.en: 'Turmeric Powder',
          AppLanguage.te: 'పసుపు (Turmeric)',
          AppLanguage.hi: 'हल्दी पाउडर',
        },
        aliases: ['turmeric', 'pasupu', 'haldi', 'పసుపు', 'हल्दी'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 500,
      ),
      sellPricePaise: 24000,
      costPricePaise: 19000,
      initialStockBase: 1500,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'chilli_powder',
        names: {
          AppLanguage.en: 'Red Chilli Powder',
          AppLanguage.te: 'కారం పొడి (Chilli)',
          AppLanguage.hi: 'लाल मिर्च पाउडर',
        },
        aliases: ['chilli', 'chilli powder', 'karam', 'mirch', 'కారం', 'मिर्च'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 1000,
      ),
      sellPricePaise: 28000,
      costPricePaise: 23000,
      initialStockBase: 2000,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'coriander_powder',
        names: {
          AppLanguage.en: 'Coriander Powder',
          AppLanguage.te: 'ధనియాల పొడి',
          AppLanguage.hi: 'धनिया पाउडर',
        },
        aliases: ['coriander', 'dhaniya', 'dhaniyalu', 'ధనియాలు', 'धनिया'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 500,
      ),
      sellPricePaise: 20000,
      costPricePaise: 16000,
      initialStockBase: 1200,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'mustard',
        names: {
          AppLanguage.en: 'Mustard Seeds',
          AppLanguage.te: 'ఆవాలు (Mustard)',
          AppLanguage.hi: 'राई / सरसों',
        },
        aliases: ['mustard', 'aavalu', 'rai', 'sarson'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 500,
      ),
      sellPricePaise: 15000,
      costPricePaise: 12000,
      initialStockBase: 1200,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'jeera',
        names: {
          AppLanguage.en: 'Cumin Seeds (Jeera)',
          AppLanguage.te: 'జీలకర్ర (Jeera)',
          AppLanguage.hi: 'जीरा',
        },
        aliases: ['jeera', 'cumin', 'jeelakarra', 'जीरा'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 500,
      ),
      sellPricePaise: 36000,
      costPricePaise: 30000,
      initialStockBase: 900,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'tamarind',
        names: {
          AppLanguage.en: 'Tamarind',
          AppLanguage.te: 'చింతపండు (Tamarind)',
          AppLanguage.hi: 'इमली (Tamarind)',
        },
        aliases: ['tamarind', 'chintapandu', 'imli', 'చింతపండు', 'इमली'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 1000,
      ),
      sellPricePaise: 16000,
      costPricePaise: 13000,
      initialStockBase: 2500,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'jaggery',
        names: {
          AppLanguage.en: 'Jaggery (Bellam)',
          AppLanguage.te: 'బెల్లం (Jaggery)',
          AppLanguage.hi: 'गुड़ (Jaggery)',
        },
        aliases: ['jaggery', 'bellam', 'gud', 'బెల్లం', 'गुड़'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 2000,
      ),
      sellPricePaise: 7000,
      costPricePaise: 5600,
      initialStockBase: 4500,
    ),
    StarterPackItemDef(
      item: Item(
        id: 'bath_soap',
        names: {
          AppLanguage.en: 'Bath Soap (Bar)',
          AppLanguage.te: 'సబ్బు (Soap)',
          AppLanguage.hi: 'नहाने का साबुन',
        },
        aliases: ['soap', 'sabbu', 'sabun', 'సబ్బు', 'साबुन'],
        baseUnit: BaseUnit.pcs,
        lowStockThresholdBase: 10,
      ),
      sellPricePaise: 3500, // ₹35/pc
      costPricePaise: 2900,
      initialStockBase: 6, // Low stock!
    ),
    StarterPackItemDef(
      item: Item(
        id: 'detergent',
        names: {
          AppLanguage.en: 'Detergent Powder',
          AppLanguage.te: 'సర్ఫ్ / డిటర్జెంట్',
          AppLanguage.hi: 'डिटर्जेंट पाउडर',
        },
        aliases: ['detergent', 'surf', 'washing powder', 'సర్ఫ్'],
        baseUnit: BaseUnit.g,
        lowStockThresholdBase: 2000,
      ),
      sellPricePaise: 9000,
      costPricePaise: 7400,
      initialStockBase: 6000,
    ),
  ];

  static const List<Customer> initialCustomers = [
    Customer(
      id: 'cust_ramesh',
      name: 'Ramesh',
      phone: '+91 98480 11223',
      language: AppLanguage.te,
      locality: 'Ameerpet',
    ),
    Customer(
      id: 'cust_suresh',
      name: 'Suresh',
      phone: '+91 98480 44556',
      language: AppLanguage.te,
      locality: 'SR Nagar',
    ),
    Customer(
      id: 'cust_lakshmi',
      name: 'Lakshmi Devi',
      phone: '+91 99890 77889',
      language: AppLanguage.te,
      locality: 'Begumpet',
    ),
    Customer(
      id: 'cust_venkat',
      name: 'Venkat Rao',
      phone: '+91 97010 33445',
      language: AppLanguage.hi,
      locality: 'Kukatpally',
    ),
  ];
}
