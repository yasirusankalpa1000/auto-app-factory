import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const OmniBubbleApp());
}

class OmniBubbleApp extends StatelessWidget {
  const OmniBubbleApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniBubble',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.grey,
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

  // Floating Bubble Position
  double _bubbleX = 20.0;
  double _bubbleY = 120.0;
  bool _showFloatingMenu = false;

  // Global Mock Saved Money Counter for monetization engagement gauge
  double _totalSavedImpulse = 185.00;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    final List<Widget> pages = [
      ImpulseGuardTab(
        onMoneySaved: (amount) {
          setState(() {
            _totalSavedImpulse += amount;
          });
        },
      ),
      const DecisionWheelTab(),
      const SplitBillTab(),
      const QuickScratchpadTab(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 2,
        title: Row(
          children: [
            const Icon(Icons.widgets, color: Colors.amber),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'OmniBubble Utility',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on, color: Colors.green, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    'Saved: \$${_totalSavedImpulse.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          // Main Active Page View
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: pages,
            ),
          ),

          // Floating Assistant Menu Overlay
          if (_showFloatingMenu)
            Positioned(
              left: min(_bubbleX, screenSize.width - 240),
              top: min(_bubbleY + 60, screenSize.height - 280),
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(16),
                color: Colors.indigo,
                child: Container(
                  width: 220,
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Quick Floating Dock',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _showFloatingMenu = false;
                              });
                            },
                            child: const Icon(Icons.close, color: Colors.white, size: 18),
                          ),
                        ],
                      ),
                      const Divider(color: Colors.white),
                      _buildMenuTile(
                        icon: Icons.shield,
                        title: 'Impulse Guard',
                        onTap: () {
                          setState(() {
                            _currentIndex = 0;
                            _showFloatingMenu = false;
                          });
                        },
                      ),
                      _buildMenuTile(
                        icon: Icons.casino,
                        title: 'Decision Spinner',
                        onTap: () {
                          setState(() {
                            _currentIndex = 1;
                            _showFloatingMenu = false;
                          });
                        },
                      ),
                      _buildMenuTile(
                        icon: Icons.calculate,
                        title: 'Split Bill Calculator',
                        onTap: () {
                          setState(() {
                            _currentIndex = 2;
                            _showFloatingMenu = false;
                          });
                        },
                      ),
                      _buildMenuTile(
                        icon: Icons.note_alt,
                        title: 'Sticky Scratchpad',
                        onTap: () {
                          setState(() {
                            _currentIndex = 3;
                            _showFloatingMenu = false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Draggable Floating Bubble Widget (Simulated System Overlay)
          Positioned(
            left: _bubbleX,
            top: _bubbleY,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _bubbleX += details.delta.dx;
                  _bubbleY += details.delta.dy;
                  // Constrain inside bounds
                  _bubbleX = _bubbleX.clamp(0.0, screenSize.width - 60);
                  _bubbleY = _bubbleY.clamp(0.0, screenSize.height - 140);
                });
              },
              onTap: () {
                setState(() {
                  _showFloatingMenu = !_showFloatingMenu;
                });
              },
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.amber,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black,
                      blurRadius: 8,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.touch_app,
                    color: Colors.black,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Work-Cost',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.casino),
            label: 'Decision',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Split Bill',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.note_alt),
            label: 'Scratchpad',
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.amber, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TAB 1: IMPULSE GUARD (WORK-TIME PRICE CONVERTER)
// ==========================================
class ImpulseGuardTab extends StatefulWidget {
  final Function(double) onMoneySaved;
  const ImpulseGuardTab({Key? key, required onMoneySaved})
      : onMoneySaved = onMoneySaved,
        super(key: key);

  @override
  State<ImpulseGuardTab> createState() => _ImpulseGuardTabState();
}

class _ImpulseGuardTabState extends State<ImpulseGuardTab> {
  final TextEditingController _salaryController = TextEditingController(text: '3200');
  final TextEditingController _itemPriceController = TextEditingController(text: '120');
  final TextEditingController _itemNameController = TextEditingController(text: 'Designer Sneakers');

  bool _isMonthly = true;
  double _workHoursNeeded = 0;
  double _workDaysNeeded = 0;
  String _ratingText = '';
  Color _ratingColor = Colors.green;

  @override
  void initState() {
    super.initState();
    _calculateWorkTime();
  }

  void _calculateWorkTime() {
    final income = double.tryParse(_salaryController.text) ?? 0;
    final price = double.tryParse(_itemPriceController.text) ?? 0;

    if (income <= 0 || price <= 0) {
      setState(() {
        _workHoursNeeded = 0;
        _workDaysNeeded = 0;
        _ratingText = 'Enter valid amounts';
        _ratingColor = Colors.grey;
      });
      return;
    }

    // Hourly rate calculation
    double hourlyRate = _isMonthly ? (income / 160.0) : income; // 160 hours per month
    double hours = price / hourlyRate;
    double days = hours / 8.0; // 8-hour workday

    String rating;
    Color color;

    if (hours < 2) {
      rating = 'Low Impact - Micro Purchase';
      color = Colors.green;
    } else if (hours < 8) {
      rating = 'Moderate Impact - Think 24 Hours!';
      color = Colors.orange;
    } else if (hours < 40) {
      rating = 'High Impulse Hazard! Requires ${days.toStringAsFixed(1)} Full Workdays!';
      color = Colors.red;
    } else {
      rating = 'Extreme Work Sacrifice! Is this item worth weeks of life?';
      color = Colors.purple;
    }

    setState(() {
      _workHoursNeeded = hours;
      _workDaysNeeded = days;
      _ratingText = rating;
      _ratingColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Card Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Icon(Icons.shield, color: Colors.amber, size: 36),
                  const SizedBox(height: 6),
                  const Text(
                    'Work-Time Impulse Guard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Converts item prices into hours of your labor so you stop impulse spending!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Income Input Section
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Your Income Rate',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        Row(
                          children: [
                            Text(
                              _isMonthly ? 'Monthly (\$/mo)' : 'Hourly (\$/hr)',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                            Switch(
                              value: _isMonthly,
                              onChanged: (val) {
                                setState(() {
                                  _isMonthly = val;
                                  _calculateWorkTime();
                                });
                              },
                              activeColor: Colors.indigo,
                            ),
                          ],
                        ),
                      ],
                    ),
                    TextField(
                      controller: _salaryController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Income Amount (\$)',
                        prefixIcon: Icon(Icons.monetization_on),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => _calculateWorkTime(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Item Input Section
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Target Item Details',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _itemNameController,
                      decoration: const InputDecoration(
                        labelText: 'Item Name (e.g., New Phone, Shoes)',
                        prefixIcon: Icon(Icons.shopping_bag),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _itemPriceController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Item Cost (\$) ',
                        prefixIcon: Icon(Icons.tag),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => _calculateWorkTime(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Result Display Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _ratingColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    'To buy "${_itemNameController.text.isEmpty ? "this item" : _itemNameController.text}" you must work:',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    child: Text(
                      '${_workHoursNeeded.toStringAsFixed(1)} Labor Hours',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '≈ ${_workDaysNeeded.toStringAsFixed(1)} Working Days of your life',
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _ratingText,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _ratingColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    icon: const Icon(Icons.check_circle),
                    label: const FittedBox(
                      child: Text('Resisted & Saved!'),
                    ),
                    onPressed: () {
                      final itemPrice = double.tryParse(_itemPriceController.text) ?? 0;
                      if (itemPrice > 0) {
                        widget.onMoneySaved(itemPrice);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Awesome! You saved \$${itemPrice.toStringAsFixed(0)} by skipping impulse purchase!',
                            ),
                            backgroundColor: Colors.teal,
                          ),
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    icon: const Icon(Icons.schedule),
                    label: const FittedBox(
                      child: Text('Wait 24H Rule'),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('24-Hour Cooling Off Timer set! Check back tomorrow.'),
                          backgroundColor: Colors.indigo,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TAB 2: DAILY DECISION WHEEL / ROULETTE
// ==========================================
class DecisionWheelTab extends StatefulWidget {
  const DecisionWheelTab({Key? key}) : super(key: key);

  @override
  State<DecisionWheelTab> createState() => _DecisionWheelTabState();
}

class _DecisionWheelTabState extends State<DecisionWheelTab> {
  final List<String> _options = [
    'Cook at Home 🍳',
    'Order Takeout 🍕',
    'Go for a Walk 🚶',
    'Study/Work 📚',
    'Power Nap 💤',
    'Clean Room 🧹'
  ];

  final TextEditingController _newOptionController = TextEditingController();
  String _selectedResult = 'Tap Spin to Decide!';
  bool _isSpinning = false;

  void _spinWheel() {
    if (_options.isEmpty) return;
    setState(() {
      _isSpinning = true;
      _selectedResult = 'Spinning options...';
    });

    Future.delayed(const Duration(milliseconds: 700), () {
      final random = Random();
      final chosen = _options[random.nextInt(_options.length)];
      if (mounted) {
        setState(() {
          _selectedResult = chosen;
          _isSpinning = false;
        });
      }
    });
  }

  void _addOption() {
    if (_newOptionController.text.trim().isNotEmpty) {
      setState(() {
        _options.add(_newOptionController.text.trim());
        _newOptionController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: const [
                  Icon(Icons.casino, color: Colors.amber, size: 36),
                  SizedBox(height: 6),
                  Text(
                    'Daily Decision Roulette',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Eliminate micro-indecision! Let the wheel choose your next action.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Spin Display Card
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.purple, width: 2),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: _isSpinning
                      ? const CircularProgressIndicator(color: Colors.purple)
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'YOUR DECISION:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _selectedResult,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.purple,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Spin Action Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.refresh),
              label: const Text(
                'SPIN WHEEL NOW',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              onPressed: _isSpinning ? null : _spinWheel,
            ),
            const SizedBox(height: 20),

            // Manage Options Section
            const Text(
              'Customize Decision List:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newOptionController,
                    decoration: const InputDecoration(
                      hintText: 'Add new choice (e.g., Read Book)',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _addOption,
                  icon: const Icon(Icons.add_circle, color: Colors.purple, size: 36),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Choice Chips Wrap
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: _options.map((option) {
                return Chip(
                  label: Text(option, style: const TextStyle(fontSize: 12)),
                  backgroundColor: Colors.purple,
                  deleteIcon: const Icon(Icons.close, size: 16),
                  onDeleted: () {
                    setState(() {
                      _options.remove(option);
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TAB 3: SMART SPLIT-BILL & QUICK SPEND
// ==========================================
class SplitBillTab extends StatefulWidget {
  const SplitBillTab({Key? key}) : super(key: key);

  @override
  State<SplitBillTab> createState() => _SplitBillTabState();
}

class _SplitBillTabState extends State<SplitBillTab> {
  final TextEditingController _totalBillController = TextEditingController(text: '85.00');
  double _personCount = 3;
  double _tipPercentage = 10;
  double _taxPercentage = 8;

  @override
  Widget build(BuildContext context) {
    double totalBill = double.tryParse(_totalBillController.text) ?? 0;
    double taxAmount = totalBill * (_taxPercentage / 100);
    double tipAmount = totalBill * (_tipPercentage / 100);
    double grandTotal = totalBill + taxAmount + tipAmount;
    double perPerson = _personCount > 0 ? (grandTotal / _personCount) : 0;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: const [
                  Icon(Icons.calculate, color: Colors.amber, size: 36),
                  SizedBox(height: 6),
                  Text(
                    'Instant Split-Bill Helper',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Split dining, rent, or group expenses instantly with tax & tip!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Input Fields
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _totalBillController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Raw Bill Amount (\$)',
                        prefixIcon: Icon(Icons.receipt),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 14),

                    Text(
                      'Split Between: ${_personCount.toInt()} People',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    Slider(
                      value: _personCount,
                      min: 1,
                      max: 20,
                      divisions: 19,
                      activeColor: Colors.teal,
                      label: '${_personCount.toInt()} People',
                      onChanged: (val) {
                        setState(() {
                          _personCount = val;
                        });
                      },
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tip: ${_tipPercentage.toInt()}%',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                        Text(
                          'Tax: ${_taxPercentage.toInt()}%',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: _tipPercentage,
                            min: 0,
                            max: 30,
                            divisions: 6,
                            activeColor: Colors.teal,
                            onChanged: (val) {
                              setState(() {
                                _tipPercentage = val;
                              });
                            },
                          ),
                        ),
                        Expanded(
                          child: Slider(
                            value: _taxPercentage,
                            min: 0,
                            max: 20,
                            divisions: 4,
                            activeColor: Colors.teal,
                            onChanged: (val) {
                              setState(() {
                                _taxPercentage = val;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Grand Result Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    'EACH PERSON PAYS:',
                    style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  FittedBox(
                    child: Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Divider(color: Colors.white),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        'Total Bill: \$${grandTotal.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      Text(
                        'Tip: \$${tipAmount.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      Text(
                        'Tax: \$${taxAmount.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              icon: const Icon(Icons.content_copy),
              label: const Text('Copy Breakdown Summary'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Copied: Total \$${grandTotal.toStringAsFixed(2)} -> \$${perPerson.toStringAsFixed(2)} per person for ${_personCount.toInt()} people.',
                    ),
                    backgroundColor: Colors.teal,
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

// ==========================================
// TAB 4: FLOATING STICKY SCRATCHPAD
// ==========================================
class QuickScratchpadTab extends StatefulWidget {
  const QuickScratchpadTab({Key? key}) : super(key: key);

  @override
  State<QuickScratchpadTab> createState() => _QuickScratchpadTabState();
}

class _QuickScratchpadTabState extends State<QuickScratchpadTab> {
  final List<String> _notes = [
    'Wi-Fi Code: 987654321',
    'Parked at Section B3 (Level 2)',
    'Call dentist at 4:00 PM',
  ];

  final TextEditingController _noteInputController = TextEditingController();

  void _addNote() {
    if (_noteInputController.text.trim().isNotEmpty) {
      setState(() {
        _notes.insert(0, _noteInputController.text.trim());
        _noteInputController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: const [
                  Icon(Icons.note_alt, color: Colors.amber, size: 36),
                  SizedBox(height: 6),
                  Text(
                    'Floating Sticky Scratchpad',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Save temporary phone numbers, parking spots, or codes instantly.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Note Input Box
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _noteInputController,
                    decoration: const InputDecoration(
                      hintText: 'Type quick memo...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                  ),
                  onPressed: _addNote,
                  child: const Text('Save Note'),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Notes List
            Expanded(
              child: _notes.isEmpty
                  ? const Center(
                      child: Text(
                        'No scratchpad notes yet. Add one above!',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _notes.length,
                      itemBuilder: (context, index) {
                        final note = _notes[index];
                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.only(bottom: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.push_pin, color: Colors.deepOrange),
                            title: Text(
                              note,
                              style: const TextStyle(fontSize: 14),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.content_copy, color: Colors.indigo, size: 20),
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Copied: "$note"'),
                                        duration: const Duration(seconds: 1),
                                      ),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                                  onPressed: () {
                                    setState(() {
                                      _notes.removeAt(index);
                                    });
                                  },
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
      ),
    );
  }
}