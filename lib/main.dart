import 'package:flutter/material.dart';

void main() {
  runApp(const PulseDeckApp());
}

class PulseDeckApp extends StatelessWidget {
  const PulseDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PulseDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class ImpulseItem {
  final String id;
  final String name;
  final double price;
  final double laborHours;
  final int regretScore;
  final DateTime date;
  bool savedToVault;

  ImpulseItem({
    required this.id,
    required this.name,
    required this.price,
    required this.laborHours,
    required this.regretScore,
    required this.date,
    this.savedToVault = true,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;
  
  // App State Data
  double _userHourlyWage = 18.50;
  bool _overlayPermission = true;
  bool _notificationPermission = true;
  bool _isFloatingWidgetActive = true;

  // Impulse Evaluator Inputs
  final TextEditingController _itemNameController = TextEditingController();
  final TextEditingController _itemPriceController = TextEditingController();
  double _expectedUsageDays = 30;
  double _impulseUrgency = 7;

  // Calculated Results
  double _calculatedLaborHours = 0;
  int _calculatedRegretScore = 0;
  bool _hasEvaluated = false;

  // Daily Energy Radar
  double _socialBattery = 65;
  double _focusLevel = 80;

  // Vault Items History
  final List<ImpulseItem> _vaultItems = [
    ImpulseItem(
      id: '1',
      name: 'Wireless RGB Earbuds',
      price: 49.99,
      laborHours: 2.7,
      regretScore: 78,
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ImpulseItem(
      id: '2',
      name: 'Designer Coffee Mug',
      price: 24.50,
      laborHours: 1.3,
      regretScore: 62,
      date: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  @override
  void dispose() {
    _itemNameController.dispose();
    _itemPriceController.dispose();
    super.dispose();
  }

  double get _totalSavedAmount {
    return _vaultItems
        .where((item) => item.savedToVault)
        .fold(0.0, (sum, item) => sum + item.price);
  }

  void _evaluateImpulse() {
    final double? price = double.tryParse(_itemPriceController.text);
    if (price == null || price <= 0 || _userHourlyWage <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid numeric values for price.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _calculatedLaborHours = price / _userHourlyWage;
      
      // Formula for Regret Index
      double baseRegret = (_impulseUrgency * 8) + ((100 - _expectedUsageDays) * 0.3);
      if (price > 100) baseRegret += 15;
      _calculatedRegretScore = baseRegret.clamp(10, 98).round();
      _hasEvaluated = true;
    });
  }

  void _saveToVault(bool avoided) {
    if (_itemNameController.text.isEmpty) return;
    final double price = double.tryParse(_itemPriceController.text) ?? 0.0;

    setState(() {
      _vaultItems.insert(
        0,
        ImpulseItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: _itemNameController.text,
          price: price,
          laborHours: _calculatedLaborHours,
          regretScore: _calculatedRegretScore,
          date: DateTime.now(),
          savedToVault: avoided,
        ),
      );
      _itemNameController.clear();
      _itemPriceController.clear();
      _hasEvaluated = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          avoided
              ? 'Awesome! You saved \$${price.toStringAsFixed(2)}!'
              : 'Purchase logged to review history.',
        ),
        backgroundColor: avoided ? Colors.green : Colors.amber,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.shield, color: Colors.teal),
            SizedBox(width: 8),
            Text(
              'PulseDeck Copilot',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1E293B),
        actions: [
          IconButton(
            icon: Icon(
              _isFloatingWidgetActive
                  ? Icons.layers
                  : Icons.layers_clear,
              color: _isFloatingWidgetActive ? Colors.teal : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _isFloatingWidgetActive = !_isFloatingWidgetActive;
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildCopilotOverlayTab(),
            _buildImpulseShieldTab(),
            _buildEnergyRadarTab(),
            _buildVaultHistoryTab(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Floating Deck',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Impulse Shield',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bolt),
            label: 'Context Radar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Saved Vault',
          ),
        ],
      ),
    );
  }

  // TAB 1: FLOATING OVERLAY & ASSISTANT HUD
  Widget _buildCopilotOverlayTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Simulated Active Floating Banner
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: _isFloatingWidgetActive ? Colors.teal : Colors.grey,
                width: 1.5,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _isFloatingWidgetActive
                              ? Colors.teal.withOpacity(0.2)
                              : Colors.grey.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.phone_android,
                          color: _isFloatingWidgetActive
                              ? Colors.teal
                              : Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isFloatingWidgetActive
                                  ? 'Floating Overlay Active'
                                  : 'Overlay Suspended',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              _isFloatingWidgetActive
                                  ? 'Displaying over other apps for real-time protection'
                                  : 'Enable overlay to guard online browsing',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _isFloatingWidgetActive,
                        activeColor: Colors.teal,
                        onChanged: (val) {
                          setState(() {
                            _isFloatingWidgetActive = val;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Floating Assistant Overlay Preview Simulator
          const Text(
            'Live Floating Widget Preview',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade800),
            ),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.apps, size: 48, color: Colors.grey),
                      SizedBox(height: 8),
                      Text(
                        'Simulated Phone Screen',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                // Interactive Floating Pill Widget Simulator
                if (_isFloatingWidgetActive)
                  Positioned(
                    top: 40,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade900,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black87,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          )
                        ],
                        border: Border.all(color: Colors.teal, width: 1.5),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.shield, color: Colors.teal, size: 18),
                          const SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'PulseGuard',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Saved: \$${_totalSavedAmount.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.tealAccent,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentIndex = 1; // Jump to evaluator
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.teal,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add,
                                size: 14,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // System Permissions & Smart Configs
          const Text(
            'Copilot Permissions & Setup',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          _buildPermissionTile(
            icon: Icons.layers,
            title: 'Display Over Other Apps',
            subtitle: 'Required to show floating widget over shopping apps',
            value: _overlayPermission,
            onChanged: (v) => setState(() => _overlayPermission = v),
          ),
          const SizedBox(height: 8),
          _buildPermissionTile(
            icon: Icons.notifications,
            title: 'Smart Intercept Notifications',
            subtitle: 'Alerts you before completing high-impulse checkouts',
            value: _notificationPermission,
            onChanged: (v) => setState(() => _notificationPermission = v),
          ),
          const SizedBox(height: 16),

          // Hourly Wage Config Tile
          Card(
            color: const Color(0xFF1E293B),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on, color: Colors.amber),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Hourly Labor Rate',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Used to calculate cost in actual work hours (\$${_userHourlyWage.toStringAsFixed(2)}/hr)',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 70,
                    child: TextField(
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        prefixText: '\$',
                      ),
                      onChanged: (val) {
                        double? wage = double.tryParse(val);
                        if (wage != null && wage > 0) {
                          setState(() {
                            _userHourlyWage = wage;
                          });
                        }
                      },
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

  // TAB 2: IMPULSE PURCHASE SHIELD (EVALUATOR)
  Widget _buildImpulseShieldTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo.shade900, const Color(0xFF1E293B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.indigo.shade700),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Impulse Purchase Radar',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Calculate real labor hours required & potential regret score before clicking buy.',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                  softWrap: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Input Form
          TextField(
            controller: _itemNameController,
            decoration: const InputDecoration(
              labelText: 'Item / Product Name',
              hintText: 'e.g. Trendy Headphones',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.shopping_bag),
            ),
          ),
          const SizedBox(height: 14),

          TextField(
            controller: _itemPriceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Price (\$) ',
              hintText: '49.99',
              prefixText: '\$',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.attach_money),
            ),
          ),
          const SizedBox(height: 16),

          // Urgency Slider
          Text(
            'Impulse Urgency Level: ${_impulseUrgency.toInt()}/10',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Slider(
            value: _impulseUrgency,
            min: 1,
            max: 10,
            divisions: 9,
            activeColor: Colors.deepOrange,
            label: _impulseUrgency.toInt().toString(),
            onChanged: (val) => setState(() => _impulseUrgency = val),
          ),

          // Expected Usage Slider
          Text(
            'Expected Days of Active Use: ${_expectedUsageDays.toInt()} Days',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Slider(
            value: _expectedUsageDays,
            min: 1,
            max: 180,
            divisions: 179,
            activeColor: Colors.teal,
            label: '${_expectedUsageDays.toInt()}d',
            onChanged: (val) => setState(() => _expectedUsageDays = val),
          ),

          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: _evaluateImpulse,
              icon: const Icon(Icons.analytics),
              label: const Text(
                'EVALUATE COST & REGRET RISK',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Evaluation Result Card
          if (_hasEvaluated) ...[
            Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: _calculatedRegretScore > 60
                      ? Colors.deepOrange
                      : Colors.teal,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Work Hours Required:',
                          style: TextStyle(fontSize: 14),
                        ),
                        Text(
                          '${_calculatedLaborHours.toStringAsFixed(1)} Hours of Work',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.amber,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Predicted Regret Score:',
                          style: TextStyle(fontSize: 14),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _calculatedRegretScore > 60
                                ? Colors.deepOrange.withOpacity(0.2)
                                : Colors.teal.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${_calculatedRegretScore}% Risk',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _calculatedRegretScore > 60
                                  ? Colors.deepOrange
                                  : Colors.teal,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: _calculatedRegretScore / 100,
                      backgroundColor: Colors.grey.shade800,
                      color: _calculatedRegretScore > 60
                          ? Colors.deepOrange
                          : Colors.teal,
                      minHeight: 8,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.redAccent,
                              side: const BorderSide(color: Colors.redAccent),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () => _saveToVault(false),
                            icon: const Icon(Icons.shopping_cart),
                            label: const FittedBox(
                              child: Text('Bought It'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () => _saveToVault(true),
                            icon: const Icon(Icons.shield),
                            label: const FittedBox(
                              child: Text('Resisted & Saved'),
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
    );
  }

  // TAB 3: DAILY SOCIAL ENERGY & CONTEXT RADAR
  Widget _buildEnergyRadarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily Energy & Attention Radar',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Prevent doom-scrolling by monitoring your current cognitive energy.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 20),

          // Social Battery Gauge
          Card(
            color: const Color(0xFF1E293B),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.battery_charging_full, color: Colors.teal),
                          SizedBox(width: 8),
                          Text(
                            'Social Battery',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Text(
                        '${_socialBattery.toInt()}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Slider(
                    value: _socialBattery,
                    min: 0,
                    max: 100,
                    activeColor: Colors.teal,
                    onChanged: (v) => setState(() => _socialBattery = v),
                  ),
                  Text(
                    _socialBattery < 30
                        ? 'Recommendation: High risk of mindless scrolling. Take a phone break!'
                        : 'Status: Good capacity for micro-tasks and decision making.',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Work Focus Gauge
          Card(
            color: const Color(0xFF1E293B),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.bolt, color: Colors.amber),
                          SizedBox(width: 8),
                          Text(
                            'Focus State',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Text(
                        '${_focusLevel.toInt()}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Slider(
                    value: _focusLevel,
                    min: 0,
                    max: 100,
                    activeColor: Colors.amber,
                    onChanged: (v) => setState(() => _focusLevel = v),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Quick Mindful Actions Widget Chips
          const Text(
            'Instant Attention Reset',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.refresh, size: 16),
                label: const Text('2-Min Breathing Break'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Breathing reset initiated!')),
                  );
                },
              ),
              ActionChip(
                avatar: const Icon(Icons.shield, size: 16),
                label: const Text('Block Shopping Apps 1hr'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Shopping apps temporarily paused!')),
                  );
                },
              ),
              ActionChip(
                avatar: const Icon(Icons.visibility, size: 16),
                label: const Text('Clear Scratchpad'),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  // TAB 4: SAVED MONEY VAULT & HISTORY
  Widget _buildVaultHistoryTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Saved Stats Header Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.teal, Colors.indigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Money Saved',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  child: Text(
                    '\$${_totalSavedAmount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Saved from ${_vaultItems.where((i) => i.savedToVault).length} impulse urges avoided!',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            'Decision Log & Impulse History',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          if (_vaultItems.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Text(
                  'No logged items yet. Use the Impulse Shield to evaluate items!',
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _vaultItems.length,
              itemBuilder: (context, index) {
                final item = _vaultItems[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  color: const Color(0xFF1E293B),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: item.savedToVault
                          ? Colors.green.withOpacity(0.2)
                          : Colors.red.withOpacity(0.2),
                      child: Icon(
                        item.savedToVault ? Icons.shield : Icons.shopping_bag,
                        color: item.savedToVault ? Colors.green : Colors.red,
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      '${item.laborHours.toStringAsFixed(1)} Work Hours • Regret Risk: ${item.regretScore}%',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '\$${item.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: item.savedToVault
                                ? Colors.green
                                : Colors.redAccent,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, size: 18, color: Colors.grey),
                          onPressed: () {
                            setState(() {
                              _vaultItems.removeAt(index);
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

  // Helper Custom Switch Tile Widget
  Widget _buildPermissionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      color: const Color(0xFF1E293B),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.teal),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                    softWrap: true,
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              activeColor: Colors.teal,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}