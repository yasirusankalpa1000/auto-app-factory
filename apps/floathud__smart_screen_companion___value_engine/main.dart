import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const FloatHudApp());
}

class FloatHudApp extends StatelessWidget {
  const FloatHudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatHUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.indigo,
          secondary: Colors.tealAccent,
          surface: Color(0xFF1E293B),
        ),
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

class _MainHomeScreenState extends State<MainHomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;

  // Impulse Calculator state
  final TextEditingController _itemNameController = TextEditingController(text: 'Wireless Headphones');
  final TextEditingController _itemPriceController = TextEditingController(text: '120');
  final TextEditingController _hourlyWageController = TextEditingController(text: '20');

  // Stash Vault State
  final List<Map<String, String>> _stashedNotes = [
    {'title': 'WiFi Password (Office)', 'content': 'TechGuest@2025!', 'expiry': '23h remaining'},
    {'title': 'Parking Slot ID', 'content': 'Level B2 - Slot 419', 'expiry': '4h remaining'},
    {'title': 'Discount Code', 'content': 'SAVE50NOW', 'expiry': '12h remaining'},
  ];

  // Decision Wheel State
  late AnimationController _wheelController;
  final List<String> _decisionOptions = ['Buy Now', 'Wait 24 Hours', 'Skip It', 'Find Used', 'Rent/Borrow'];
  int _selectedOptionIndex = 0;
  bool _isSpinning = false;

  // Bill Splitter State
  double _billAmount = 85.0;
  int _peopleCount = 3;
  double _tipPercentage = 15.0;

  // Draggable Bubble Position inside simulator
  Offset _bubblePos = const Offset(150, 180);

  @override
  void initState() {
    super.initState();
    _wheelController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void dispose() {
    _itemNameController.dispose();
    _itemPriceController.dispose();
    _hourlyWageController.dispose();
    _wheelController.dispose();
    super.dispose();
  }

  void _spinWheel() {
    if (_isSpinning) return;
    setState(() {
      _isSpinning = true;
    });
    _wheelController.forward(from: 0.0).then((_) {
      final random = Random();
      setState(() {
        _selectedOptionIndex = random.nextInt(_decisionOptions.length);
        _isSpinning = false;
      });
    });
  }

  void _addNewStashItem(String title, String content) {
    if (title.trim().isEmpty || content.trim().isEmpty) return;
    setState(() {
      _stashedNotes.insert(0, {
        'title': title,
        'content': content,
        'expiry': '24h remaining',
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Row(
          children: const [
            Icon(Icons.widgets, color: Colors.tealAccent),
            SizedBox(width: 8),
            Text(
              'FloatHUD',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info, color: Colors.white70),
            onPressed: () => _showAppInfoDialog(context),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildHudTab(),
          _buildValueEngineTab(),
          _buildDecisionWheelTab(),
          _buildQuickStashTab(),
          _buildBillSplitterTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.touch_app),
            label: 'HUD Demo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'True Value',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.casino),
            label: 'Decide',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.paste),
            label: 'Quick Stash',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call_split),
            label: 'Splitter',
          ),
        ],
      ),
    );
  }

  // --- TAB 1: FLOATING HUD SIMULATOR ---
  Widget _buildHudTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Smart Overlay HUD Simulator', 'Interactive floating quick-tool test arena.'),
            const SizedBox(height: 12),
            Container(
              height: 320,
              decoration: BoxDecoration(
                color: const Color(0xFF020617),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.indigo.withOpacity(0.5), width: 2),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.phone_android, size: 48, color: Colors.white70),
                          SizedBox(height: 8),
                          Text(
                            'Simulated Screen Surface\nDrag the floating bubble around below!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: _bubblePos.dx,
                    top: _bubblePos.dy,
                    child: GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          _bubblePos += details.delta;
                        });
                      },
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Floating HUD Triggered! Quick Tools Ready.'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.indigo,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.tealAccent.withOpacity(0.4),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.widgets, color: Colors.white, size: 28),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.security, color: Colors.amber, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'System Permission Status',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Display Over Other Apps: Enabled (Simulated)',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.play_arrow, size: 16),
                          label: const Text('Start Floating Engine'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.settings, size: 16),
                          label: const Text('Bubble Settings'),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 2: TRUE VALUE & IMPULSE ENGINE ---
  Widget _buildValueEngineTab() {
    final price = double.tryParse(_itemPriceController.text) ?? 0.0;
    final hourlyWage = double.tryParse(_hourlyWageController.text) ?? 1.0;
    final hoursNeeded = (price / (hourlyWage > 0 ? hourlyWage : 1.0)).toStringAsFixed(1);
    final coffeeCups = (price / 4.50).toStringAsFixed(0);
    final investment5Yr = (price * 1.403).toStringAsFixed(2);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Impulse Buy & Value Engine', 'Calculate what a purchase ACTUALLY costs in life hours.'),
            const SizedBox(height: 16),
            TextField(
              controller: _itemNameController,
              decoration: const InputDecoration(
                labelText: 'Item Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.shopping_bag, color: Colors.tealAccent),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemPriceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Price (\$)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money, color: Colors.amber),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _hourlyWageController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Your Wage/Hr (\$)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.schedule, color: Colors.blue),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  FittedBox(
                    child: Text(
                      'True Cost Breakdown for "${_itemNameController.text.isEmpty ? "Item" : _itemNameController.text}"',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildMetricRow(Icons.access_time_filled, 'Work Hours Required', '$hoursNeeded Hours', Colors.amber),
                  const Divider(color: Colors.white70),
                  _buildMetricRow(Icons.local_cafe, 'Equivalent Coffee Cups', '$coffeeCups Cups (\$4.50 ea)', Colors.orangeAccent),
                  const Divider(color: Colors.white70),
                  _buildMetricRow(Icons.trending_up, '5-Year Invested Value', '\$$investment5Yr (@ 7%/yr)', Colors.greenAccent),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: price > 100 ? Colors.red.withOpacity(0.2) : Colors.green.withOpacity(0.2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Icon(
                      price > 100 ? Icons.warning_amber : Icons.check_circle,
                      color: price > 100 ? Colors.redAccent : Colors.greenAccent,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        price > 100
                            ? 'High Impulse Warning: Consider waiting 48 hours before buying!'
                            : 'Reasonable Purchase: Fits within average quick decision limits.',
                        style: const TextStyle(fontSize: 13, color: Colors.white),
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

  // --- TAB 3: MICRO-DECISION WHEEL ---
  Widget _buildDecisionWheelTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Micro-Decision Matrix', 'Eliminate daily choice paralysis in seconds.'),
            const SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  RotationTransition(
                    turns: Tween(begin: 0.0, end: 5.0).animate(
                      CurvedAnimation(parent: _wheelController, curve: Curves.decelerate),
                    ),
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: SweepGradient(
                          colors: const [
                            Colors.indigo,
                            Colors.teal,
                            Colors.amber,
                            Colors.purple,
                            Colors.indigo,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.indigo.withOpacity(0.5),
                            blurRadius: 16,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: const BoxDecoration(
                            color: Color(0xFF0F172A),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                _isSpinning ? 'Deciding...' : _decisionOptions[_selectedOptionIndex],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.tealAccent,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _isSpinning ? null : _spinWheel,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    icon: const Icon(Icons.refresh, color: Colors.black),
                    label: const Text(
                      'SPIN DECISION WHEEL',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Current Decision Pool:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white70),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _decisionOptions
                  .map((opt) => Chip(
                        backgroundColor: const Color(0xFF1E293B),
                        label: Text(opt, style: const TextStyle(color: Colors.white)),
                        side: const BorderSide(color: Colors.white70),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 4: QUICK STASH VAULT ---
  Widget _buildQuickStashTab() {
    final titleCtrl = TextEditingController();
    final contentCtrl = TextEditingController();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Quick Stash Snippet Vault', 'Temporary high-priority notes that auto-expire.'),
            const SizedBox(height: 16),
            Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    TextField(
                      controller: titleCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Label (e.g. WiFi, Gate Code)',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: contentCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Snippet Content / Link',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _addNewStashItem(titleCtrl.text, contentCtrl.text);
                          titleCtrl.clear();
                          contentCtrl.clear();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('Add Temp Snippet'),
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _stashedNotes.length,
              itemBuilder: (context, index) {
                final note = _stashedNotes[index];
                return Card(
                  color: const Color(0xFF1E293B),
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const Icon(Icons.bookmark, color: Colors.tealAccent),
                    title: Text(
                      note['title'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          note['content'] ?? '',
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          note['expiry'] ?? '',
                          style: const TextStyle(color: Colors.amber, fontSize: 11),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.content_copy, color: Colors.white70, size: 20),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Copied "${note['title']}" to clipboard!')),
                        );
                      },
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

  // --- TAB 5: SMART BILL SPLITTER ---
  Widget _buildBillSplitterTab() {
    final tipAmount = _billAmount * (_tipPercentage / 100);
    final totalBill = _billAmount + tipAmount;
    final perPerson = totalBill / (_peopleCount > 0 ? _peopleCount : 1);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Visual Bill & Tip Splitter', 'Instant micro-calculations for group expenses.'),
            const SizedBox(height: 16),
            Card(
              color: const Color(0xFF1E293B),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text('Total Per Person', style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text('Base: \$${_billAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white70)),
                        Text('Tip: \$${tipAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white70)),
                        Text('Total: \$${totalBill.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Bill Amount: \$${_billAmount.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            Slider(
              value: _billAmount,
              min: 5,
              max: 500,
              divisions: 99,
              activeColor: Colors.indigo,
              onChanged: (val) => setState(() => _billAmount = val),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Split Between:', style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    IconButton(
                      onPressed: _peopleCount > 1 ? () => setState(() => _peopleCount--) : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$_peopleCount People', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    IconButton(
                      onPressed: () => setState(() => _peopleCount++),
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Select Tip Percentage:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [0.0, 10.0, 15.0, 20.0].map((tip) {
                final isSelected = _tipPercentage == tip;
                return ChoiceChip(
                  label: Text('${tip.toInt()}%'),
                  selected: isSelected,
                  selectedColor: Colors.tealAccent,
                  labelStyle: TextStyle(color: isSelected ? Colors.black : Colors.white),
                  onSelected: (selected) {
                    if (selected) setState(() => _tipPercentage = tip);
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // Helper UI Helpers
  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 13, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildMetricRow(IconData icon, String label, String value, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
          ),
        ],
      ),
    );
  }

  void _showAppInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('About FloatHUD'),
        content: const Text(
          'FloatHUD is your essential daily decision and utility companion. Designed to reduce screen friction, evaluate true purchase costs, and resolve micro-decisions.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close', style: TextStyle(color: Colors.tealAccent)),
          ),
        ],
      ),
    );
  }
}