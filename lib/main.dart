import 'package:flutter/material.dart';

void main() {
  runApp(const MicroVerdictApp());
}

class MicroVerdictApp extends StatelessWidget {
  const MicroVerdictApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MicroVerdict',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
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

  final List<Widget> _pages = const [
    VerdictStudioPage(),
    DealShowdownPage(),
    ImpulseSandboxPage(),
    FloatingAssistantPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.psychology),
            selectedIcon: Icon(Icons.psychology, color: Colors.indigo),
            label: 'Verdict',
          ),
          NavigationDestination(
            icon: Icon(Icons.compare_arrows),
            selectedIcon: Icon(Icons.compare_arrows, color: Colors.indigo),
            label: 'Deal Matrix',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune),
            selectedIcon: Icon(Icons.tune, color: Colors.indigo),
            label: 'Impulse',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets),
            selectedIcon: Icon(Icons.widgets, color: Colors.indigo),
            label: 'Overlay Mode',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// PAGE 1: VERDICT STUDIO (Work-Hour & Tradeoff Visualizer)
// ---------------------------------------------------------
class VerdictStudioPage extends StatefulWidget {
  const VerdictStudioPage({super.key});

  @override
  State<VerdictStudioPage> createState() => _VerdictStudioPageState();
}

class _VerdictStudioPageState extends State<VerdictStudioPage> {
  final TextEditingController _itemController = TextEditingController(text: 'Wireless Earbuds');
  final TextEditingController _priceController = TextEditingController(text: '75.00');
  final TextEditingController _hourlyWageController = TextEditingController(text: '18.50');

  double _expectedUsageMonths = 12;
  String _verdictRating = 'THINK TWICE';
  Color _verdictColor = Colors.amber;

