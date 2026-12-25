import 'package:flutter/material.dart';

void main() {
  runApp(const ImpulseGuardApp());
}

class ImpulseGuardApp extends StatelessWidget {
  const ImpulseGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ImpulseGuard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6F9),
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
  bool _isFloatingOverlayEnabled = true;
  bool _isNotificationActive = true;
  double _savedTotal = 345.50;
  Offset _bubblePosition = const Offset(20, 200);

  // User financial profile
  double _hourlyWage = 22.50;

  final List<CommunityItem> _communityItems = [
    CommunityItem(
      id: '1',
      title: 'Smart Coffee Mug with App Temp Control',
      price: 129.99,
      username: 'Alex_R',
      reason: 'Looks cool for my desk, but I already have a vacuum flask.',
      buyVotes: 14,
      skipVotes: 89,
    ),
    CommunityItem(
      id: '2',
      title: 'Midnight Fast-Food Delivery',
      price: 34.50,
      username: 'Sarah99',
      reason: 'Late night study craving. Hard to resist right now!',
      buyVotes: 8,
      skipVotes: 112,
    ),
    CommunityItem(
      id: '3',
      title: 'Ergonomic Gaming Headset Stand',
      price: 49.00,
      username: 'TechLover',
      reason: 'RGB lighting matches my setup perfectly.',
      buyVotes: 45,
      skipVotes: 38,
    ),
  ];

  void _addSavedMoney(double amount) {
    setState(() {
      _savedTotal += amount;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Awesome! Saved \$${amount.toStringAsFixed(2)} added to your total!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main Body Screen
          IndexedStack(
            index: _currentIndex,
            children: [
              AuditTab(
                hourlyWage: _hourlyWage,
                onWageChanged: (newWage) {
                  setState(() {
                    _hourlyWage = newWage;
                  });
                },
                onSaveItem: _addSavedMoney,
              ),
              FloatingAssistantTab(
                isOverlayEnabled: _isFloatingOverlayEnabled,
                isNotificationActive: _isNotificationActive,
                onToggleOverlay: (val) {
                  setState(() {
                    _isFloatingOverlayEnabled = val;
                  });
                },
                onToggleNotification: (val) {
                  setState(() {
                    _isNotificationActive = val;
                  });
                },
              ),
              ArenaTab(
                items: _communityItems,
                hourlyWage: _hourlyWage,
              ),
              TreasuryTab(
                totalSaved: _savedTotal,
              ),
            ],
          ),

          // Simulated Floating Overlay Bubble (User interactive on-screen floating widget)
          if (_isFloatingOverlayEnabled)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePosition += details.delta;
                  });
                },
                onTap: () {
                  _showQuickAuditDialog(context);
                },
                child: Material(
                  elevation: 8,
                  shape: const CircleBorder(),
                  color: Colors.indigo,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.indigo, Colors.blue],
                      ),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shield, color: Colors.white, size: 24),
                        Text(
                          'GUARD',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calculate),
            label: 'Reality Audit',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets),
            label: 'Floating Bar',
          ),
          NavigationDestination(
            icon: Icon(Icons.stars),
            label: 'Vote Arena',
          ),
          NavigationDestination(
            icon: Icon(Icons.monetization_on),
            label: 'Treasury',
          ),
        ],
      ),
    );
  }

  void _showQuickAuditDialog(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.shield, color: Colors.indigo),
            SizedBox(width: 8),
            Text('Quick Impulse Guard'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Item Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Price (\$)Text',
                  prefixText: '\$ ',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final price = double.tryParse(priceController.text) ?? 0.0;
              final name = nameController.text.isEmpty ? 'Item' : nameController.text;
              Navigator.pop(ctx);
              _showRealityResultDialog(context, name, price);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
            child: const Text('Audit Now', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showRealityResultDialog(BuildContext context, String name, double price) {
    final hoursNeeded = _hourlyWage > 0 ? (price / _hourlyWage).toStringAsFixed(1) : '0';
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Reality Check: $name'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Work Hours Cost',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$hoursNeeded Hours of Hard Work',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'To pay for this \$${price.toStringAsFixed(2)} item, you must work nearly $hoursNeeded hours! Is it worth your limited time?',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _addSavedMoney(price);
            },
            child: const Text('Skip & Save Money!', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Buy Anyway', style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}

// ---------------- TAB 1: REALITY AUDIT ----------------
class AuditTab extends StatefulWidget {
  final double hourlyWage;
  final ValueChanged<double> onWageChanged;
  final ValueChanged<double> onSaveItem;

  const AuditTab({
    super.key,
    required this.hourlyWage,
    required this.onWageChanged,
    required this.onSaveItem,
  });

  @override
  State<AuditTab> createState() => _AuditTabState();
}

class _AuditTabState extends State<AuditTab> {
  final TextEditingController _itemNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _wageController = TextEditingController();

  double _calculatedHours = 0.0;
  double _futureValue1Yr = 0.0;
  bool _hasCalculated = false;

  @override
  void initState() {
    super.initState();
    _wageController.text = widget.hourlyWage.toStringAsFixed(2);
  }

  void _runAudit() {
    final price = double.tryParse(_priceController.text) ?? 0.0;
    final wage = double.tryParse(_wageController.text) ?? widget.hourlyWage;

    if (wage > 0) {
      widget.onWageChanged(wage);
      setState(() {
        _calculatedHours = price / wage;
        // Simple 7% annual investment growth model simulation
        _futureValue1Yr = price * 1.07;
        _hasCalculated = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.indigo, Colors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.shield, color: Colors.white, size: 40),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Impulse Reality Audit',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          softWrap: true,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Convert prices into your actual work life-hours before buying!',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Inputs Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Item Details',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _itemNameController,
                      decoration: const InputDecoration(
                        labelText: 'What do you want to buy?',
                        hintText: 'e.g. Trendy Sneakers, Wireless Earbuds',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.shopping_cart),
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
                              labelText: 'Item Price (\$)Text',
                              prefixText: '\$ ',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _wageController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Your Hourly Wage (\$)Text',
                              prefixText: '\$ ',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _runAudit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.bolt, color: Colors.white),
                        label: const Text(
                          'Calculate Reality Trade-Off',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Results View
            if (_hasCalculated) ...[
              Card(
                color: Colors.amber.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.amber.shade300),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'TIME & MONEY AUDIT RESULT',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              const Icon(Icons.schedule, color: Colors.indigo, size: 32),
                              const SizedBox(height: 4),
                              Text(
                                '${_calculatedHours.toStringAsFixed(1)} Hours',
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.indigo,
                                ),
                              ),
                              const Text(
                                'Labor Required',
                                style: TextStyle(fontSize: 12, color: Colors.black87),
                              ),
                            ],
                          ),
                          Container(width: 1, height: 50, color: Colors.grey.shade300),
                          Column(
                            children: [
                              const Icon(Icons.monetization_on, color: Colors.green, size: 32),
                              const SizedBox(height: 4),
                              Text(
                                '\$${_futureValue1Yr.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              const Text(
                                'Value in 1 Year',
                                style: TextStyle(fontSize: 12, color: Colors.black87),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Working ${_calculatedHours.toStringAsFixed(1)} hours for "${_itemNameController.text.isEmpty ? "this item" : _itemNameController.text}" takes money away from your future self.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 13),
                        softWrap: true,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                final price = double.tryParse(_priceController.text) ?? 0.0;
                                widget.onSaveItem(price);
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.green, width: 2),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: const Text(
                                'I Skip & Save!',
                                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Log updated. Keep tracking!')),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey.shade700,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: const Text(
                                'Buy Anyway',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------- TAB 2: FLOATING ASSISTANT CONTROLLER ----------------
class FloatingAssistantTab extends StatelessWidget {
  final bool isOverlayEnabled;
  final bool isNotificationActive;
  final ValueChanged<bool> onToggleOverlay;
  final ValueChanged<bool> onToggleNotification;

  const FloatingAssistantTab({
    super.key,
    required this.isOverlayEnabled,
    required this.isNotificationActive,
    required this.onToggleOverlay,
    required this.onToggleNotification,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'On-Screen Assistant Settings',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Keep your financial guardian active across all shopping & browser apps.',
              style: TextStyle(color: Colors.black87, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Controls Card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  SwitchListTile(
                    value: isOverlayEnabled,
                    onChanged: onToggleOverlay,
                    title: const Text('Display Floating Bubble Guard'),
                    subtitle: const Text('Shows a draggable shortcut button on your screen'),
                    secondary: const Icon(Icons.widgets, color: Colors.indigo),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    value: isNotificationActive,
                    onChanged: onToggleNotification,
                    title: const Text('Persistent Notification Bar'),
                    subtitle: const Text('Quick impulse check right from your phone notification shade'),
                    secondary: const Icon(Icons.notifications, color: Colors.amber),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Notification Bar Preview Simulator
            const Text(
              'Live Notification Shade Preview',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            if (isNotificationActive)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.shield, color: Colors.lightBlueAccent, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'ImpulseGuard Active • 1-Tap Audit',
                          style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        Spacer(),
                        Text('Now', style: TextStyle(color: Colors.white70, fontSize: 10)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Browsing Amazon or Instagram? Tap below before adding to cart!',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.lightBlueAccent),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          child: const Text('Quick Audit', style: TextStyle(color: Colors.lightBlueAccent, fontSize: 12)),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          child: const Text('Log Saved \$', style: TextStyle(color: Colors.white, fontSize: 12)),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    'Notification assistant disabled.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

            const SizedBox(height: 24),
            // Quick Impulse Resistance Game / Mindset Probe
            Card(
              color: Colors.indigo.shade50,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.timer, color: Colors.indigo),
                        SizedBox(width: 8),
                        Text(
                          '30-Second Dopamine Cool-Off',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'When shopping impulses hit, open this cool-off card to let dopamine settle before buying.',
                      style: TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        _showCoolOffTimer(context);
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                      child: const Text('Start 30-Sec Breathing Check', style: TextStyle(color: Colors.white)),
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

  void _showCoolOffTimer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => const CoolOffBottomSheet(),
    );
  }
}

class CoolOffBottomSheet extends StatefulWidget {
  const CoolOffBottomSheet({super.key});

  @override
  State<CoolOffBottomSheet> createState() => _CoolOffBottomSheetState();
}

class _CoolOffBottomSheetState extends State<CoolOffBottomSheet> {
  int _secondsLeft = 10;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() async {
    while (_secondsLeft > 0 && mounted) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _secondsLeft--;
        });
      }
    }
    if (mounted) {
      setState(() {
        _finished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: 320,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!_finished) ...[
            const Icon(Icons.bolt, size: 48, color: Colors.amber),
            const SizedBox(height: 12),
            Text(
              'Cool-off in progress: $_secondsLefts',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ask yourself: "Will I care about this purchase 3 weeks from now?"',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black87),
            ),
          ] else ...[
            const Icon(Icons.check_circle, size: 48, color: Colors.green),
            const SizedBox(height: 12),
            const Text(
              'Dopamine Spike Passed!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            const SizedBox(height: 8),
            const Text(
              'You survived the impulse window! Do you still want to buy it?',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text('Close & Walk Away', style: TextStyle(color: Colors.white)),
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------- TAB 3: COMMUNITY DECISION ARENA ----------------
class CommunityItem {
  final String id;
  final String title;
  final double price;
  final String username;
  final String reason;
  int buyVotes;
  int skipVotes;

  CommunityItem({
    required this.id,
    required this.title,
    required this.price,
    required this.username,
    required this.reason,
    required this.buyVotes,
    required this.skipVotes,
  });
}

class ArenaTab extends StatefulWidget {
  final List<CommunityItem> items;
  final double hourlyWage;

  const ArenaTab({
    super.key,
    required this.items,
    required this.hourlyWage,
  });

  @override
  State<ArenaTab> createState() => _ArenaTabState();
}

class _ArenaTabState extends State<ArenaTab> {
  void _addNewPostDialog() {
    final titleController = TextEditingController();
    final priceController = TextEditingController();
    final reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Post Planned Purchase for Crowd Vote'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Item Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Price (\$)Text', prefixText: '\$ ', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: reasonController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Why do you want it?', border: OutlineInputBorder()),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                setState(() {
                  widget.items.insert(
                    0,
                    CommunityItem(
                      id: DateTime.now().toString(),
                      title: titleController.text,
                      price: double.tryParse(priceController.text) ?? 0.0,
                      username: 'You',
                      reason: reasonController.text.isEmpty ? 'Should I get this?' : reasonController.text,
                      buyVotes: 0,
                      skipVotes: 1,
                    ),
                  );
                });
                Navigator.pop(ctx);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
            child: const Text('Post to Arena', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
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
                        'Decision Vote Arena',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Let the crowd vote before you spend!',
                        style: TextStyle(color: Colors.black87, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _addNewPostDialog,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                  icon: const Icon(Icons.add, color: Colors.white, size: 18),
                  label: const Text('Post Item', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Posts List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                final item = widget.items[index];
                final totalVotes = item.buyVotes + item.skipVotes;
                final skipRatio = totalVotes > 0 ? (item.skipVotes / totalVotes) * 100 : 0.0;
                final hoursWork = widget.hourlyWage > 0 ? (item.price / widget.hourlyWage).toStringAsFixed(1) : '0';

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '@${item.username}',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.indigo.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '$hoursWork Work Hours',
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.indigo),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.title,
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                          softWrap: true,
                        ),
                        Text(
                          '\$${item.price.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 15, color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '"${item.reason}"',
                          style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.black87),
                          softWrap: true,
                        ),
                        const SizedBox(height: 16),

                        // Vote Progress Bar
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: totalVotes > 0 ? (item.skipVotes / totalVotes) : 0.5,
                            minHeight: 10,
                            backgroundColor: Colors.red.shade200,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${skipRatio.toStringAsFixed(0)}% say SKIP IT',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green),
                            ),
                            Text(
                              '$totalVotes Total Votes',
                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Action Vote Buttons
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  setState(() {
                                    item.skipVotes++;
                                  });
                                },
                                icon: const Icon(Icons.thumb_up, color: Colors.green, size: 18),
                                label: Text('SKIP (${item.skipVotes})', style: const TextStyle(color: Colors.green)),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  setState(() {
                                    item.buyVotes++;
                                  });
                                },
                                icon: const Icon(Icons.thumb_down, color: Colors.red, size: 18),
                                label: Text('BUY (${item.buyVotes})', style: const TextStyle(color: Colors.red)),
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
          ],
        ),
      ),
    );
  }
}

// ---------------- TAB 4: SAVED MONEY TREASURY ----------------
class TreasuryTab extends StatelessWidget {
  final double totalSaved;

  const TreasuryTab({super.key, required this.totalSaved});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Saved Money Treasury',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Real cash stay in your pocket thanks to ImpulseGuard.',
              style: TextStyle(color: Colors.black87, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Hero Savings Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.teal, Colors.green],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    'TOTAL IMPULSE SAVINGS',
                    style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '\$${totalSaved.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.stars, color: Colors.amber, size: 16),
                        SizedBox(width: 6),
                        Text(
                          'Level 4 Financial Guardian',
                          style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'What This Money Can Buy Instead:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Equivalent Value Badges
            _buildAlternativeCard(
              icon: Icons.flight,
              title: 'Weekend Getaway Trip',
              cost: 300.00,
              currentSaved: totalSaved,
            ),
            const SizedBox(height: 8),
            _buildAlternativeCard(
              icon: Icons.trending_up,
              title: 'S&P 500 Index Fund Shares',
              cost: 200.00,
              currentSaved: totalSaved,
            ),
            const SizedBox(height: 8),
            _buildAlternativeCard(
              icon: Icons.book,
              title: '6 Months Self-Improvement Courses',
              cost: 100.00,
              currentSaved: totalSaved,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlternativeCard({
    required IconData icon,
    required String title,
    required double cost,
    required double currentSaved,
  }) {
    final isUnlocked = currentSaved >= cost;
    final progress = (currentSaved / cost).clamp(0.0, 1.0);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: isUnlocked ? Colors.green.shade100 : Colors.grey.shade200,
              child: Icon(icon, color: isUnlocked ? Colors.green : Colors.grey),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isUnlocked ? Colors.black : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        isUnlocked ? Colors.green : Colors.teal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '\$${cost.toStringAsFixed(0)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isUnlocked ? Colors.green : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}