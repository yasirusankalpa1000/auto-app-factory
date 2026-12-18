import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PulseContextApp());
}

class PulseContextApp extends StatelessWidget {
  const PulseContextApp({super.key});

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'PulseContext',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFA5B8D0),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121420),
      ),
      themeMode: ThemeMode.system,
      home: const MainHomeScreen(),
    );
  }
}

// Models
class ImpulseItem {
  final String id;
  final String name;
  final double price;
  final double hoursCost;
  final DateTime dateAdded;
  bool isSaved;

  ImpulseItem({
    required this.id,
    required this.name,
    required this.price,
    required this.hoursCost,
    required this.dateAdded,
    this.isSaved = false,
  });
}

class QuickSnippet {
  final String id;
  final String label;
  final String content;
  final String category;
  bool isPinned;

  QuickSnippet({
    required this.id,
    required this.label,
    required this.content,
    required this.category,
    this.isPinned = false,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentTabIndex = 0;
  
  // Settings & Overlay States
  bool _overlayEnabled = true;
  bool _notificationHudEnabled = true;
  bool _autoClipboardDetect = true;
  double _userHourlyWage = 22.50;

  // Floating Bubble Position & State
  bool _isBubbleExpanded = false;
  Offset _bubblePosition = const Offset(20, 200);

  // Impulse Items Data
  final List<ImpulseItem> _impulseList = [
    ImpulseItem(
      id: '1',
      name: 'Wireless Gaming Headphones',
      price: 129.99,
      hoursCost: 5.77,
      dateAdded: DateTime.now().subtract(const Duration(hours: 14)),
      isSaved: false,
    ),
    ImpulseItem(
      id: '2',
      name: 'Designer Sneakers Sale',
      price: 185.00,
      hoursCost: 8.22,
      dateAdded: DateTime.now().subtract(const Duration(days: 2)),
      isSaved: true,
    ),
  ];

  // Quick Snippets Data
  final List<QuickSnippet> _snippetList = [
    QuickSnippet(
      id: 's1',
      label: 'Main Bank Account',
      content: 'US91 4402 1109 8832 9012',
      category: 'Finance',
      isPinned: true,
    ),
    QuickSnippet(
      id: 's2',
      label: 'Home Delivery Address',
      content: '742 Evergreen Terrace, Sector 4B, Springfield',
      category: 'Address',
      isPinned: true,
    ),
    QuickSnippet(
      id: 's3',
      label: 'Tax Identification Number',
      content: 'TX-9948201-B',
      category: 'Account',
      isPinned: false,
    ),
    QuickSnippet(
      id: 's4',
      label: 'Office Wi-Fi Guest Pass',
      content: 'GuestNet2025#Secure',
      category: 'Code',
      isPinned: false,
    ),
  ];

  // Decision Matrix Items
  final List<String> _decisionOptions = [
    'Order Healthy Salad',
    'Cook Home Meal',
    '30-Min Workout First',
    'Clean Work Desk',
  ];
  String? _selectedDecision;

  // Controllers
  final TextEditingController _itemTitleController = TextEditingController();
  final TextEditingController _itemPriceController = TextEditingController();
  final TextEditingController _snippetTitleController = TextEditingController();
  final TextEditingController _snippetContentController = TextEditingController();
  final TextEditingController _decisionInputController = TextEditingController();

  @override
  void dispose() {
    _itemTitleController.dispose();
    _itemPriceController.dispose();
    _snippetTitleController.dispose();
    _snippetContentController.dispose();
    _decisionInputController.dispose();
    super.dispose();
  }

  double get _totalMoneySaved {
    return _impulseList
        .where((item) => item.isSaved)
        .fold(0.0, (sum, item) => sum + item.price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.bolt, color: Colors.amber, size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              'PulseContext',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _overlayEnabled ? Icons.layers : Icons.layers_clear,
              color: _overlayEnabled ? Colors.green : Colors.grey,
            ),
            tooltip: 'Toggle Overlay Status',
            onPressed: () {
              setState(() {
                _overlayEnabled = !_overlayEnabled;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _overlayEnabled
                        ? 'Floating Overlay Engine Activated!'
                        : 'Floating Overlay Deactivated.',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _showSettingsDialog,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main Scrollable Body Content
          SafeArea(
            child: IndexedStack(
              index: _currentTabIndex,
              children: [
                _buildDashboardTab(),
                _buildImpulseGuardTab(),
                _buildSnippetsTab(),
                _buildDecisionTab(),
              ],
            ),
          ),

          // Interactive Floating Bubble Overlay Simulation
          if (_overlayEnabled)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePosition += details.delta;
                  });
                },
                child: _buildFloatingHudWidget(),
              ),
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTabIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentTabIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.widgets),
            selectedIcon: Icon(Icons.widgets, color: Colors.deepPurple),
            label: 'Floating HUD',
          ),
          NavigationDestination(
            icon: Icon(Icons.monetization_on),
            selectedIcon: Icon(Icons.monetization_on, color: Colors.deepPurple),
            label: 'Impulse Guard',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_copy),
            selectedIcon: Icon(Icons.content_copy, color: Colors.deepPurple),
            label: 'Snippets',
          ),
          NavigationDestination(
            icon: Icon(Icons.touch_app),
            selectedIcon: Icon(Icons.touch_app, color: Colors.deepPurple),
            label: 'Decide',
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 1: FLOATING HUD CONTROL CENTER
  // ---------------------------------------------------------------------------
  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Status Card
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            color: Colors.indigo.shade900,
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Flexible(
                        child: Text(
                          'System Service Status',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _overlayEnabled ? Colors.green : Colors.redAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _overlayEnabled ? 'HUD RUNNING' : 'HUD OFF',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Active Screen Assistant & Micro Context',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'PulseContext sits quietly on your display overlay, converting purchase prices into work hours and giving instant access to pinned snippet lockers.',
                    style: TextStyle(color: Colors.grey.shade300, fontSize: 13),
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Permissions & Floating Controls
          const Text(
            'System Controls & Permissions',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Column(
              children: [
                SwitchListTile(
                  value: _overlayEnabled,
                  onChanged: (val) => setState(() => _overlayEnabled = val),
                  secondary: const Icon(Icons.security, color: Colors.deepPurple),
                  title: const Text('Display Over Other Apps Permission'),
                  subtitle: const Text('Renders floating micro-bubble on home screen'),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  value: _notificationHudEnabled,
                  onChanged: (val) => setState(() => _notificationHudEnabled = val),
                  secondary: const Icon(Icons.notifications, color: Colors.teal),
                  title: const Text('Persistent Notification Tray HUD'),
                  subtitle: const Text('Quick actions available directly from bar'),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  value: _autoClipboardDetect,
                  onChanged: (val) => setState(() => _autoClipboardDetect = val),
                  secondary: const Icon(Icons.flash_on, color: Colors.amber),
                  title: const Text('Instant Clipboard Auto-Detect'),
                  subtitle: const Text('Detects bank codes & links automatically'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Quick Analytics Metrics
          const Text(
            'Daily Context Metrics',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Card(
                  color: Colors.teal.shade700,
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.account_balance_wallet, color: Colors.white, size: 24),
                        const SizedBox(height: 8),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '\$${_totalMoneySaved.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Text(
                          'Total Saved by Waiting',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Card(
                  color: Colors.deepPurple.shade700,
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.push_pin, color: Colors.white, size: 24),
                        const SizedBox(height: 8),
                        Text(
                          '${_snippetList.where((s) => s.isPinned).length} Snippets',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'Pinned to Overlay HUD',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Floating Bubble Demo Helper
          Card(
            color: Colors.amber.shade100,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: const Padding(
              padding: EdgeInsets.all(14.0),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.brown),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tip: Drag the floating purple bubble around your screen! Tap it to open the floating context panel from anywhere.',
                      style: TextStyle(color: Colors.black87, fontSize: 12),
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
  // TAB 2: IMPULSE GUARD & LIFE-HOURS CALCULATOR
  // ---------------------------------------------------------------------------
  Widget _buildImpulseGuardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Wage Setup Banner
          Card(
            color: Colors.blueGrey.shade800,
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Hourly Wage',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      Text(
                        '\$${_userHourlyWage.toStringAsFixed(2)} / hr',
                        style: const TextStyle(
                          color: Colors.amber,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.amber),
                    ),
                    icon: const Icon(Icons.edit, size: 16),
                    label: const Text('Adjust'),
                    onPressed: _showWageDialog,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Purchase Calculator Card
          const Text(
            'Instant Purchase Life-Cost Evaluator',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _itemTitleController,
                    decoration: const InputDecoration(
                      labelText: 'Item / Want Description',
                      hintText: 'e.g. Smart Watch, New Shoes',
                      prefixIcon: Icon(Icons.shopping_bag),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _itemPriceController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Price (\$)',
                      hintText: 'e.g. 99.99',
                      prefixIcon: Icon(Icons.attach_money),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.calculate),
                      label: const Text(
                        'Evaluate & Put in 24h Vault',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: _addImpulseItem,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Cooling-Off Vault List
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '24-Hour Cooling-Off Vault',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Chip(
                label: Text(
                  '${_impulseList.length} Items',
                  style: const TextStyle(fontSize: 11, color: Colors.white),
                ),
                backgroundColor: Colors.deepPurple,
              ),
            ],
          ),
          const SizedBox(height: 8),
          _impulseList.isEmpty
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 30),
                  child: Center(
                    child: Text(
                      'No pending items in your vault.\nYou are spending wisely!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _impulseList.length,
                  itemBuilder: (context, index) {
                    final item = _impulseList[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: item.isSaved ? Colors.green : Colors.grey.shade300,
                        ),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              item.isSaved ? Colors.green.shade100 : Colors.amber.shade100,
                          child: Icon(
                            item.isSaved ? Icons.check_circle : Icons.schedule,
                            color: item.isSaved ? Colors.green : Colors.brown,
                          ),
                        ),
                        title: Text(
                          item.name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration:
                                item.isSaved ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Text(
                          'Price: \$${item.price.toStringAsFixed(2)} • Requires ${item.hoursCost.toStringAsFixed(1)} hours of life-work',
                          style: const TextStyle(fontSize: 12),
                        ),
                        trailing: item.isSaved
                            ? const Text(
                                'SAVED!',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                ),
                                onPressed: () {
                                  setState(() {
                                    item.isSaved = true;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Awesome! You saved \$${item.price.toStringAsFixed(2)}!',
                                      ),
                                    ),
                                  );
                                },
                                child: const Text('Saved \$'),
                              ),
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 3: MICRO-SNIPPET FLOATING LOCKER
  // ---------------------------------------------------------------------------
  Widget _buildSnippetsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: Text(
                  'Floating Snippet Locker',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('New Snippet'),
                onPressed: _showAddSnippetDialog,
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Keep bank numbers, addresses, and codes ready for 1-tap copy via floating HUD overlay.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _snippetList.length,
            itemBuilder: (context, index) {
              final snippet = _snippetList[index];
              return Card(
                elevation: 1.5,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple.shade50,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              snippet.category.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.deepPurple,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  snippet.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                                  color: snippet.isPinned ? Colors.amber.shade800 : Colors.grey,
                                  size: 20,
                                ),
                                tooltip: snippet.isPinned ? 'Unpin from HUD' : 'Pin to Overlay HUD',
                                onPressed: () {
                                  setState(() {
                                    snippet.isPinned = !snippet.isPinned;
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                                onPressed: () {
                                  setState(() {
                                    _snippetList.removeAt(index);
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        snippet.label,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                snippet.content,
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 13,
                                  color: Colors.black87,
                                ),
                                softWrap: true,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.copy, color: Colors.deepPurple, size: 20),
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: snippet.content));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Copied "${snippet.label}" to clipboard!'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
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
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 4: MICRO-DECISION AMBIENT MATRIX
  // ---------------------------------------------------------------------------
  Widget _buildDecisionTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Micro-Decision Picker Engine',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Eliminate indecision. Add options and let PulseContext resolve micro-choices instantly.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 16),

          // Output Outcome Card
          if (_selectedDecision != null) ...[
            Card(
              color: Colors.teal.shade800,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Icon(Icons.stars, color: Colors.amber, size: 40),
                    const SizedBox(height: 10),
                    const Text(
                      'DECISION RESOLVED:',
                      style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _selectedDecision!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],

          // Quick Option Input
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _decisionInputController,
                  decoration: const InputDecoration(
                    labelText: 'Add Option / Micro-Task',
                    hintText: 'e.g. Read 10 Pages, Take Walk',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                style: IconButton.styleFrom(backgroundColor: Colors.deepPurple),
                icon: const Icon(Icons.add, color: Colors.white),
                onPressed: () {
                  if (_decisionInputController.text.trim().isNotEmpty) {
                    setState(() {
                      _decisionOptions.add(_decisionInputController.text.trim());
                      _decisionInputController.clear();
                    });
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Active Options Chips
          const Text(
            'Active Choice Options:',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: _decisionOptions.map((option) {
              return Chip(
                label: Text(option),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () {
                  setState(() {
                    _decisionOptions.remove(option);
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Spin / Pick Button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.touch_app, size: 24),
              label: const Text(
                'PICK FOR ME NOW',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              onPressed: _decisionOptions.isEmpty
                  ? null
                  : () {
                      final random = DateTime.now().millisecondsSinceEpoch % _decisionOptions.length;
                      setState(() {
                        _selectedDecision = _decisionOptions[random];
                      });
                    },
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // INTERACTIVE FLOATING HUD OVERLAY WIDGET SIMULATOR
  // ---------------------------------------------------------------------------
  Widget _buildFloatingHudWidget() {
    final pinnedSnippets = _snippetList.where((s) => s.isPinned).toList();

    return Material(
      elevation: 8,
      color: Colors.transparent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: _isBubbleExpanded ? 280 : 56,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.deepPurple.shade900.withOpacity(0.95),
          borderRadius: BorderRadius.circular(_isBubbleExpanded ? 16 : 28),
          border: Border.all(color: Colors.amber, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: _isBubbleExpanded
            ? SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.bolt, color: Colors.amber, size: 18),
                            SizedBox(width: 6),
                            Text(
                              'Pulse Context HUD',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () => setState(() => _isBubbleExpanded = false),
                          child: const Icon(Icons.close, color: Colors.white70, size: 18),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white70, height: 12),
                    const Text(
                      'PINNED SNIPPETS (1-Tap Copy):',
                      style: TextStyle(color: Colors.amber, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    if (pinnedSnippets.isEmpty)
                      const Text(
                        'No pinned snippets',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      )
                    else
                      ...pinnedSnippets.map(
                        (s) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2.0),
                          child: InkWell(
                            onTap: () {
                              Clipboard.setData(ClipboardData(text: s.content));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('HUD: Copied ${s.label}!'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white70,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      s.label,
                                      style: const TextStyle(color: Colors.white, fontSize: 11),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const Icon(Icons.copy, color: Colors.amber, size: 14),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              )
            : InkWell(
                onTap: () => setState(() => _isBubbleExpanded = true),
                child: const SizedBox(
                  height: 44,
                  child: Center(
                    child: Icon(Icons.bolt, color: Colors.amber, size: 28),
                  ),
                ),
              ),
      ),
    );
  }

  // Helper Dialogs
  void _addImpulseItem() {
    final title = _itemTitleController.text.trim();
    final priceStr = _itemPriceController.text.trim();

    if (title.isEmpty || priceStr.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter item title and price.')),
      );
      return;
    }

    final price = double.tryParse(priceStr) ?? 0.0;
    final hours = _userHourlyWage > 0 ? price / _userHourlyWage : 0.0;

    setState(() {
      _impulseList.insert(
        0,
        ImpulseItem(
          id: DateTime.now().toString(),
          name: title,
          price: price,
          hoursCost: hours,
          dateAdded: DateTime.now(),
        ),
      );
      _itemTitleController.clear();
      _itemPriceController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added "$title"! Cost: ${hours.toStringAsFixed(1)} work hours.'),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showWageDialog() {
    final controller = TextEditingController(text: _userHourlyWage.toStringAsFixed(2));
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Update Hourly Wage'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Hourly Rate (\$)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newWage = double.tryParse(controller.text) ?? _userHourlyWage;
              setState(() {
                _userHourlyWage = newWage;
              });
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showAddSnippetDialog() {
    String category = 'Finance';
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('New Floating Snippet'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _snippetTitleController,
                    decoration: const InputDecoration(
                      labelText: 'Title / Name',
                      hintText: 'e.g. Bank Account Number',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _snippetContentController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Content to Copy',
                      hintText: 'e.g. 1234-5678-9012',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: category,
                    items: ['Finance', 'Address', 'Account', 'Code', 'Other']
                        .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setDialogState(() => category = val);
                    },
                    decoration: const InputDecoration(
                      labelText: 'Category',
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
                  if (_snippetTitleController.text.trim().isNotEmpty &&
                      _snippetContentController.text.trim().isNotEmpty) {
                    setState(() {
                      _snippetList.add(
                        QuickSnippet(
                          id: DateTime.now().toString(),
                          label: _snippetTitleController.text.trim(),
                          content: _snippetContentController.text.trim(),
                          category: category,
                          isPinned: true,
                        ),
                      );
                      _snippetTitleController.clear();
                      _snippetContentController.clear();
                    });
                    Navigator.pop(ctx);
                  }
                },
                child: const Text('Add & Pin'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('PulseContext Settings'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version: 1.0.0 (Viral Utility Engine)'),
            SizedBox(height: 10),
            Text('Display Overlay: Active'),
            Text('Impulse Guard Engine: Enabled'),
            Text('AdMob Integration Ready: Yes'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}