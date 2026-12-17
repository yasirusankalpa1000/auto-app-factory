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
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      themeMode: ThemeMode.system,
      home: const ImpulseGuardMainScreen(),
    );
  }
}

class ImpulseItem {
  final String id;
  final String name;
  final double price;
  final String category;
  final DateTime dateAdded;
  bool resolved;
  bool savedMoney;

  ImpulseItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.dateAdded,
    this.resolved = false,
    this.savedMoney = false,
  });
}

class LifeGoal {
  final String title;
  final double targetAmount;
  double savedAmount;
  final IconData icon;

  LifeGoal({
    required this.title,
    required this.targetAmount,
    required this.savedAmount,
    required this.icon,
  });
}

class ImpulseGuardMainScreen extends StatefulWidget {
  const ImpulseGuardMainScreen({super.key});

  @override
  State<ImpulseGuardMainScreen> createState() => _ImpulseGuardMainScreenState();
}

class _ImpulseGuardMainScreenState extends State<ImpulseGuardMainScreen> {
  int _currentIndex = 0;

  // Settings / Wage State
  double _hourlyWage = 25.0;
  double _hoursPerWeek = 40.0;
  
  // Current Item Evaluator State
  final TextEditingController _itemNameController = TextEditingController(text: 'Wireless Headphones');
  final TextEditingController _itemPriceController = TextEditingController(text: '85.00');
  String _selectedCategory = 'Electronics';

  // Floating Overlay Settings
  bool _overlayEnabled = true;
  bool _hasOverlayPermission = true;
  bool _hasNotificationPermission = true;
  String _overlayStyle = 'Compact Bubble';
  double _triggerThreshold = 50.0;

  // Battle Arena & Vault State
  double _totalSavedMoney = 345.50;
  int _avoidedPurchasesCount = 14;

