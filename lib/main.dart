import 'package:flutter/material.dart';

void main() {
  runApp(const GlanceDockApp());
}

class GlanceDockApp extends StatelessWidget {
  const GlanceDockApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GlanceDock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: Colors.teal,
        colorScheme: const ColorScheme.dark(
          primary: Colors.teal,
          secondary: Colors.amber,
          surface: Color(0xFF1E1E1E),
        ),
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
  bool _isFloatingWidgetActive = true;
  bool _showNotificationBanner = false;
  String _activeNotificationText = 'GlanceDock Floating Assistant is active in background.';

  // Impulse Calc State
  double _hourlyWage = 15.0;
  double _itemPrice = 45.0;

  // Decision Wheel State
  final List<String> _foodOptions = [
    'Rice & Curry',
    'Burger & Fries',
    'Pasta',
    'Fresh Salad',
    'Noodles',
    'Pizza Slice'
  ];
  String _currentDecision = 'Tap button to decide!';

  // Split & Tip State
  double _billAmount = 50.0;
  int _peopleCount = 2;
  double _tipPercentage = 10.0;

  // Scratchpad State
  final List<String> _notes = [
    'Pick up groceries at 6 PM',
    'Review monthly subscriptions',
  ];
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _triggerNotification(String message) {
    setState(() {
      _activeNotificationText = message;
      _showNotificationBanner = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 2,
        title: Row(
          children: [
            const Icon(Icons.widgets, color: Colors.teal),
            const SizedBox(width: 8),
            const Text(
              'GlanceDock',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _isFloatingWidgetActive ? Colors.teal.withOpacity(0.2) : Colors.grey.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isFloatingWidgetActive ? Colors.teal : Colors.grey,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _isFloatingWidgetActive ? Icons.check_circle : Icons.pause_circle,
                    size: 14,
                    color: _isFloatingWidgetActive ? Colors.teal : Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _isFloatingWidgetActive ? 'Floating ON' : 'Floating OFF',
                    style: TextStyle(
                      fontSize: 11,
                      color: _isFloatingWidgetActive ? Colors.teal : Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Simulated System Floating Banner / Display Above Apps Widget Indicator
            if (_showNotificationBanner)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.notifications_active, color: Colors.white, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _activeNotificationText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 18),
                      onPressed: () {
                        setState(() {
                          _showNotificationBanner = false;
                        });
                      },
                    ),
                  ],
                ),
              ),

            // Main Active View Body
            Expanded(
              child: IndexedStack(
                index: _currentIndex,
                children: [
                  _buildFloatingAssistTab(),
                  _buildImpulseEvaluatorTab(),
                  _buildDecisionWheelTab(),
                  _buildSplitAndScratchTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E1E1E),
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Floating Dock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Impulse Calc',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Decision Wheel',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Split & Notes',
          ),
        ],
      ),
    );
  }

  // TAB 1: FLOATING ASSIST & OVERLAY SIMULATOR
  Widget _buildFloatingAssistTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade800, Colors.teal.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Floating Utility Engine',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'GlanceDock runs as a quick-access overlay button on your screen so you never lose context while browsing.',
                  style: TextStyle(fontSize: 13, color: Colors.white70),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Switch(
                      value: _isFloatingWidgetActive,
                      activeColor: Colors.amber,
                      onChanged: (val) {
                        setState(() {
                          _isFloatingWidgetActive = val;
                          _triggerNotification(val
                              ? 'Floating Widget overlay is turned ON.'
                              : 'Floating Widget overlay paused.');
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _isFloatingWidgetActive ? 'Overlay Overlay Active' : 'Overlay Disabled',
                      style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Interactive Overlay Preview Area
          const Text(
            'Live Floating Bubble Preview',
            style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          Container(
            width: double.infinity,
            height: 140,
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade800),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Text(
                    'Simulated Screen Area\n(Drag or tap floating dock below)',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                if (_isFloatingWidgetActive)
                  Positioned(
                    right: 20,
                    top: 35,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.teal.withOpacity(0.5),
                            blurRadius: 10,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: const Icon(Icons.flash_on, color: Colors.white, size: 28),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Quick System Action Buttons
          const Text(
            'Quick Overlay Shortcuts',
            style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildShortcutChip(
                icon: Icons.monetization_on,
                label: 'Quick Impulse Test',
                onTap: () {
                  setState(() => _currentIndex = 1);
                },
              ),
              _buildShortcutChip(
                icon: Icons.restaurant_menu,
                label: 'Food Decider',
                onTap: () {
                  setState(() => _currentIndex = 2);
                },
              ),
              _buildShortcutChip(
                icon: Icons.edit_note,
                label: 'Fast Note',
                onTap: () {
                  setState(() => _currentIndex = 3);
                },
              ),
              _buildShortcutChip(
                icon: Icons.notifications_active,
                label: 'Send Floating Alert',
                onTap: () {
                  _triggerNotification('Instant overlay reminder popped up!');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShortcutChip({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.teal.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.teal, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: IMPULSE PURCHASE EVALUATOR
  Widget _buildImpulseEvaluatorTab() {
    double hoursNeeded = _hourlyWage > 0 ? _itemPrice / _hourlyWage : 0;
    bool isExpensive = hoursNeeded > 5;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Impulse Purchase Cooling Evaluator',
            style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Evaluate items in terms of your working life hours to stop impulse buying.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Wage Input
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your Hourly Work Wage (\$)',
                  style: TextStyle(fontSize: 13, color: Colors.teal, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    prefixText: '\$ ',
                    border: OutlineInputBorder(),
                    hintText: '15.00',
                  ),
                  onChanged: (val) {
                    setState(() {
                      _hourlyWage = double.tryParse(val) ?? 15.0;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Price Input
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Item Price You Want to Buy (\$)',
                  style: TextStyle(fontSize: 13, color: Colors.amber, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    prefixText: '\$ ',
                    border: OutlineInputBorder(),
                    hintText: '45.00',
                  ),
                  onChanged: (val) {
                    setState(() {
                      _itemPrice = double.tryParse(val) ?? 45.0;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Calculated Result Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isExpensive ? Colors.red.withOpacity(0.15) : Colors.green.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isExpensive ? Colors.red : Colors.green,
                width: 1.5,
              ),
            ),
            child: Column(
              children: [
                Text(
                  'THIS ITEM COSTS YOU',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isExpensive ? Colors.red : Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  child: Text(
                    '${hoursNeeded.toStringAsFixed(1)} HOURS',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isExpensive ? Colors.red : Colors.green,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'of hard work!',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Text(
                  isExpensive
                      ? '⚠️ High impulse risk! Wait 24 hours before buying this.'
                      : '✅ Reasonable purchase based on your earnings.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: MICRO-DECISION WHEEL
  Widget _buildDecisionWheelTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Everyday Micro-Decision Picker',
            style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Eliminate decision fatigue in 1-tap. Stop overthinking meal choices or simple tasks.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Active Decision Display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber, width: 1.5),
            ),
            child: Column(
              children: [
                const Icon(Icons.stars, color: Colors.amber, size: 36),
                const SizedBox(height: 12),
                Text(
                  _currentDecision,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  softWrap: true,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    final random = (_foodOptions..shuffle()).first;
                    setState(() {
                      _currentDecision = random;
                    });
                    _triggerNotification('Decision Chosen: $random');
                  },
                  icon: const Icon(Icons.refresh, color: Colors.black),
                  label: const Text('PICK FOR ME NOW', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Current Option List',
            style: TextStyle(fontSize: 15, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _foodOptions.map((item) {
              return Chip(
                backgroundColor: const Color(0xFF1E1E1E),
                side: BorderSide(color: Colors.grey.shade800),
                label: Text(item, style: const TextStyle(fontSize: 12)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // TAB 4: SPLIT BILL & SCRATCHPAD
  Widget _buildSplitAndScratchTab() {
    double tipAmount = _billAmount * (_tipPercentage / 100);
    double totalBill = _billAmount + tipAmount;
    double perPerson = _peopleCount > 0 ? totalBill / _peopleCount : totalBill;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Instant Split Section
          const Text(
            'Instant Micro Bill Splitter',
            style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Bill Amount (\$)',
                          prefixText: '\$ ',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (val) {
                          setState(() {
                            _billAmount = double.tryParse(val) ?? 0.0;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'People Count',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (val) {
                          setState(() {
                            _peopleCount = int.tryParse(val) ?? 1;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Tip: ${_tipPercentage.toInt()}%', style: const TextStyle(fontWeight: FontWeight.w600)),
                    Slider(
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
                  ],
                ),
                const Divider(color: Colors.grey),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Each Person Pays:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 20, FontWeight: FontWeight.bold, color: Colors.teal),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Floating Fast Scratchpad
          const Text(
            'Floating Quick Scratchpad',
            style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _noteController,
                  decoration: const InputDecoration(
                    hintText: 'Type fast reminder...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: () {
                  if (_noteController.text.trim().isNotEmpty) {
                    setState(() {
                      _notes.add(_noteController.text.trim());
                      _noteController.clear();
                    });
                    _triggerNotification('Scratchpad note pinned!');
                  }
                },
                icon: const Icon(Icons.add),
                style: IconButton.styleFrom(backgroundColor: Colors.teal),
              ),
            ],
          ),

          const SizedBox(height: 12),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _notes.length,
            itemBuilder: (context, index) {
              return Card(
                color: const Color(0xFF1E1E1E),
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.edit_note, color: Colors.amber),
                  title: Text(
                    _notes[index],
                    style: const TextStyle(fontSize: 13),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.grey, size: 18),
                    onPressed: () {
                      setState(() {
                        _notes.removeAt(index);
                      });
                    },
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