import 'package:flutter/material.dart';

void main() {
  runApp(const ImpulseGuardApp());
}

class ImpulseGuardApp extends StatelessWidget {
  const ImpulseGuardApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ImpulseGuard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121218),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DecisionEngineTab(),
    CoolingArenaTab(),
    SubscriptionBleedTab(),
    OverlaySimulatorTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: _pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        backgroundColor: const Color(0xFF1E1E28),
        indicatorColor: Colors.deepPurpleAccent,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate, color: Colors.white),
            label: 'Check Buy',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield, color: Colors.white),
            label: 'Cooling Arena',
          ),
          NavigationDestination(
            icon: Icon(Icons.monetization_on_outlined),
            selectedIcon: Icon(Icons.monetization_on, color: Colors.white),
            label: 'Sub Bleed',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets, color: Colors.white),
            label: 'Float Dock',
          ),
        ],
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// TAB 1: DECISION ENGINE (REALITY CHECK)
/// ---------------------------------------------------------------------------
class DecisionEngineTab extends StatefulWidget {
  const DecisionEngineTab({Key? key}) : super(key: key);

  @override
  State<DecisionEngineTab> createState() => _DecisionEngineTabState();
}

class _DecisionEngineTabState extends State<DecisionEngineTab> {
  final _nameController = TextEditingController(text: 'Wireless Earbuds');
  final _priceController = TextEditingController(text: '85');
  final _hourlyWageController = TextEditingController(text: '20');
  final _expectedUsesController = TextEditingController(text: '50');

  double _workHoursNeeded = 4.25;
  double _costPerUse = 1.70;
  int _realityScore = 68; // 0 to 100
  String _verdict = 'THINK TWICE';
  Color _verdictColor = Colors.amber;

  void _calculate() {
    final double price = double.tryParse(_priceController.text) ?? 0;
    final double wage = double.tryParse(_hourlyWageController.text) ?? 1;
    final int uses = int.tryParse(_expectedUsesController.text) ?? 1;

    if (price <= 0 || wage <= 0 || uses <= 0) return;

    setState(() {
      _workHoursNeeded = price / wage;
      _costPerUse = price / uses;

      // Logic for reality score
      if (_costPerUse < 0.5 && _workHoursNeeded < 2) {
        _realityScore = 92;
        _verdict = 'SMART BUY';
        _verdictColor = Colors.green;
      } else if (_costPerUse < 2.0 && _workHoursNeeded < 8) {
        _realityScore = 65;
        _verdict = 'THINK TWICE';
        _verdictColor = Colors.amber;
      } else {
        _realityScore = 32;
        _verdict = 'HIGH IMPULSE RISK';
        _verdictColor = Colors.redAccent;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.flash_on, color: Colors.amber, size: 28),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Impulse Reality Check',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      softWrap: true,
                    ),
                    Text(
                      'Convert money to actual work hours',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                      softWrap: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Inputs Card
          Card(
            color: const Color(0xFF1E1E28),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Item / Deal Name',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.shopping_bag_outlined),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.attach_money),
                          ),
                          onChanged: (_) => _calculate(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _hourlyWageController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Hourly Wage (\$)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.schedule),
                          ),
                          onChanged: (_) => _calculate(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _expectedUsesController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Estimated Times You Will Use It',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.repeat),
                    ),
                    onChanged: (_) => _calculate(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Results Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _verdictColor.withOpacity(0.2),
                  const Color(0xFF1E1E28),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _verdictColor.withOpacity(0.5)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Verdict Score',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _verdictColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _verdict,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatColumn(
                      'Work Time',
                      '${_workHoursNeeded.toStringAsFixed(1)} hrs',
                      Icons.access_time_filled,
                      Colors.orangeAccent,
                    ),
                    Container(height: 35, width: 1, color: Colors.grey.withOpacity(0.3)),
                    _buildStatColumn(
                      'Cost / Use',
                      '\$${_costPerUse.toStringAsFixed(2)}',
                      Icons.monetization_on,
                      Colors.tealAccent,
                    ),
                    Container(height: 35, width: 1, color: Colors.grey.withOpacity(0.3)),
                    _buildStatColumn(
                      'Value Index',
                      '$_realityScore / 100',
                      Icons.stars,
                      Colors.purpleAccent,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            'Action Plan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Added "${_nameController.text}" to 48-Hour Delay Vault!'),
                      backgroundColor: Colors.teal,
                    ),
                  );
                },
                icon: const Icon(Icons.lock_clock),
                label: const Text('Add to 48H Delay Vault'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Purchase analysis saved to history log.'),
                    ),
                  );
                },
                icon: const Icon(Icons.bookmark_border),
                label: const Text('Save Log'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }
}