  void _recalculate() {
    setState(() {
      double price = double.tryParse(_priceController.text) ?? 0;
      double wage = double.tryParse(_hourlyWageController.text) ?? 1;
      if (wage <= 0) wage = 1;

      double workHours = price / wage;

      if (workHours < 2 && price < 30) {
        _verdictRating = 'GREAT VALUE';
        _verdictColor = Colors.green;
      } else if (workHours < 6) {
        _verdictRating = 'MODERATE BUY';
        _verdictColor = Colors.teal;
      } else if (workHours < 15) {
        _verdictRating = 'THINK TWICE';
        _verdictColor = Colors.amber;
      } else {
        _verdictRating = 'HIGH IMPULSE RISK';
        _verdictColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double price = double.tryParse(_priceController.text) ?? 0;
    double wage = double.tryParse(_hourlyWageController.text) ?? 1;
    if (wage <= 0) wage = 1;

    double workHours = price / wage;
    double dailyCost = price / (_expectedUsageMonths * 30);
    int coffeeSwaps = (price / 4.50).floor();
    int mealSwaps = (price / 12.00).floor();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verdict Studio', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _itemController.clear();
              _priceController.clear();
              _hourlyWageController.clear();
              _recalculate();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.indigo.shade200),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: const Icon(Icons.lightbulb, color: Colors.white),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Smart Value Evaluator',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Convert money into real labor hours and daily tradeoffs.',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Inputs
              TextField(
                controller: _itemController,
                decoration: const InputDecoration(
                  labelText: 'Item or Purchase Name',
                  prefixIcon: Icon(Icons.shopping_bag),
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => _recalculate(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Price (\$) *',
                        prefixIcon: Icon(Icons.attach_money),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => _recalculate(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _hourlyWageController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Hourly Earnings (\$) *',
                        prefixIcon: Icon(Icons.schedule),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => _recalculate(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Usage Duration Slider
              Text(
                'Expected Usage Lifetime: ${_expectedUsageMonths.round()} Months',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Slider(
                value: _expectedUsageMonths,
                min: 1,
                max: 36,
                divisions: 35,
                label: '${_expectedUsageMonths.round()} Months',
                onChanged: (val) {
                  setState(() {
                    _expectedUsageMonths = val;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Dynamic Verdict Card
              Card(
                elevation: 4,
                color: _verdictColor.withOpacity(0.15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: _verdictColor, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        children: [
                          Icon(Icons.stars, color: _verdictColor, size: 28),
                          Text(
                            _verdictRating,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: _verdictColor,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Labor Required: ${workHours.toStringAsFixed(1)} Work Hours',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Actual Daily Ownership Cost: \$${dailyCost.toStringAsFixed(2)} / day',
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Life Tradeoff Swaps Card
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Real Life Swaps (What else does this buy?)',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Chip(
                            avatar: const Icon(Icons.coffee, size: 18),
                            label: Text('$coffeeSwaps Artisan Coffees (\$4.50 ea)'),
                            backgroundColor: Colors.amber.shade50,
                          ),
                          Chip(
                            avatar: const Icon(Icons.restaurant, size: 18),
                            label: Text('$mealSwaps Fresh Meals (\$12 ea)'),
                            backgroundColor: Colors.teal.shade50,
                          ),
                          Chip(
                            avatar: const Icon(Icons.trending_up, size: 18),
                            label: Text('5-Yr Invested: \$${(price * 1.4).toStringAsFixed(0)}'),
                            backgroundColor: Colors.indigo.shade50,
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
      ),
    );
  }
}

// ---------------------------------------------------------
// PAGE 2: DEAL SHOWDOWN (Unit Price & Grocery Comparison)
// ---------------------------------------------------------
class DealShowdownPage extends StatefulWidget {
  const DealShowdownPage({super.key});

  @override
  State<DealShowdownPage> createState() => _DealShowdownPageState();
}

class DealItem {
  String name;
  double price;
  double quantity;
  String unit;

  DealItem({
    required this.name,
    required this.price,
    required this.quantity,
    required this.unit,
  });

  double get unitPrice => quantity > 0 ? price / quantity : 0;
}

class _DealShowdownPageState extends State<DealShowdownPage> {
  final List<DealItem> _items = [
    DealItem(name: 'Option A (Standard Pack)', price: 12.50, quantity: 500, unit: 'g'),
    DealItem(name: 'Option B (Promo Multi-Pack)', price: 18.99, quantity: 850, unit: 'g'),
  ];

  void _addNewOption() {
    setState(() {
      _items.add(
        DealItem(
          name: 'Option ${String.fromCharCode(65 + _items.length)}',
          price: 10.0,
          quantity: 400,
          unit: 'g',
        ),
      );
    });
  }

  void _removeOption(int index) {
    if (_items.length > 2) {
      setState(() {
        _items.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Find best deal
    int bestIndex = 0;
    double lowestUnitPrice = double.infinity;

    for (int i = 0; i < _items.length; i++) {
      if (_items[i].unitPrice > 0 && _items[i].unitPrice < lowestUnitPrice) {
        lowestUnitPrice = _items[i].unitPrice;
        bestIndex = i;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Deal Showdown Matrix', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNewOption,
        icon: const Icon(Icons.add),
        label: const Text('Add Option'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Banner
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.compare_arrows, color: Colors.teal),
                    const SizedBox(width: 10),
                    Expanded(
                      child: const Text(
                        'Compare unit prices across sizes or sales tricks to reveal real savings.',
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Item Cards
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  bool isBest = index == bestIndex && _items.length > 1;
                  var item = _items[index];

                  return Card(
                    elevation: isBest ? 4 : 1,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: isBest ? Colors.green : Colors.grey.shade300,
                        width: isBest ? 2.5 : 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              if (isBest)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'BEST DEAL',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              if (_items.length > 2)
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.grey, size: 20),
                                  onPressed: () => _removeOption(index),
                                ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: item.price.toString(),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Price (\$) *',
                                    isDense: true,
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) {
                                    setState(() {
                                      item.price = double.tryParse(val) ?? 0;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextFormField(
                                  initialValue: item.quantity.toString(),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Qty / Weight *',
                                    isDense: true,
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) {
                                    setState(() {
                                      item.quantity = double.tryParse(val) ?? 0;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                width: 70,
                                child: TextFormField(
                                  initialValue: item.unit,
                                  decoration: const InputDecoration(
                                    labelText: 'Unit *',
                                    isDense: true,
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) {
                                    setState(() {
                                      item.unit = val.isEmpty ? 'unit' : val;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Calculated Rate:',
                                  style: TextStyle(fontSize: 13, color: Colors.grey),
                                ),
                                Text(
                                  '\$${item.unitPrice.toStringAsFixed(4)} / ${item.unit}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: isBest ? Colors.green.shade800 : Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 60), // Spacing for FAB
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// PAGE 3: IMPULSE SANDBOX (Psychology Slider Score Engine)
// ---------------------------------------------------------
class ImpulseSandboxPage extends StatefulWidget {
  const ImpulseSandboxPage({super.key});

  @override
  State<ImpulseSandboxPage> createState() => _ImpulseSandboxPageState();
}

class _ImpulseSandboxPageState extends State<ImpulseSandboxPage> {
  double _emotionalDrive = 7.0;
  double _practicalNeed = 3.0;
  double _affordability = 5.0;
  bool _has48HourDelay = false;

  @override
  Widget build(BuildContext context) {
    // Score calculation
    double score = (_practicalNeed * 4.0) + (_affordability * 3.0) - (_emotionalDrive * 3.0);
    if (_has48HourDelay) score += 15.0;
    if (score < 0) score = 0;
    if (score > 100) score = 100;

    String recommendation;
    Color statusColor;

    if (score >= 65) {
      recommendation = 'PASSED: Rational Purchase';
      statusColor = Colors.green;
    } else if (score >= 40) {
      recommendation = 'WAIT 24 HOURS BEFORE BUYING';
      statusColor = Colors.amber;
    } else {
      recommendation = 'HIGH RISK IMPULSE BUY! WALK AWAY';
      statusColor = Colors.red;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Impulse Sandbox', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Psychological Gauge Card
              Card(
                elevation: 4,
                color: statusColor.withOpacity(0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: statusColor, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        'RATIONALITY SCORE',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${score.round()} / 100',
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          recommendation,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'Evaluate Impulse Factors',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // Factor Sliders
              _buildSliderTile(
                title: 'Emotional Hype / Excitement',
                subtitle: 'Are you buying because of mood, ad hype, or stress?',
                value: _emotionalDrive,
                activeColor: Colors.deepOrange,
                onChanged: (val) => setState(() => _emotionalDrive = val),
              ),
              _buildSliderTile(
                title: 'Practical Daily Need',
                subtitle: 'Will you use this regularly for practical work/life?',
                value: _practicalNeed,
                activeColor: Colors.teal,
                onChanged: (val) => setState(() => _practicalNeed = val),
              ),
              _buildSliderTile(
                title: 'Budget Comfort / Affordability',
                subtitle: 'Does this purchase leave your savings untouched?',
                value: _affordability,
                activeColor: Colors.indigo,
                onChanged: (val) => setState(() => _affordability = val),
              ),

              const SizedBox(height: 12),

              // 48-Hour Cool-off Checkbox
              SwitchListTile(
                title: const Text('Applied 48-Hour Cool-off Rule', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('Did you wait 2 days before deciding? (+15 Boost)'),
                value: _has48HourDelay,
                activeColor: Colors.indigo,
                onChanged: (val) {
                  setState(() {
                    _has48HourDelay = val;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSliderTile({
    required String title,
    required String subtitle,
    required double value,
    required Color activeColor,
    required ValueChanged<double> onChanged,
  }) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
                Text(
                  '${value.round()}/10',
                  style: TextStyle(fontWeight: FontWeight.bold, color: activeColor),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            Slider(
              value: value,
              min: 1,
              max: 10,
              divisions: 9,
              activeColor: activeColor,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// PAGE 4: FLOATING ASSISTANT (Overlay Simulator & Utility Settings)
// ---------------------------------------------------------
class FloatingAssistantPage extends StatefulWidget {
  const FloatingAssistantPage({super.key});

  @override
  State<FloatingAssistantPage> createState() => _FloatingAssistantPageState();
}

class _FloatingAssistantPageState extends State<FloatingAssistantPage> {
  bool _isOverlayEnabled = true;
  bool _showFloatingBadge = true;
  String _simulatedProduct = '4K Gaming Monitor (\$320)';
  String _quickVerdict = 'Verdict: 17.2 Work Hours Required!';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Overlay Mode Simulator', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Notification / Permission Banner
              Card(
                color: Colors.indigo.shade900,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.widgets, color: Colors.amber),
                          SizedBox(width: 8),
                          Text(
                            'Display Over Other Apps',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Simulate an on-screen floating bubble that pops up over online shopping apps to calculate work-hour costs instantly.',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      const SizedBox(height: 12),
                      SwitchListTile(
                        title: const Text(
                          'Enable Floating Widget Banner',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        value: _isOverlayEnabled,
                        activeColor: Colors.amber,
                        contentPadding: EdgeInsets.zero,
                        onChanged: (val) {
                          setState(() {
                            _isOverlayEnabled = val;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'Live Overlay Preview (Interactive Test)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // Simulated Mobile Phone Screen Container
              Container(
                height: 280,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade400, width: 2),
                ),
                child: Stack(
                  children: [
                    // Fake Shopping Screen Content
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                child: Icon(Icons.shopping_cart, size: 40, color: Colors.grey),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _simulatedProduct,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Special Limited Time Offer - Free Delivery',
                              style: TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 44),
                              ),
                              child: const Text('Buy Now With 1-Click'),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Floating Widget Overlay Simulation
                    if (_isOverlayEnabled && _showFloatingBadge)
                      Positioned(
                        top: 20,
                        right: 16,
                        left: 16,
                        child: Material(
                          elevation: 8,
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.indigo,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            child: Row(
                              children: [
                                const CircleAvatar(
                                  radius: 14,
                                  backgroundColor: Colors.amber,
                                  child: Icon(Icons.bolt, size: 16, color: Colors.black),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    _quickVerdict,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _showFloatingBadge = false;
                                    });
                                  },
                                  child: const Icon(Icons.close, color: Colors.white70, size: 18),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              if (!_showFloatingBadge)
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _showFloatingBadge = true;
                    });
                  },
                  icon: const Icon(Icons.visibility),
                  label: const Text('Reset Floating Overlay Simulator'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}