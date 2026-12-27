import 'package:flutter/material.dart';

void main() {
  runApp(const ContextPulseApp());
}

class ContextPulseApp extends StatelessWidget {
  const ContextPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ContextPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Colors.indigo,
          secondary: Colors.teal,
          surface: Colors.black87,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Floating Overlay Simulator State
  Offset _bubblePosition = const Offset(20, 180);
  bool _isOverlayActive = true;
  bool _isBubbleExpanded = false;
  bool _notificationPermissionGranted = true;
  bool _overlayPermissionGranted = true;

  // Impulse Shield State
  double _hourlyWage = 25.0;
  double _itemCost = 120.0;
  String _itemName = 'Wireless Headphones';
  int _savedFrictionCount = 14;
  double _totalMoneySaved = 840.0;

  // Floating Notes / Clipboard simulation
  final List<String> _quickNotes = [
    'Check store return policy before buying',
    'Monthly subscription audit on 15th',
    'Emergency Taxi Fund: \$150',
  ];

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Main Body Content
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                _buildFloatingHubTab(screenSize),
                _buildImpulseShieldTab(),
                _buildContextDockTab(),
                _buildRewardsRetentionTab(),
              ],
            ),
          ),

          // Interactive Draggable Floating Bubble Assistant Simulator
          if (_isOverlayActive)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    double newX = _bubblePosition.dx + details.delta.dx;
                    double newY = _bubblePosition.dy + details.delta.dy;
                    // Keep within screen bounds
                    newX = newX.clamp(10.0, screenSize.width - 70.0);
                    newY = newY.clamp(40.0, screenSize.height - 140.0);
                    _bubblePosition = Offset(newX, newY);
                  });
                },
                onTap: () {
                  setState(() {
                    _isBubbleExpanded = !_isBubbleExpanded;
                  });
                },
                child: Material(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  color: Colors.indigo,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _isBubbleExpanded ? Colors.indigo : Colors.deepPurple,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: Colors.teal, width: 2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.widgets, color: Colors.white, size: 28),
                        if (_isBubbleExpanded) ...[
                          const SizedBox(width: 8),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Text(
                                  'ContextPulse Active',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  'Tap to open fast tools',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _showQuickToolsDialog(context),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.teal,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.bolt,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Floating HUD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shield),
            label: 'Impulse Shield',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build),
            label: 'Context Dock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.stars),
            label: 'Retention & Hub',
          ),
        ],
      ),
    );
  }

  // TAB 1: Floating HUD & Overlay Controls
  Widget _buildFloatingHubTab(Size screenSize) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            'Floating Assistant Center',
            'Drag & interact with your screen-wide context shield',
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.grey.shade900,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Flexible(
                        child: Text(
                          'Floating Screen Bubble Simulator',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Switch(
                        value: _isOverlayActive,
                        activeColor: Colors.teal,
                        onChanged: (val) {
                          setState(() {
                            _isOverlayActive = val;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The purple floating widget on screen mimics the Android/iOS "Display Over Other Apps" permission feature. Drag it around to place your context tools anywhere!',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                    softWrap: true,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.notifications_active, size: 16, color: Colors.white),
                        label: Text(
                          _notificationPermissionGranted ? 'Notifications: Active' : 'Notifications: Off',
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        backgroundColor: _notificationPermissionGranted ? Colors.teal.shade800 : Colors.red.shade900,
                        onPressed: () {
                          setState(() {
                            _notificationPermissionGranted = !_notificationPermissionGranted;
                          });
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.layers, size: 16, color: Colors.white),
                        label: Text(
                          _overlayPermissionGranted ? 'Overlay Permission: Granted' : 'Overlay Permission: Denied',
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        backgroundColor: _overlayPermissionGranted ? Colors.indigo.shade800 : Colors.orange.shade900,
                        onPressed: () {
                          setState(() {
                            _overlayPermissionGranted = !_overlayPermissionGranted;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Quick Floating Trigger Actions',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildActionTile(
                  title: 'Trigger Test Alert',
                  subtitle: 'Simulate high friction purchase prompt',
                  icon: Icons.security,
                  color: Colors.indigo,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('ContextPulse Impulse Shield is monitoring active shopping windows.'),
                        backgroundColor: Colors.indigo,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildActionTile(
                  title: 'Open Fast Tools',
                  subtitle: 'Launch floating calculator & notes',
                  icon: Icons.bolt,
                  color: Colors.teal,
                  onTap: () => _showQuickToolsDialog(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.grey.shade900,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Real-Time Context Status',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  _buildStatusRow('Active Floating Bubble', _isOverlayActive ? 'Visible (Draggable)' : 'Hidden', Colors.teal),
                  const Divider(color: Colors.grey),
                  _buildStatusRow('Friction Shield Mode', 'Auto-Intercept Active', Colors.indigo),
                  const Divider(color: Colors.grey),
                  _buildStatusRow('Daily Protection Score', '94% Safe', Colors.green),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: Impulse Shield Matrix
  Widget _buildImpulseShieldTab() {
    double hoursNeeded = _itemCost / (_hourlyWage > 0 ? _hourlyWage : 1);
    double longTermValue = _itemCost * 3.2; // 5-year opportunity cost growth

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            'Impulse Shield Friction Matrix',
            'Convert real-life price tags into actual working hours spent',
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.grey.shade900,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Item Being Considered',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'e.g. Designer Jacket, New Watch',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                    onChanged: (val) {
                      setState(() {
                        _itemName = val.isEmpty ? 'Impulse Item' : val;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hourly Wage: \$${_hourlyWage.toStringAsFixed(0)}/hr',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            Slider(
                              value: _hourlyWage,
                              min: 5.0,
                              max: 150.0,
                              divisions: 29,
                              activeColor: Colors.teal,
                              onChanged: (val) => setState(() => _hourlyWage = val),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Item Cost: \$${_itemCost.toStringAsFixed(0)}',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            Slider(
                              value: _itemCost,
                              min: 10.0,
                              max: 1000.0,
                              divisions: 99,
                              activeColor: Colors.indigo,
                              onChanged: (val) => setState(() => _itemCost = val),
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
          // Friction Result Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: hoursNeeded > 8 ? [Colors.red.shade900, Colors.black] : [Colors.teal.shade900, Colors.black],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: hoursNeeded > 8 ? Colors.red : Colors.teal),
            ),
            child: Column(
              children: [
                const Text(
                  'REAL COST FRICTION VERDICT',
                  style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                ),
                const SizedBox(height: 10),
                FittedBox(
                  child: Text(
                    '${hoursNeeded.toStringAsFixed(1)} HOURS OF WORK',
                    style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'To buy "$_itemName" for \$${_itemCost.toStringAsFixed(2)}, you must work ${hoursNeeded.toStringAsFixed(1)} uninterrupted hours.',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  textAlign: TextAlign.center,
                  softWrap: true,
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Future Opportunity Cost (5 yrs @ 7%): \$${longTermValue.toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade800,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.check_circle, size: 18),
                      label: const Text('Resisted Impulse!'),
                      onPressed: () {
                        setState(() {
                          _savedFrictionCount++;
                          _totalMoneySaved += _itemCost;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Awesome! Saved \$${_itemCost.toStringAsFixed(2)}! Total saved: \$${_totalMoneySaved.toStringAsFixed(2)}'),
                            backgroundColor: Colors.teal,
                          ),
                        );
                      },
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white70),
                      ),
                      icon: const Icon(Icons.shopping_cart, size: 18),
                      label: const Text('Bought It'),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Logged purchase. Impulse shield will recalibrate next spending window.'),
                            backgroundColor: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.grey.shade900,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Impulse Friction Log',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Resisted Decisions:', style: TextStyle(color: Colors.grey)),
                      Text('$_savedFrictionCount times', style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Capital Preserved:', style: TextStyle(color: Colors.grey)),
                      Text('\$${_totalMoneySaved.toStringAsFixed(2)}', style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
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

  // TAB 3: Context Dock & Quick Floating Tools
  Widget _buildContextDockTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            'Context Dock & Ambient Tools',
            'Everyday micro utilities floating at your fingertips',
          ),
          const SizedBox(height: 16),
          const Text(
            'Floating Clipboard Quick Reader',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Card(
            color: Colors.grey.shade900,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _quickNotes.length,
                    separatorBuilder: (ctx, i) => const Divider(color: Colors.grey),
                    itemBuilder: (ctx, index) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.lightbulb, color: Colors.amber),
                        title: Text(
                          _quickNotes[index],
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.grey, size: 20),
                          onPressed: () {
                            setState(() {
                              _quickNotes.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 44),
                    ),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add Quick Floating Note'),
                    onPressed: () {
                      _showAddNoteDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Fast Micro Utilities',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildUtilityGridCard(
                title: 'Currency Quick Calc',
                desc: 'USD / EUR / LKR instant floating rate',
                icon: Icons.monetization_on,
                color: Colors.teal,
                onTap: () {
                  _showCurrencyDialog(context);
                },
              ),
              _buildUtilityGridCard(
                title: 'Emergency SOS HUD',
                desc: '1-Tap screen overlay contact broadcast',
                icon: Icons.shield,
                color: Colors.red,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Emergency SOS HUD ready on floating dynamic bubble.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
              ),
              _buildUtilityGridCard(
                title: 'Decision Screen Lock',
                desc: 'Pause 60s before high-risk apps open',
                icon: Icons.lock,
                color: Colors.indigo,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Decision shield lock armed for shopping apps.'),
                      backgroundColor: Colors.indigo,
                    ),
                  );
                },
              ),
              _buildUtilityGridCard(
                title: 'Ambient Night HUD',
                desc: 'Minimal eye strain screen tint toggle',
                icon: Icons.visibility,
                color: Colors.purple,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Ambient low-light screen filter enabled.'),
                      backgroundColor: Colors.purple,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // TAB 4: Retention Hub, Daily Streaks & Unlocks
  Widget _buildRewardsRetentionTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            'Daily Retention & Rewards Hub',
            'Keep your context sharp, earn floating themes & protection ranks',
          ),
          const SizedBox(height: 16),
          // Streak card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.deepPurple, Colors.indigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Colors.black87,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.star, color: Colors.amber, size: 36),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        '7-Day Impulse Shield Streak!',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Level 4 Mindful Master • 340 XP',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Daily Mindfulness Micro-Challenges',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          _buildChallengeItem(
            title: 'No Impulse Purchases Today',
            progress: 1.0,
            isCompleted: true,
          ),
          _buildChallengeItem(
            title: 'Use Floating HUD Quick Notes 3 times',
            progress: 0.66,
            isCompleted: false,
          ),
          _buildChallengeItem(
            title: 'Audit Monthly Subscriptions',
            progress: 0.3,
            isCompleted: false,
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.grey.shade900,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.trending_up, color: Colors.teal),
                      SizedBox(width: 8),
                      Text(
                        'Screen Retention Analytics',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'ContextPulse keeps you mindful throughout the day by delivering continuous value over your native workflow.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                    softWrap: true,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMetricColumn('Daily App Opens', '18x'),
                      _buildMetricColumn('Interactions', '42'),
                      _buildMetricColumn('Money Saved', '\$${_totalMoneySaved.toStringAsFixed(0)}'),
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

  // HELPER WIDGETS & DIALOGS
  Widget _buildHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 13, color: Colors.grey),
          softWrap: true,
        ),
      ],
    );
  }

  Widget _buildActionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.grey.shade900,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: color,
                radius: 18,
                child: Icon(icon, color: Colors.white, size: 18),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.grey, fontSize: 11),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusRow(String label, String value, Color statusColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          Text(
            value,
            style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildUtilityGridCard({
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.grey.shade900,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 26),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                desc,
                style: const TextStyle(color: Colors.grey, fontSize: 10),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChallengeItem({
    required String title,
    required double progress,
    required bool isCompleted,
  }) {
    return Card(
      color: Colors.grey.shade900,
      margin: const EdgeInsets.only(bottom: 8),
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
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
                Icon(
                  isCompleted ? Icons.check_circle : Icons.schedule,
                  color: isCompleted ? Colors.green : Colors.amber,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade800,
              color: isCompleted ? Colors.green : Colors.teal,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricColumn(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }

  // DIALOGS
  void _showQuickToolsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade900,
          title: Row(
            children: const [
              Icon(Icons.bolt, color: Colors.teal),
              SizedBox(width: 8),
              Text('Floating Tools Assistant', style: TextStyle(color: Colors.white)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.shield, color: Colors.indigo),
                  title: const Text('Instant Friction Check', style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => _currentIndex = 1);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.lightbulb, color: Colors.amber),
                  title: const Text('Floating Quick Note', style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(ctx);
                    _showAddNoteDialog(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.monetization_on, color: Colors.teal),
                  title: const Text('Currency Fast Convert', style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(ctx);
                    _showCurrencyDialog(context);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close', style: TextStyle(color: Colors.grey)),
            ),
          ],
        );
      },
    );
  }

  void _showAddNoteDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade900,
          title: const Text('New Floating Quick Note', style: TextStyle(color: Colors.white)),
          content: TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Enter note or clip info...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    _quickNotes.add(controller.text.trim());
                  });
                }
                Navigator.pop(ctx);
              },
              child: const Text('Save Note', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _showCurrencyDialog(BuildContext context) {
    double usdAmount = 50.0;
    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulWidgetBuilder(
          builder: (context, setDialogState) {
            double eurAmount = usdAmount * 0.92;
            double lkrAmount = usdAmount * 305.5;
            return AlertDialog(
              backgroundColor: Colors.grey.shade900,
              title: const Text('Floating Currency Fast Convert', style: TextStyle(color: Colors.white)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'USD Amount: \$${usdAmount.toStringAsFixed(0)}',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  Slider(
                    value: usdAmount,
                    min: 5.0,
                    max: 500.0,
                    divisions: 99,
                    activeColor: Colors.teal,
                    onChanged: (val) {
                      setDialogState(() {
                        usdAmount = val;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('EUR (€):', style: TextStyle(color: Colors.grey)),
                            Text('€${eurAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('LKR (Rs):', style: TextStyle(color: Colors.grey)),
                            Text('Rs. ${lkrAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Done', style: TextStyle(color: Colors.teal)),
                ),
              ],
            );
          },
        );
      },
    );
  }
}