/// ---------------------------------------------------------------------------
/// TAB 2: IMPULSE COOLING ARENA (RETENTION & ENGAGEMENT BOOSTER)
/// ---------------------------------------------------------------------------
class CoolingArenaTab extends StatefulWidget {
  const CoolingArenaTab({Key? key}) : super(key: key);

  @override
  State<CoolingArenaTab> createState() => _CoolingArenaTabState();
}

class _CoolingArenaTabState extends State<CoolingArenaTab> {
  int _secondsLeft = 30;
  bool _isCooling = false;
  int _moneySavedTotal = 340;
  int _impulseDeterredCount = 8;
  int _selectedQuestionIndex = 0;

  final List<String> _reflectionPrompts = [
    'Will I care about this item in 3 weeks?',
    'Could this money go towards a long-term goal?',
    'Am I buying this because I am stressed or bored?',
    'Do I already own something that does the same job?',
  ];

  void _startCoolingSession() {
    setState(() {
      _isCooling = true;
      _secondsLeft = 30;
    });

    _runTimer();
  }

  void _runTimer() async {
    while (_secondsLeft > 0 && _isCooling && mounted) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      setState(() {
        _secondsLeft--;
      });
    }

    if (_secondsLeft == 0 && mounted) {
      setState(() {
        _isCooling = false;
        _moneySavedTotal += 45; // simulate saving average impulse
        _impulseDeterredCount += 1;
      });
      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E28),
        title: const Row(
          children: [
            Icon(Icons.emoji_events, color: Colors.amber),
            SizedBox(width: 8),
            Text('Impulse Defeated!', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: const Text(
          'Awesome job! You waited 30 seconds and avoided an impulsive buy. You saved an estimated \$45 today!',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Claim Reward Badge', style: TextStyle(color: Colors.tealAccent)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.indigo, Colors.deepPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Impulse Cooling Arena',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                        softWrap: true,
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Engage your brain for 30 seconds before checking out.',
                        style: TextStyle(fontSize: 12, color: Colors.white70),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.shield, size: 40, color: Colors.tealAccent),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Total Stats
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  'Money Saved',
                  '\$$moneySavedTotal',
                  Icons.savings,
                  Colors.greenAccent,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  'Buys Deterred',
                  '$_impulseDeterredCount items',
                  Icons.check_circle,
                  Colors.amberAccent,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Timer / Interactive Focus Zone
          Card(
            color: const Color(0xFF1E1E28),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Text(
                    'Cool-Down Mindfulness Timer',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 110,
                        height: 110,
                        child: CircularProgressIndicator(
                          value: _isCooling ? (30 - _secondsLeft) / 30 : 1.0,
                          strokeWidth: 8,
                          backgroundColor: Colors.grey.withOpacity(0.2),
                          color: _isCooling ? Colors.tealAccent : Colors.deepPurpleAccent,
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '$_secondsLeft',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const Text('sec', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isCooling ? Colors.redAccent : Colors.teal,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    onPressed: () {
                      if (_isCooling) {
                        setState(() {
                          _isCooling = false;
                        });
                      } else {
                        _startCoolingSession();
                      }
                    },
                    icon: Icon(_isCooling ? Icons.stop : Icons.play_arrow),
                    label: Text(_isCooling ? 'Cancel Session' : 'Start 30s Cooling Delay'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            'Reality Reflection Card',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          // Interactive Question Flip Card
          Card(
            color: const Color(0xFF252533),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    _reflectionPrompts[_selectedQuestionIndex],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.amberAccent,
                    ),
                    softWrap: true,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, size: 18, color: Colors.white),
                        onPressed: () {
                          setState(() {
                            _selectedQuestionIndex = (_selectedQuestionIndex - 1 + _reflectionPrompts.length) %
                                _reflectionPrompts.length;
                          });
                        },
                      ),
                      Text(
                        'Prompt ${_selectedQuestionIndex + 1} of ${_reflectionPrompts.length}',
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.white),
                        onPressed: () {
                          setState(() {
                            _selectedQuestionIndex = (_selectedQuestionIndex + 1) % _reflectionPrompts.length;
                          });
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
    );
  }

  Widget _buildSummaryCard(String title, String val, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E28),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white70),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  val,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  softWrap: true,
                ),
                Text(
                  title,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                  softWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// TAB 3: SUBSCRIPTION MICRO-BLEED ANALYZER
/// ---------------------------------------------------------------------------
class SubscriptionItem {
  String name;
  double monthlyCost;
  bool active;

  SubscriptionItem({required this.name, required this.monthlyCost, this.active = true});
}

class SubscriptionBleedTab extends StatefulWidget {
  const SubscriptionBleedTab({Key? key}) : super(key: key);

  @override
  State<SubscriptionBleedTab> createState() => _SubscriptionBleedTabState();
}

class _SubscriptionBleedTabState extends State<SubscriptionBleedTab> {
  final List<SubscriptionItem> _subs = [
    SubscriptionItem(name: 'Video Streaming Service', monthlyCost: 15.99),
    SubscriptionItem(name: 'Food Delivery Pass', monthlyCost: 9.99),
    SubscriptionItem(name: 'Cloud Storage 2TB', monthlyCost: 2.99),
    SubscriptionItem(name: 'Gaming Sub', monthlyCost: 14.99),
    SubscriptionItem(name: 'Fitness App', monthlyCost: 12.00),
  ];

  final _subNameController = TextEditingController();
  final _subCostController = TextEditingController();

  double get _totalMonthlyBleed {
    return _subs.where((s) => s.active).fold(0, (sum, item) => sum + item.monthlyCost);
  }

  double get _totalYearlyBleed => _totalMonthlyBleed * 12;

  void _addNewSub() {
    final String name = _subNameController.text.trim();
    final double cost = double.tryParse(_subCostController.text) ?? 0;

    if (name.isNotEmpty && cost > 0) {
      setState(() {
        _subs.add(SubscriptionItem(name: name, monthlyCost: cost));
      });
      _subNameController.clear();
      _subCostController.clear();
      Navigator.pop(context);
    }
  }

  void _showAddSubModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E28),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add Recurring Micro-Expense',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _subNameController,
              decoration: const InputDecoration(
                labelText: 'Service Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _subCostController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Monthly Cost (\$)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                minimumSize: const Size(double.infinity, 45),
              ),
              onPressed: _addNewSub,
              child: const Text('Track Subscription', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Subscription Micro-Bleed',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                      softWrap: true,
                    ),
                    Text(
                      'Uncover small monthly charges that add up',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                      softWrap: true,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: _showAddSubModal,
                icon: const Icon(Icons.add_circle, color: Colors.tealAccent, size: 32),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Total Bleed Display
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.redAccent.withOpacity(0.3), const Color(0xFF1E1E28)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.redAccent.withOpacity(0.4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Monthly Drain', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Text(
                      '\$${_totalMonthlyBleed.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.redAccent),
                    ),
                  ],
                ),
                Container(height: 40, width: 1, color: Colors.white70),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Yearly Accumulation', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Text(
                      '\$${_totalYearlyBleed.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orangeAccent),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            'Active Tracked Items',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _subs.length,
            itemBuilder: (ctx, idx) {
              final item = _subs[idx];
              return Card(
                color: const Color(0xFF1E1E28),
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: item.active ? Colors.deepPurple : Colors.grey,
                    child: Icon(
                      item.active ? Icons.monetization_on : Icons.block,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    item.name,
                    style: TextStyle(
                      color: item.active ? Colors.white : Colors.grey,
                      decoration: item.active ? TextDecoration.none : TextDecoration.lineThrough,
                    ),
                  ),
                  subtitle: Text(
                    '\$${item.monthlyCost.toStringAsFixed(2)} / month',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Switch(
                        value: item.active,
                        activeColor: Colors.tealAccent,
                        onChanged: (val) {
                          setState(() {
                            item.active = val;
                          });
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.grey, size: 20),
                        onPressed: () {
                          setState(() {
                            _subs.removeAt(idx);
                          });
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// TAB 4: FLOATING AMBIENT DOCK / NOTIFICATION SIMULATOR
/// ---------------------------------------------------------------------------
class OverlaySimulatorTab extends StatefulWidget {
  const OverlaySimulatorTab({Key? key}) : super(key: key);

  @override
  State<OverlaySimulatorTab> createState() => _OverlaySimulatorTabState();
}

class _OverlaySimulatorTabState extends State<OverlaySimulatorTab> {
  bool _dockEnabled = true;
  bool _autoDetectShoppingApps = true;
  double _dailyLimit = 50.0;
  double _spentToday = 18.50;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating Smart Dock Overlay',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            softWrap: true,
          ),
          const Text(
            'Persistent subtle budget shield over shopping apps',
            style: TextStyle(fontSize: 12, color: Colors.grey),
            softWrap: true,
          ),
          const SizedBox(height: 20),

          // Live Overlay Visual Preview
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF181824),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.deepPurpleAccent.withOpacity(0.6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.visibility, color: Colors.tealAccent, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Live Floating Preview (Simulated)',
                      style: TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Simulated Float Widget
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A3C),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(color: Colors.white70),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.deepPurpleAccent,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.shield, color: Colors.white, size: 16),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'ImpulseGuard Active',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            Text(
                              'Spent Today: \$${_spentToday.toStringAsFixed(2)} / \$${_dailyLimit.toStringAsFixed(0)}',
                              style: const TextStyle(fontSize: 10, color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Check Item',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Controls
          Card(
            color: const Color(0xFF1E1E28),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Enable Floating Dock', style: TextStyle(color: Colors.white)),
                    subtitle: const Text('Show floating icon while browsing mobile apps', style: TextStyle(fontSize: 12)),
                    value: _dockEnabled,
                    activeColor: Colors.tealAccent,
                    onChanged: (val) {
                      setState(() {
                        _dockEnabled = val;
                      });
                    },
                  ),
                  const Divider(color: Colors.white70),
                  SwitchListTile(
                    title: const Text('Auto-Detect Shopping Apps', style: TextStyle(color: Colors.white)),
                    subtitle: const Text('Triggers reality check on checkout screens', style: TextStyle(fontSize: 12)),
                    value: _autoDetectShoppingApps,
                    activeColor: Colors.tealAccent,
                    onChanged: (val) {
                      setState(() {
                        _autoDetectShoppingApps = val;
                      });
                    },
                  ),
                  const Divider(color: Colors.white70),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Daily Micro-Budget Cap', style: TextStyle(color: Colors.white)),
                            Text(
                              '\$${_dailyLimit.toStringAsFixed(0)}',
                              style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Slider(
                          value: _dailyLimit,
                          min: 10,
                          max: 300,
                          divisions: 29,
                          activeColor: Colors.deepPurpleAccent,
                          onChanged: (val) {
                            setState(() {
                              _dailyLimit = val;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurpleAccent,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Floating Dock permissions simulated & active!'),
                  backgroundColor: Colors.indigo,
                ),
              );
            },
            icon: const Icon(Icons.layers),
            label: const Text('Request Overlay Permission & Test Dock'),
          ),
        ],
      ),
    );
  }
}