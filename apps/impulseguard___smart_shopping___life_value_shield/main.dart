import 'package:flutter/material.dart';

void main() {
  runApp(const ImpulseGuardApp());
}

class ImpulseGuardApp extends StatelessWidget {
  const ImpulseGuardApp({super.key});

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'ImpulseGuard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F6),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  double _hourlyWage = 20.0;
  double _savedTotal = 345.50;
  int _streakDays = 14;

  final List<Map<String, dynamic>> _coolingItems = [
    {
      'name': 'Wireless Gaming Headset',
      'price': 129.99,
      'hours': 6.5,
      'daysLeft': 2,
      'category': 'Electronics',
    },
    {
      'name': 'Designer Sneakers',
      'price': 185.00,
      'hours': 9.25,
      'daysLeft': 5,
      'category': 'Fashion',
    },
  ];

  void _addCoolingItem(String name, double price, double hours, String category) {
    setState(() {
      _coolingItems.add({
        'name': name,
        'price': price,
        'hours': hours,
        'daysLeft': 3,
        'category': category,
      });
    });
  }

  void _removeCoolingItem(int index, bool savedMoney) {
    setState(() {
      if (savedMoney) {
        _savedTotal += _coolingItems[index]['price'] as double;
      }
      _coolingItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      DecisionShieldTab(
        hourlyWage: _hourlyWage,
        onWageChanged: (newWage) {
          setState(() {
            _hourlyWage = newWage;
          });
        },
        onAddToVault: (name, price, hours, cat) {
          _addCoolingItem(name, price, hours, cat);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$name added to Cooling Vault!'),
              backgroundColor: Colors.teal,
            ),
          );
        },
      ),
      CoolingLockerTab(
        items: _coolingItems,
        savedTotal: _savedTotal,
        onResist: (index) => _removeCoolingItem(index, true),
        onBuy: (index) => _removeCoolingItem(index, false),
      ),
      const MicroToolsTab(),
      const FloatingHudTab(),
      SavingsVaultTab(
        savedTotal: _savedTotal,
        streakDays: _streakDays,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        title: Row(
          children: const [
            Icon(Icons.shield, color: Colors.amber),
            SizedBox(width: 8),
            Text(
              'ImpulseGuard',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.stars, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(
                  '\$${_savedTotal.toStringAsFixed(0)} Saved',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Shield',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ac_unit),
            label: 'Cooling Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build_circle),
            label: 'Micro Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Overlay HUD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Vault & Badges',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// TAB 1: DECISION SHIELD ENGINE
// ==========================================
class DecisionShieldTab extends StatefulWidget {
  final double hourlyWage;
  final ValueChanged<double> onWageChanged;
  final Function(String, double, double, String) onAddToVault;

  const DecisionShieldTab({
    super.key,
    required.hourlyWage,
    required.onWageChanged,
    required.onAddToVault,
  });

  @override
  State<DecisionShieldTab> createState() => _DecisionShieldTabState();
}

class _DecisionShieldTabState extends State<DecisionShieldTab> {
  final _nameController = TextEditingController(text: 'Smart Watch');
  final _priceController = TextEditingController(text: '149.99');
  final _wageController = TextEditingController();

  String _selectedCategory = 'Gadgets';
  int _expectedUsesPerMonth = 15;
  double _emotionalNeedLevel = 3; // 1 to 5

  final List<String> _categories = [
    'Gadgets',
    'Fashion',
    'Gaming',
    'Home Decor',
    'Snacks/Food',
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    _wageController.text = widget.hourlyWage.toStringAsFixed(0);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _wageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final price = double.tryParse(_priceController.text) ?? 0.0;
    final wage = double.tryParse(_wageController.text) ?? 1.0;
    final safeWage = wage <= 0 ? 1.0 : wage;

    final hoursToWork = price / safeWage;
    final annualUses = _expectedUsesPerMonth * 12;
    final costPerUse = annualUses > 0 ? (price / annualUses) : price;

    String recommendation;
    Color recColor;

    if (hoursToWork > 10 || _emotionalNeedLevel <= 2) {
      recommendation = 'HIGH IMPULSE RISK - LOCK IN VAULT';
      recColor = Colors.red;
    } else if (hoursToWork > 4 || _emotionalNeedLevel == 3) {
      recommendation = 'MODERATE VALUE - WAIT 24 HOURS';
      recColor = Colors.orange;
    } else {
      recommendation = 'GOOD VALUE - REASONABLE PURCHASE';
      recColor = Colors.green;
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hourly wage quick setup bar
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.teal.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.work, color: Colors.teal),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Your Net Hourly Wage:',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ),
                  SizedBox(
                    width: 80,
                    height: 40,
                    child: TextField(
                      controller: _wageController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        prefixText: '\$',
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      onChanged: (val) {
                        final parsed = double.tryParse(val);
                        if (parsed != null && parsed > 0) {
                          widget.onWageChanged(parsed);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Item Input Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Analyze Potential Purchase',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _nameController,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        labelText: 'Item Name',
                        prefixIcon: Icon(Icons.shopping_bag),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _priceController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              labelText: 'Price (\$)'),
                              prefixText: '\$',
                              prefixIcon: Icon(Icons.attach_money),
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: _selectedCategory,
                            decoration: const InputDecoration(
                              labelText: 'Category',
                              border: OutlineInputBorder(),
                            ),
                            items: _categories
                                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) setState(() => _selectedCategory = val);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Estimated Uses per Month: $_expectedUsesPerMonth times',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    Slider(
                      value: _expectedUsesPerMonth.toDouble(),
                      min: 1,
                      max: 60,
                      divisions: 59,
                      activeColor: Colors.teal,
                      label: '$_expectedUsesPerMonth/mo',
                      onChanged: (val) => setState(() => _expectedUsesPerMonth = val.round()),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Emotional Urge Level (1 = Low, 5 = High Impulse): ${_emotionalNeedLevel.round()}',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    Slider(
                      value: _emotionalNeedLevel,
                      min: 1,
                      max: 5,
                      divisions: 4,
                      activeColor: Colors.orange,
                      label: '${_emotionalNeedLevel.round()}',
                      onChanged: (val) => setState(() => _emotionalNeedLevel = val),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Live Calculation Shield Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: recColor, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: recColor.withOpacity(0.1),
                    blurRadius: 8,
                    spreadRadius: 2,
                  )
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: recColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      recommendation,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAxisAlignment.center,
                    children: [
                      _buildMetricChip(
                        icon: Icons.schedule,
                        label: 'Work Required',
                        value: '${hoursToWork.toStringAsFixed(1)} Hours',
                        color: Colors.indigo,
                      ),
                      _buildMetricChip(
                        icon: Icons.repeat,
                        label: 'Cost Per Use (1 yr)',
                        value: '\$${costPerUse.toStringAsFixed(2)}',
                        color: Colors.teal,
                      ),
                      _buildMetricChip(
                        icon: Icons.trending_up,
                        label: '5-Yr Invest Opportunity',
                        value: '\$${(price * 1.4).toStringAsFixed(0)}',
                        color: Colors.blueGrey,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (_nameController.text.isNotEmpty && price > 0) {
                          widget.onAddToVault(
                            _nameController.text,
                            price,
                            hoursToWork,
                            _selectedCategory,
                          );
                        }
                      },
                      icon: const Icon(Icons.ac_unit),
                      label: const Text(
                        'Lock in 72-Hour Cooling Vault',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricChip({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ==========================================
// TAB 2: COOLING LOCKER VAULT
// ==========================================
class CoolingLockerTab extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final double savedTotal;
  final Function(int) onResist;
  final Function(int) onBuy;

  const CoolingLockerTab({
    super.key,
    required.items,
    required.savedTotal,
    required.onResist,
    required.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.teal.withOpacity(0.1),
            child: Row(
              children: [
                const Icon(Icons.lock_clock, color: Colors.teal, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Impulse Cooling Vault',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      Text(
                        'Wait 72 hours before buying. 82% of impulse urges disappear!',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.check_circle_outline, size: 64, color: Colors.teal),
                          SizedBox(height: 12),
                          Text(
                            'Your Cooling Vault is Empty!',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Use the Decision Shield tab to lock items here before buying.',
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Chip(
                                    label: Text(
                                      item['category'] as String,
                                      style: const TextStyle(fontSize: 10, color: Colors.teal),
                                    ),
                                    backgroundColor: Colors.teal.withOpacity(0.1),
                                    padding: EdgeInsets.zero,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  const Spacer(),
                                  Row(
                                    children: [
                                      const Icon(Icons.timer, size: 14, color: Colors.orange),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${item['daysLeft']} days left',
                                        style: const TextStyle(
                                          color: Colors.orange,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item['name'] as String,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(
                                    '\$${(item['price'] as double).toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.teal,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '(${item['hours']} hrs of work)',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.red,
                                        side: const BorderSide(color: Colors.red),
                                      ),
                                      onPressed: () => onBuy(index),
                                      icon: const Icon(Icons.shopping_cart_checkout, size: 16),
                                      label: const Text(
                                        'Bought It',
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green,
                                        foregroundColor: Colors.white,
                                      ),
                                      onPressed: () => onResist(index),
                                      icon: const Icon(Icons.savings, size: 16),
                                      label: const Text(
                                        'Resisted! (+Save)',
                                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// TAB 3: MICRO TOOLS HUB
// ==========================================
class MicroToolsTab extends StatefulWidget {
  const MicroToolsTab({super.key});

  @override
  State<MicroToolsTab> createState() => _MicroToolsTabState();
}

class _MicroToolsTabState extends State<MicroToolsTab> {
  // Cost Per Wear Tool State
  double _itemCost = 120.0;
  double _wearsPerYear = 30.0;

  // Subscription Audit Tool State
  double _subPrice = 14.99;
  int _subCount = 4;

  // Bill Splitter Tool State
  double _totalBill = 85.0;
  int _peopleCount = 3;
  double _tipPercent = 15.0;

  @override
  Widget build(BuildContext context) {
    final annualSubDrain = _subPrice * _subCount * 12;
    final costPerWear = _wearsPerYear > 0 ? (_itemCost / _wearsPerYear) : _itemCost;

    final totalWithTip = _totalBill * (1 + (_tipPercent / 100));
    final perPersonBill = _peopleCount > 0 ? (totalWithTip / _peopleCount) : totalWithTip;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Everyday Smart Micro-Tools',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 4),
            Text(
              'Quick practical calculators for daily micro-decisions.',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),

            // Tool 1: Cost Per Wear
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.dry_cleaning, color: Colors.indigo),
                        SizedBox(width: 8),
                        Text(
                          'Cost-Per-Wear / Use Matrix',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Item Price',
                              prefixText: '\$',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            ),
                            onChanged: (v) {
                              setState(() {
                                _itemCost = double.tryParse(v) ?? 1.0;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Wears / Year',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            ),
                            onChanged: (v) {
                              setState(() {
                                _wearsPerYear = double.tryParse(v) ?? 1.0;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.indigo.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Real Cost per Wear:',
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
                          ),
                          Text(
                            '\$${costPerWear.toStringAsFixed(2)} / use',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Tool 2: Subscription Drain Radar
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.autorenew, color: Colors.deepOrange),
                        SizedBox(width: 8),
                        Text(
                          'Recurring Micro-Subscription Radar',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Avg monthly sub price: \$${_subPrice.toStringAsFixed(2)} | Active subs: $_subCount',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Slider(
                      value: _subCount.toDouble(),
                      min: 1,
                      max: 15,
                      divisions: 14,
                      activeColor: Colors.deepOrange,
                      onChanged: (val) => setState(() => _subCount = val.round()),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.deepOrange.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Annual Wallet Drain:',
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
                          ),
                          Text(
                            '\$${annualSubDrain.toStringAsFixed(2)} / yr',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrange,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Tool 3: Fair Micro-Bill & Tip Splitter
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.groups, color: Colors.teal),
                        SizedBox(width: 8),
                        Text(
                          'Instant Bill & Tip Splitter',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Total Bill',
                              prefixText: '\$',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            ),
                            onChanged: (v) {
                              setState(() {
                                _totalBill = double.tryParse(v) ?? 0.0;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'People',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            ),
                            onChanged: (v) {
                              setState(() {
                                _peopleCount = int.tryParse(v) ?? 1;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tip: ${_tipPercent.round()}%',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    Slider(
                      value: _tipPercent,
                      min: 0,
                      max: 30,
                      divisions: 6,
                      activeColor: Colors.teal,
                      onChanged: (val) => setState(() => _tipPercent = val),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.teal.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Each Person Pays:',
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
                          ),
                          Text(
                            '\$${perPersonBill.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.teal,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TAB 4: FLOATING HUD & OVERLAY SIMULATOR
// ==========================================
class FloatingHudTab extends StatefulWidget {
  const FloatingHudTab({super.key});

  @override
  State<FloatingHudTab> createState() => _FloatingHudTabState();
}

class _FloatingHudTabState extends State<FloatingHudTab> {
  bool _overlayEnabled = true;
  bool _stickyNotificationEnabled = true;
  bool _autoDetectShoppingApps = true;
  String _activeAlert = 'Hourly Wage Converter Active';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Floating Protection HUD Settings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 4),
            Text(
              'Keep continuous mindfulness active while browsing online shopping apps.',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),

            // Live Simulator Preview Banner
            Card(
              color: Colors.blueGrey.shade900,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.phone_android, color: Colors.tealAccent),
                        SizedBox(width: 8),
                        Text(
                          'LIVE SCREEN OVERLAY PREVIEW',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Floating Badge Mockup
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade800,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black87,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                          border: Border.all(color: Colors.tealAccent.withOpacity(0.5)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.shield, color: Colors.amber, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              _activeAlert,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                '\$20/hr',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'This floating widget stays visible over shopping apps to instantly translate prices into work hours.',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Controls
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text(
                      'Enable Floating Screen HUD',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: const Text(
                      'Draws over Amazon, eBay, AliExpress, and browser apps.',
                      style: TextStyle(fontSize: 11),
                    ),
                    value: _overlayEnabled,
                    activeColor: Colors.teal,
                    onChanged: (val) => setState(() => _overlayEnabled = val),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text(
                      'Sticky Control Center Notification',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: const Text(
                      'Quick access widget from phone notification shade.',
                      style: TextStyle(fontSize: 11),
                    ),
                    value: _stickyNotificationEnabled,
                    activeColor: Colors.teal,
                    onChanged: (val) => setState(() => _stickyNotificationEnabled = val),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text(
                      'Auto-Detect E-Commerce Apps',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: const Text(
                      'Auto-triggers shield when opening known shopping platforms.',
                      style: TextStyle(fontSize: 11),
                    ),
                    value: _autoDetectShoppingApps,
                    activeColor: Colors.teal,
                    onChanged: (val) => setState(() => _autoDetectShoppingApps = val),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Alert Style Selector
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Overlay Mode Preset',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('Hourly Wage Mode'),
                          selected: _activeAlert == 'Hourly Wage Converter Active',
                          selectedColor: Colors.teal.withOpacity(0.2),
                          onSelected: (sel) {
                            if (sel) {
                              setState(() => _activeAlert = 'Hourly Wage Converter Active');
                            }
                          },
                        ),
                        ChoiceChip(
                          label: const Text('24h Cooling Alert'),
                          selected: _activeAlert == '72h Impulse Guard Active',
                          selectedColor: Colors.teal.withOpacity(0.2),
                          onSelected: (sel) {
                            if (sel) {
                              setState(() => _activeAlert = '72h Impulse Guard Active');
                            }
                          },
                        ),
                        ChoiceChip(
                          label: const Text('Savings Streak HUD'),
                          selected: _activeAlert == '14-Day Streak Protection',
                          selectedColor: Colors.teal.withOpacity(0.2),
                          onSelected: (sel) {
                            if (sel) {
                              setState(() => _activeAlert = '14-Day Streak Protection');
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TAB 5: SAVINGS VAULT & BADGES
// ==========================================
class SavingsVaultTab extends StatelessWidget {
  final double savedTotal;
  final int streakDays;

  const SavingsVaultTab({
    super.key,
    required.savedTotal,
    required.streakDays,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> badges = [
      {
        'title': 'Impulse Rookie',
        'desc': 'Saved your first \$50',
        'unlocked': savedTotal >= 50,
        'icon': Icons.shield_outlined,
      },
      {
        'title': '7-Day Guardian',
        'desc': 'Maintained 7-day streak',
        'unlocked': streakDays >= 7,
        'icon': Icons.local_fire_department,
      },
      {
        'title': 'Vault Master',
        'desc': 'Saved over \$250',
        'unlocked': savedTotal >= 250,
        'icon': Icons.workspace_premium,
      },
      {
        'title': 'Mindful Shopper',
        'desc': 'Resisted 10 impulse items',
        'unlocked': true,
        'icon': Icons.psychology,
      },
      {
        'title': 'Wealth Builder',
        'desc': 'Saved over \$500',
        'unlocked': savedTotal >= 500,
        'icon': Icons.monetization_on,
      },
      {
        'title': 'Iron Will',
        'desc': '30-Day streak champion',
        'unlocked': streakDays >= 30,
        'icon': Icons.military_tech,
      },
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Savings Hero Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.teal, Color(0xFF004D40)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black87,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'TOTAL IMPULSE MONEY SAVED',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '\$${savedTotal.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.amber,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.local_fire_department, color: Colors.orangeAccent, size: 20),
                      const SizedBox(width: 6),
                      Text(
                        '$streakDays Day Discipline Streak!',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Achievement Badges',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 4),
            Text(
              'Earn badges by resisting unnecessary purchases.',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),

            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: badges.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                final b = badges[index];
                final bool unlocked = b['unlocked'] as bool;
                return Card(
                  color: unlocked ? Colors.white : Colors.grey.shade200,
                  elevation: unlocked ? 2 : 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: unlocked ? Colors.teal.withOpacity(0.3) : Colors.transparent,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          b['icon'] as IconData,
                          color: unlocked ? Colors.teal : Colors.grey,
                          size: 28,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          b['title'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: unlocked ? Colors.black87 : Colors.grey.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          b['desc'] as String,
                          style: TextStyle(
                            fontSize: 10,
                            color: unlocked ? Colors.grey.shade600 : Colors.grey.shade500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}