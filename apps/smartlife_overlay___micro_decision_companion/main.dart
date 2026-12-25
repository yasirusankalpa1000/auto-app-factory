import 'package:flutter/material.dart';

void main() {
  runApp(const SmartLifeApp());
}

class SmartLifeApp extends StatelessWidget {
  const SmartLifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartLife Companion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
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
  bool _isFloatingOverlayActive = true;
  bool _notificationsEnabled = true;
  int _blockedImpulseCount = 4;
  double _totalSavedAmount = 142.50;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
  }

  void _incrementSaved(double amount) {
    setState(() {
      _totalSavedAmount += amount;
      _blockedImpulseCount += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ImpulseShieldPage(onSaved: _incrementSaved),
      const UnitPricePage(),
      const DecisionMatrixPage(),
      FloatingSettingsPage(
        isOverlayActive: _isFloatingOverlayActive,
        notificationsActive: _notificationsEnabled,
        blockedCount: _blockedImpulseCount,
        totalSaved: _totalSavedAmount,
        onOverlayToggle: (val) {
          setState(() {
            _isFloatingOverlayActive = val;
          });
        },
        onNotifToggle: (val) {
          setState(() {
            _notificationsEnabled = val;
          });
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.shield, color: Colors.teal),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'SmartLife Companion',
                style: const TextStyle(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.monetization_on, color: Colors.teal, size: 18),
                const SizedBox(width: 4),
                Text(
                  '\$${_totalSavedAmount.toStringAsFixed(0)} Saved',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          pages[_currentIndex],
          if (_isFloatingOverlayActive)
            Positioned(
              right: 16,
              bottom: 80,
              child: FloatingAssistWidget(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Floating Assist active: Ready for screen analysis!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Impulse Shield',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Unit Inspector',
          ),
          NavigationDestination(
            icon: Icon(Icons.psychology_outlined),
            selectedIcon: Icon(Icons.psychology),
            label: 'Decision Wheel',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets),
            label: 'HUD & Assist',
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 1: IMPULSE SHIELD & LIFE-HOURS CONVERTER
// -----------------------------------------------------------------------------
class ImpulseShieldPage extends StatefulWidget {
  final Function(double) onSaved;
  const ImpulseShieldPage({super.key, required this.onSaved});

  @override
  State<ImpulseShieldPage> createState() => _ImpulseShieldPageState();
}

class _ImpulseShieldPageState extends State<ImpulseShieldPage> {
  final _itemController = TextEditingController(text: 'Wireless Headphones');
  final _priceController = TextEditingController(text: '75.00');
  final _wageController = TextEditingController(text: '15.00');

  double _workHours = 5.0;
  double _futureValue = 105.18;
  bool _inCooldown = false;
  int _cooldownSeconds = 10;

  void _calculate() {
    final price = double.tryParse(_priceController.text) ?? 0.0;
    final wage = double.tryParse(_wageController.text) ?? 1.0;

    setState(() {
      _workHours = wage > 0 ? (price / wage) : 0.0;
      // 5 years at 7% annual return compound formula
      _futureValue = price * 1.40255;
    });
  }

  void _startCooldown() {
    setState(() {
      _inCooldown = true;
      _cooldownSeconds = 10;
    });

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        _cooldownSeconds--;
      });
      if (_cooldownSeconds <= 0) {
        setState(() {
          _inCooldown = false;
        });
        return false;
      }
      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.timer_outlined, color: Colors.amber),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Impulse Buy Friction Shield',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Before buying, calculate how many hours of work this item costs you and what it would grow into if invested.',
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _itemController,
                      decoration: const InputDecoration(
                        labelText: 'Item Description',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.label),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _priceController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => _calculate(),
                            decoration: const InputDecoration(
                              labelText: 'Price (\$)',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.attach_money),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _wageController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => _calculate(),
                            decoration: const InputDecoration(
                              labelText: 'Hourly Wage (\$)',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.work),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: Colors.teal.withOpacity(0.08),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              const Text(
                                'Life-Hours Worked',
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                              const SizedBox(height: 4),
                              FittedBox(
                                child: Text(
                                  '${_workHours.toStringAsFixed(1)} Hours',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(height: 40, width: 1, color: Colors.grey.withOpacity(0.3)),
                        Expanded(
                          child: Column(
                            children: [
                              const Text(
                                '5-Year Invested Value',
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                              const SizedBox(height: 4),
                              FittedBox(
                                child: Text(
                                  '\$${_futureValue.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepPurple,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Enforce Cooldown Period',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Lock this purchase decision for a cooling-off session before committing.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    if (_inCooldown)
                      Column(
                        children: [
                          CircularProgressIndicator(value: _cooldownSeconds / 10.0),
                          const SizedBox(height: 8),
                          Text(
                            'Cooling Down: $_cooldownSeconds sec',
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
                          ),
                        ],
                      )
                    else
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        alignment: WrapAlignment.center,
                        children: [
                          ElevatedButton.icon(
                            onPressed: _startCooldown,
                            icon: const Icon(Icons.lock_clock),
                            label: const Text('Start 10s Friction Lock'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () {
                              final price = double.tryParse(_priceController.text) ?? 0.0;
                              widget.onSaved(price);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Awesome! Saved \$${price.toStringAsFixed(2)} to your total balance!'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            icon: const Icon(Icons.check_circle, color: Colors.green),
                            label: const Text('I Decided Not To Buy!'),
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

// -----------------------------------------------------------------------------
// TAB 2: SNEAKY UNIT-PRICE INSPECTOR
// -----------------------------------------------------------------------------
class UnitPricePage extends StatefulWidget {
  const UnitPricePage({super.key});

  @override
  State<UnitPricePage> createState() => _UnitPricePageState();
}

class _UnitPricePageState extends State<UnitPricePage> {
  final _p1Price = TextEditingController(text: '4.50');
  final _p1Qty = TextEditingController(text: '300');
  final _p2Price = TextEditingController(text: '7.20');
  final _p2Qty = TextEditingController(text: '500');

  String _winnerResult = '';
  double _savingsPercent = 0.0;

  @override
  void initState() {
    super.initState();
    _compare();
  }

  void _compare() {
    final price1 = double.tryParse(_p1Price.text) ?? 0.0;
    final qty1 = double.tryParse(_p1Qty.text) ?? 1.0;
    final price2 = double.tryParse(_p2Price.text) ?? 0.0;
    final qty2 = double.tryParse(_p2Qty.text) ?? 1.0;

    if (qty1 <= 0 || qty2 <= 0) return;

    final unit1 = price1 / qty1;
    final unit2 = price2 / qty2;

    setState(() {
      if (unit1 < unit2) {
        final diff = ((unit2 - unit1) / unit2) * 100;
        _savingsPercent = diff;
        _winnerResult = 'Option A is ${_savingsPercent.toStringAsFixed(1)}% CHEAPER per unit!';
      } else if (unit2 < unit1) {
        final diff = ((unit1 - unit2) / unit1) * 100;
        _savingsPercent = diff;
        _winnerResult = 'Option B is ${_savingsPercent.toStringAsFixed(1)}% CHEAPER per unit!';
      } else {
        _savingsPercent = 0.0;
        _winnerResult = 'Both options cost the exact same per unit!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sneaky Unit-Price Inspector',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Never get fooled by deceptive packaging again. Compare true cost per unit.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          const Text('Option A', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _p1Price,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => _compare(),
                            decoration: const InputDecoration(
                              labelText: 'Price (\$)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _p1Qty,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => _compare(),
                            decoration: const InputDecoration(
                              labelText: 'Size (g/ml)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          const Text('Option B', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _p2Price,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => _compare(),
                            decoration: const InputDecoration(
                              labelText: 'Price (\$)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _p2Qty,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => _compare(),
                            decoration: const InputDecoration(
                              labelText: 'Size (g/ml)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Card(
              color: Colors.green.withOpacity(0.12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.verified, color: Colors.green, size: 36),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _winnerResult,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                        softWrap: true,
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

// -----------------------------------------------------------------------------
// TAB 3: MICRO-DECISION DILEMMA ENGINE
// -----------------------------------------------------------------------------
class DecisionMatrixPage extends StatefulWidget {
  const DecisionMatrixPage({super.key});

  @override
  State<DecisionMatrixPage> createState() => _DecisionMatrixPageState();
}

class _DecisionMatrixPageState extends State<DecisionMatrixPage> {
  final List<String> _options = ['Cook Leftover Rice', 'Order Light Salad', 'Quick Pasta', 'Smoothie Bowl'];
  final _newOptionController = TextEditingController();
  String _selectedDecision = 'Press Spin to Resolve!';
  bool _isSpinning = false;

  void _addOption() {
    if (_newOptionController.text.trim().isNotEmpty) {
      setState(() {
        _options.add(_newOptionController.text.trim());
        _newOptionController.clear();
      });
    }
  }

  void _spinDecision() async {
    if (_options.isEmpty) return;
    setState(() {
      _isSpinning = true;
    });

    for (int i = 0; i < 8; i++) {
      await Future.delayed(const Duration(milliseconds: 120));
      if (!mounted) return;
      setState(() {
        _selectedDecision = _options[i % _options.length];
      });
    }

    setState(() {
      _isSpinning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily Micro-Decision Resolver',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Stuck on what to eat, wear, or do next? Stop wasting willpower on micro-choices.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Card(
              color: Colors.deepPurple.withOpacity(0.1),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                child: Center(
                  child: Column(
                    children: [
                      const Icon(Icons.psychology, size: 48, color: Colors.deepPurple),
                      const SizedBox(height: 12),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          _selectedDecision,
                          key: ValueKey<String>(_selectedDecision),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _isSpinning ? null : _spinDecision,
                        icon: const Icon(Icons.autorenew),
                        label: Text(_isSpinning ? 'Resolving...' : 'Spin Decision Wheel'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newOptionController,
                    decoration: const InputDecoration(
                      labelText: 'Add Choice Option',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _addOption,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _options
                  .map(
                    (opt) => Chip(
                      label: Text(opt),
                      onDeleted: () {
                        setState(() {
                          _options.remove(opt);
                        });
                      },
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 4: FLOATING HUD CONTROLLER & PERMISSIONS
// -----------------------------------------------------------------------------
class FloatingSettingsPage extends StatelessWidget {
  final bool isOverlayActive;
  final bool notificationsActive;
  final int blockedCount;
  final double totalSaved;
  final ValueChanged<bool> onOverlayToggle;
  final ValueChanged<bool> onNotifToggle;

  const FloatingSettingsPage({
    super.key,
    required this.isOverlayActive,
    required this.notificationsActive,
    required this.blockedCount,
    required this.totalSaved,
    required this.onOverlayToggle,
    required this.onNotifToggle,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Floating Assist HUD Hub',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Manage instant floating access controls and notification alerts.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: const Icon(Icons.layers, color: Colors.teal),
                    title: const Text('Floating Overlay Assistant'),
                    subtitle: const Text('Display quick assist trigger on screen'),
                    value: isOverlayActive,
                    onChanged: onOverlayToggle,
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.notifications_active, color: Colors.amber),
                    title: const Text('Micro-Decision Nudges'),
                    subtitle: const Text('Receive gentle alerts before checkout screens'),
                    value: notificationsActive,
                    onChanged: onNotifToggle,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: Colors.blueGrey.withOpacity(0.08),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Companion Stats',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              '$blockedCount',
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal),
                            ),
                            const Text('Impulses Shielded', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '\$${totalSaved.toStringAsFixed(0)}',
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
                            ),
                            const Text('Total Money Retained', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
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

// -----------------------------------------------------------------------------
// INTERACTIVE FLOATING WIDGET VISUALIZER
// -----------------------------------------------------------------------------
class FloatingAssistWidget extends StatelessWidget {
  final VoidCallback onTap;
  const FloatingAssistWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.teal,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(
          Icons.bolt,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}