  final List<ImpulseItem> _wishlistItems = [
    ImpulseItem(
      id: '1',
      name: 'Designer Sneakers',
      price: 140.00,
      category: 'Fashion',
      dateAdded: DateTime.now().subtract(const Duration(days: 2)),
    ),
    ImpulseItem(
      id: '2',
      name: 'Smart Coffee Mug',
      price: 99.00,
      category: 'Gadgets',
      dateAdded: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ImpulseItem(
      id: '3',
      name: 'Gaming Mechanical Keyboard',
      price: 120.00,
      category: 'Electronics',
      dateAdded: DateTime.now(),
    ),
  ];

  final List<LifeGoal> _lifeGoals = [
    LifeGoal(
      title: 'Dream Vacation to Japan',
      targetAmount: 3000.0,
      savedAmount: 1850.0,
      icon: Icons.flight_takeoff,
    ),
    LifeGoal(
      title: 'Emergency Safety Vault',
      targetAmount: 5000.0,
      savedAmount: 3200.0,
      icon: Icons.shield,
    ),
    LifeGoal(
      title: 'New Creator Workstation',
      targetAmount: 2000.0,
      savedAmount: 1400.0,
      icon: Icons.laptop_mac,
    ),
  ];

  @override
  void dispose() {
    _itemNameController.dispose();
    _itemPriceController.dispose();
    super.dispose();
  }

  double _getCalculatedWorkHours(double price) {
    if (_hourlyWage <= 0) return 0.0;
    return price / _hourlyWage;
  }

  String _formatWorkHours(double hours) {
    final int h = hours.floor();
    final int m = ((hours - h) * 60).round();
    if (h == 0) return '$m mins of life';
    if (m == 0) return '$h hrs of life';
    return '$h hrs $m mins of life';
  }

  void _addNewImpulseItem() {
    final String name = _itemNameController.text.trim();
    final double price = double.tryParse(_itemPriceController.text) ?? 0.0;

    if (name.isEmpty || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid item name and price')),
      );
      return;
    }

    setState(() {
      _wishlistItems.insert(
        0,
        ImpulseItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: name,
          price: price,
          category: _selectedCategory,
          dateAdded: DateTime.now(),
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added "$name" (\$$price) to Wishlist Battle Deck!')),
    );
  }

  void _resolveItem(ImpulseItem item, bool saved) {
    setState(() {
      item.resolved = true;
      item.savedMoney = saved;
      if (saved) {
        _totalSavedMoney += item.price;
        _avoidedPurchasesCount++;
        if (_lifeGoals.isNotEmpty) {
          _lifeGoals[0].savedAmount += item.price;
        }
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: saved ? Colors.green[800] : Colors.grey[800],
        content: Text(
          saved
              ? 'Awesome! You saved \$${item.price.toStringAsFixed(2)} and added work-time to your life!'
              : 'Item marked as bought. Keep monitoring your micro-impulses!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.shield_outlined, color: Colors.indigo),
            SizedBox(width: 8),
            Text(
              'ImpulseGuard',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_balance_wallet_outlined),
            onPressed: () {
              _showWageDialog();
            },
            tooltip: 'Configure Wage Settings',
          ),
          IconButton(
            icon: const Icon(Icons.notifications_active_outlined),
            onPressed: () {
              _showPermissionModal();
            },
            tooltip: 'Overlay Permissions',
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildWorkHourEvaluatorTab(),
            _buildFloatingShieldTab(),
            _buildWishlistBattleTab(),
            _buildSavingsVaultTab(),
          ],
        ),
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
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Evaluator',
          ),
          NavigationDestination(
            icon: Icon(Icons.layers_outlined),
            selectedIcon: Icon(Icons.layers),
            label: 'Floating Shield',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_kabaddi_outlined),
            selectedIcon: Icon(Icons.sports_kabaddi),
            label: 'Wish Battle',
          ),
          NavigationDestination(
            icon: Icon(Icons.savings_outlined),
            selectedIcon: Icon(Icons.savings),
            label: 'Vault & Badges',
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 1: WORK-HOUR EVALUATOR
  // ---------------------------------------------------------------------------
  Widget _buildWorkHourEvaluatorTab() {
    final double price = double.tryParse(_itemPriceController.text) ?? 0.0;
    final double workHours = _getCalculatedWorkHours(price);
    final String timeFormatted = _formatWorkHours(workHours);
    final double weeklyWorkingTimePercent = (workHours / (_hoursPerWeek > 0 ? _hoursPerWeek : 40.0)) * 100;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo.shade800, Colors.indigo.shade500],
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
                        'Work-Time Reality Check',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Hourly Wage: \$${_hourlyWage.toStringAsFixed(2)}/hr (${_hoursPerWeek.toInt()} hrs/week)',
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: _showWageDialog,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.indigo,
                  ),
                  child: const Text('Edit Wage'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Input Form Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Evaluate Potential Purchase',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _itemNameController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Product / Impulse Item Name',
                      prefixIcon: Icon(Icons.shopping_bag_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _itemPriceController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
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
                          items: ['Electronics', 'Fashion', 'Gadgets', 'Dining & Coffee', 'Gaming', 'Other']
                              .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedCategory = val);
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

          // Real Cost Impact Card
          Card(
            color: Colors.indigo.shade50,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Text(
                    'REAL COST IN HUMAN LABOR',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.indigo,
                    ),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      timeFormatted,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: Colors.indigo.shade900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'That is ${weeklyWorkingTimePercent.toStringAsFixed(1)}% of your entire work week!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: (weeklyWorkingTimePercent / 100).clamp(0.0, 1.0),
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                    backgroundColor: Colors.indigo.shade100,
                    color: weeklyWorkingTimePercent > 20 ? Colors.red : Colors.indigo,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: _addNewImpulseItem,
                        icon: const Icon(Icons.add_shopping_cart),
                        label: const Text('Add to Wishlist Deck'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          _showCoolingOffDialog(
                            _itemNameController.text.isEmpty ? 'This item' : _itemNameController.text,
                            price,
                            workHours,
                          );
                        },
                        icon: const Icon(Icons.timer_outlined),
                        label: const Text('24h Cool-Off'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Micro Insight Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb_outline, color: Colors.amber, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Smart Shield Tip: Before making a \$${price > 0 ? price.toStringAsFixed(0) : "50"} purchase, ask yourself if you would work ${workHours.toStringAsFixed(1)} consecutive hours just to hold this object.',
                      style: const TextStyle(fontSize: 13, height: 1.3),
                      softWrap: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 2: FLOATING SHIELD SIMULATOR
  // ---------------------------------------------------------------------------
  Widget _buildFloatingShieldTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Card(
            color: _overlayEnabled ? Colors.indigo.shade900 : Colors.grey.shade800,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(
                    _overlayEnabled ? Icons.layers : Icons.layers_clear,
                    size: 40,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _overlayEnabled ? 'Floating Shield Active' : 'Floating Shield Paused',
                          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Simulates screen overlay that pops up while browsing shopping apps.',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _overlayEnabled,
                    onChanged: (val) {
                      setState(() {
                        _overlayEnabled = val;
                      });
                    },
                    activeColor: Colors.amber,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Permission Status & Toggles
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('System Integration & Permissions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    title: const Text('Display Over Other Apps Permission'),
                    subtitle: const Text('Required to show floating micro-bubble above shopping apps'),
                    value: _hasOverlayPermission,
                    onChanged: (val) => setState(() => _hasOverlayPermission = val),
                    secondary: Icon(Icons.picture_in_picture, color: _hasOverlayPermission ? Colors.green : Colors.grey),
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text('Floating Notifications Alert'),
                    subtitle: const Text('Instant prompt when entering shopping checkout'),
                    value: _hasNotificationPermission,
                    onChanged: (val) => setState(() => _hasNotificationPermission = val),
                    secondary: Icon(Icons.notifications_active, color: _hasNotificationPermission ? Colors.green : Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Floating Style Selector
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Overlay Bubble Style', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ['Compact Bubble', 'Work-Hour Card', 'Minimal Badge', 'Full Screen Intercept'].map((style) {
                      final bool isSelected = _overlayStyle == style;
                      return ChoiceChip(
                        label: Text(style),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) setState(() => _overlayStyle = style);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Auto-Trigger Sensitivity: Above \$${_triggerThreshold.toInt()}'),
                  Slider(
                    value: _triggerThreshold,
                    min: 10,
                    max: 500,
                    divisions: 49,
                    label: '\$${_triggerThreshold.toInt()}',
                    onChanged: (val) => setState(() => _triggerThreshold = val),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Interactive Phone Canvas Simulator
          const Text('Live Screen Overlay Preview', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Container(
            height: 260,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade900,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.indigo.shade300, width: 2),
            ),
            child: Stack(
              children: [
                // Background fake app content
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(width: 30, height: 30, color: Colors.white70),
                            const SizedBox(width: 8),
                            Container(width: 100, height: 14, color: Colors.white70),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(width: double.infinity, height: 80, color: Colors.white70),
                        const SizedBox(height: 12),
                        Container(width: 180, height: 14, color: Colors.white70),
                        const SizedBox(height: 8),
                        Container(width: 120, height: 12, color: Colors.white70),
                      ],
                    ),
                  ),
                ),

                // Floating Widget Overlay Overlaying Phone
                if (_overlayEnabled)
                  Positioned(
                    right: 16,
                    top: 50,
                    child: GestureDetector(
                      onTap: () {
                        _showFloatingOverlayDetailsDialog();
                      },
                      child: Material(
                        elevation: 8,
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.indigo,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.indigo,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.amber, width: 1.5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.shield, color: Colors.amber, size: 22),
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'Impulse Shield',
                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                                  ),
                                  Text(
                                    'Wage: \$${_hourlyWage.toInt()}/hr',
                                    style: const TextStyle(color: Colors.white70, fontSize: 10),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(color: Colors.amber, shape: BoxShape.circle),
                                child: const Icon(Icons.touch_app, size: 12, color: Colors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 3: WISHLIST BATTLE ARENA
  // ---------------------------------------------------------------------------
  Widget _buildWishlistBattleTab() {
    final activeItems = _wishlistItems.where((item) => !item.resolved).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Battle Arena Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade900, Colors.indigo.shade900],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: const [
                Icon(Icons.sports_kabaddi, color: Colors.amber, size: 36),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Wishlist Battle Arena',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Pit impulse wants against your top long-term goals!',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (_lifeGoals.isNotEmpty && activeItems.isNotEmpty) ...[
            const Text('Current Battle Matchup', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),

            // Battle Cards Split
            Card(
              color: Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            'IMPULSE WANT: ${activeItems.first.name}',
                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red.shade900),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          '\$${activeItems.first.price.toStringAsFixed(2)}',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red.shade900),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Cost: ${_formatWorkHours(_getCalculatedWorkHours(activeItems.first.price))}',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    const Text('VS', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Colors.purple)),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(_lifeGoals[0].icon, color: Colors.green.shade900),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'LIFE GOAL: ${_lifeGoals[0].title}',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green.shade900),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'Progress: \$${_lifeGoals[0].savedAmount.toStringAsFixed(0)} / \$${_lifeGoals[0].targetAmount.toStringAsFixed(0)}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                            onPressed: () => _resolveItem(activeItems.first, true),
                            icon: const Icon(Icons.shield),
                            label: const FittedBox(child: Text('REJECT & SAVE')),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(foregroundColor: Colors.red.shade700),
                            onPressed: () => _resolveItem(activeItems.first, false),
                            icon: const Icon(Icons.shopping_cart),
                            label: const FittedBox(child: Text('BUY ITEM')),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Active Wishlist Items List
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Pending Wishlist Deck', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text('${activeItems.length} items', style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),

          activeItems.isEmpty
              ? const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Center(
                      child: Text('No active impulse buys! Great job keeping your wishlist clean.'),
                    ),
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: activeItems.length,
                  itemBuilder: (context, index) {
                    final item = activeItems[index];
                    final double workHours = _getCalculatedWorkHours(item.price);

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.indigo.shade100,
                          child: const Icon(Icons.shopping_bag, color: Colors.indigo),
                        ),
                        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${item.category} • ${_formatWorkHours(workHours)}'),
                        trailing: Text(
                          '\$${item.price.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        onTap: () {
                          _showCoolingOffDialog(item.name, item.price, workHours);
                        },
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 4: SAVINGS VAULT & GAMIFIED BADGES
  // ---------------------------------------------------------------------------
  Widget _buildSavingsVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Total Savings Hero Card
          Card(
            color: Colors.teal.shade800,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Text(
                    'TOTAL MONEY RECLAIMED',
                    style: TextStyle(color: Colors.white70, letterSpacing: 1.2, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '\$${_totalSavedMoney.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.alarm_on, color: Colors.amber, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        'Reclaimed ${_formatWorkHours(_getCalculatedWorkHours(_totalSavedMoney))}',
                        style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.w600, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Key Stats Row
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Icon(Icons.shield_outlined, color: Colors.indigo, size: 28),
                        const SizedBox(height: 6),
                        Text('$_avoidedPurchasesCount', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 2),
                        const Text('Impulses Shielded', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Icon(Icons.local_fire_department, color: Colors.orange, size: 28),
                        const SizedBox(height: 6),
                        const Text('7 Days', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 2),
                        const Text('Self-Control Streak', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Priority Life Goals Progress
          const Text('Life Goal Allocations', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          ..._lifeGoals.map((goal) {
            final double percent = (goal.savedAmount / goal.targetAmount).clamp(0.0, 1.0);
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.teal.shade100,
                      child: Icon(goal.icon, color: Colors.teal.shade900),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(goal.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: percent,
                            backgroundColor: Colors.grey.shade300,
                            color: Colors.teal,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '\$${goal.savedAmount.toStringAsFixed(0)} / \$${goal.targetAmount.toStringAsFixed(0)} (${(percent * 100).toStringAsFixed(0)}%)',
                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 16),

          // Gamified Badges
          const Text('Shield Mastery Badges', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildBadgeChip('Impulse Novice', Icons.star, true),
              _buildBadgeChip('Work-Time Master', Icons.timer, true),
              _buildBadgeChip('\$300 Saver', Icons.monetization_on, _totalSavedMoney >= 300),
              _buildBadgeChip('7-Day Guardian', Icons.verified_user, true),
              _buildBadgeChip('\$1000 Fortress', Icons.lock, _totalSavedMoney >= 1000),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeChip(String label, IconData icon, bool unlocked) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: unlocked ? Colors.indigo.shade100 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: unlocked ? Colors.indigo : Colors.grey.shade400,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: unlocked ? Colors.indigo : Colors.grey),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: unlocked ? Colors.indigo.shade900 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // HELPER DIALOGS & MODALS
  // ---------------------------------------------------------------------------
  void _showWageDialog() {
    final wageController = TextEditingController(text: _hourlyWage.toStringAsFixed(2));
    final hoursController = TextEditingController(text: _hoursPerWeek.toStringAsFixed(0));

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Configure Wage & Work Hours'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: wageController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Hourly Wage (\$)',
                prefixIcon: Icon(Icons.attach_money),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Work Hours Per Week',
                prefixIcon: Icon(Icons.schedule),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newWage = double.tryParse(wageController.text) ?? _hourlyWage;
              final newHours = double.tryParse(hoursController.text) ?? _hoursPerWeek;
              setState(() {
                _hourlyWage = newWage;
                _hoursPerWeek = newHours;
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showPermissionModal() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Floating Shield Permissions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'To automatically protect you while browsing shopping apps like Amazon, eBay, or AliExpress, ImpulseGuard requests standard overlay permission.',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.layers, color: Colors.indigo),
              title: const Text('Display Above Other Apps'),
              subtitle: const Text('Status: Granted (Simulated)'),
              trailing: const Icon(Icons.check_circle, color: Colors.green),
            ),
            ListTile(
              leading: const Icon(Icons.notifications_active, color: Colors.indigo),
              title: const Text('Instant Floating Alerts'),
              subtitle: const Text('Status: Active'),
              trailing: const Icon(Icons.check_circle, color: Colors.green),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCoolingOffDialog(String itemName, double price, double hours) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('24-Hour Cool-Off: $itemName'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.timer, size: 48, color: Colors.indigo),
            const SizedBox(height: 12),
            Text(
              'This item costs \$${price.toStringAsFixed(2)} which equals ${_formatWorkHours(hours)} of your life.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            const Text(
              'Rule of 24 Hours: Wait 24 hours before buying. 80% of micro-impulses fade after 24 hours!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start 24h Timer'),
          ),
        ],
      ),
    );
  }

  void _showFloatingOverlayDetailsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Floating Micro Shield'),
        content: const Text(
          'This simulated floating widget remains active over external apps. It immediately displays work-hour costs whenever shopping checkout screens are detected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}