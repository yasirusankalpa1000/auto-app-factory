import 'package:flutter/material.dart';

void main() {
  runApp(const LifePulseApp());
}

class LifePulseApp extends StatelessWidget {
  const LifePulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifePulse Companion',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.dark(
          primary: Colors.tealAccent,
          secondary: Colors.amberAccent,
          surface: const Color(0xFF1E293B),
          background: const Color(0xFF0F172A),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class ImpulseItem {
  final String id;
  final String title;
  final double price;
  final double workHoursNeeded;
  final DateTime createdAt;
  bool isCanceled;

  ImpulseItem({
    required this.id,
    required this.title,
    required this.price,
    required this.workHoursNeeded,
    required this.createdAt,
    this.isCanceled = false,
  });
}

class QuickVaultNote {
  final String id;
  final String content;
  final String tag;
  final DateTime timestamp;

  QuickVaultNote({
    required this.id,
    required this.content,
    required this.tag,
    required this.timestamp,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedNavIndex = 0;
  bool _isOverlayEnabled = true;
  bool _isFloatingExpanded = false;
  Offset _bubblePosition = const Offset(20, 200);

  // Impulse Calculator Data
  double _userHourlyWage = 15.0;
  final TextEditingController _itemTitleController = TextEditingController();
  final TextEditingController _itemPriceController = TextEditingController();
  final List<ImpulseItem> _savedImpulses = [];

  // Vault Notes Data
  final TextEditingController _vaultNoteController = TextEditingController();
  String _selectedVaultTag = 'Quick Note';
  final List<QuickVaultNote> _vaultNotes = [
    QuickVaultNote(
      id: '1',
      content: 'Wi-Fi Password: Guest2025#Pass',
      tag: 'Password',
      timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
    QuickVaultNote(
      id: '2',
      content: 'Order ID #98214 - Check tracking at 5 PM',
      tag: 'Shopping',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
  ];

  // System Stats Simulation
  int _dailySavedMoney = 145;
  int _distractionShieldsActive = 12;

  // Active Floating Notification
  String? _pinnedNotification;

  @override
  void dispose() {
    _itemTitleController.dispose();
    _itemPriceController.dispose();
    _vaultNoteController.dispose();
    super.dispose();
  }

  void _addImpulseCheck() {
    final String title = _itemTitleController.text.trim();
    final double? price = double.tryParse(_itemPriceController.text.trim());

    if (title.isEmpty || price == null || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid product title and price!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    final double workHours = price / (_userHourlyWage > 0 ? _userHourlyWage : 1.0);

    setState(() {
      _savedImpulses.insert(
        0,
        ImpulseItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title,
          price: price,
          workHoursNeeded: workHours,
          createdAt: DateTime.now(),
        ),
      );
      _itemTitleController.clear();
      _itemPriceController.clear();
    });

    _showImpulseDialog(title, price, workHours);
  }

  void _showImpulseDialog(String title, double price, double workHours) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.amberAccent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Reality Check!',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: ListBody(
            children: [
              Text(
                'To buy "$title" (\$$price), you must work:',
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amberAccent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amberAccent),
                ),
                child: Column(
                  children: [
                    Text(
                      '${workHours.toStringAsFixed(1)} HOURS',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.amberAccent,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'of your life in raw hard labor!',
                      style: TextStyle(fontSize: 12, color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Rule of thumb: Wait 24 hours before making this purchase.',
                style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.tealAccent),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() {
                _dailySavedMoney += price.toInt();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Awesome! Saved \$$price from impulse spending!'),
                  backgroundColor: Colors.teal,
                ),
              );
            },
            child: const Text('I Will Skip It!', style: TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white70),
            child: const Text('Consider Later', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _addVaultNote() {
    final text = _vaultNoteController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _vaultNotes.insert(
        0,
        QuickVaultNote(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: text,
          tag: _selectedVaultTag,
          timestamp: DateTime.now(),
        ),
      );
      _vaultNoteController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved to Screen Vault!'), backgroundColor: Colors.teal),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildTopAppBar(),
                if (_pinnedNotification != null) _buildPinnedNotificationBanner(),
                Expanded(
                  child: IndexedStack(
                    index: _selectedNavIndex,
                    children: [
                      _buildDashboardTab(),
                      _buildImpulseGuardTab(),
                      _buildScreenVaultTab(),
                      _buildEngagementHubTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (_isOverlayEnabled) _buildDraggableFloatingHUD(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white70, width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedNavIndex,
          onTap: (index) => setState(() => _selectedNavIndex = index),
          backgroundColor: const Color(0xFF0F172A),
          selectedItemColor: Colors.tealAccent,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.widgets),
              label: 'Floating HUD',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.security),
              label: 'Impulse Guard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.screen_share),
              label: 'Screen Vault',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bolt),
              label: 'Reality Radar',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: const Color(0xFF1E293B),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.tealAccent.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.touch_app, color: Colors.tealAccent, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LifePulse Companion',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _isOverlayEnabled ? 'Screen Floating Assistant ACTIVE' : 'Assistant Suspended',
                  style: TextStyle(
                    fontSize: 11,
                    color: _isOverlayEnabled ? Colors.tealAccent : Colors.grey,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Row(
            children: [
              const Text('Floating HUD', style: TextStyle(fontSize: 11, color: Colors.white70)),
              Switch(
                value: _isOverlayEnabled,
                activeColor: Colors.tealAccent,
                onChanged: (val) {
                  setState(() {
                    _isOverlayEnabled = val;
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPinnedNotificationBanner() {
    return Container(
      width: double.infinity,
      color: Colors.amberAccent.withOpacity(0.2),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.push_pin, color: Colors.amberAccent, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'PINNED: $_pinnedNotification',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.amberAccent),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 16, color: Colors.amberAccent),
            onPressed: () => setState(() => _pinnedNotification = null),
          )
        ],
      ),
    );
  }

  Widget _buildDashboardTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMetricsOverview(),
            const SizedBox(height: 20),
            _buildInteractiveFloatingAssistantCard(),
            const SizedBox(height: 20),
            _buildLiveQuickActions(),
            const SizedBox(height: 20),
            _buildActiveGuardsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsOverview() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.monetization_on, color: Colors.tealAccent, size: 18),
                    SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Saved Money',
                        style: TextStyle(fontSize: 12, color: Colors.white70),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '\$$_dailySavedMoney',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                ),
                const Text('Saved this week', style: TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amberAccent.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.shield, color: Colors.amberAccent, size: 18),
                    SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Impulse Blocked',
                        style: TextStyle(fontSize: 12, color: Colors.white70),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '$_distractionShieldsActive Times',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.amberAccent),
                ),
                const Text('Reality checks triggered', style: TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInteractiveFloatingAssistantCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF1E293B), Colors.teal.withOpacity(0.3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.tealAccent.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.touch_app, color: Colors.tealAccent),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Floating Screen Bubble Active',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.tealAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'LIVE OVERLAY',
                  style: TextStyle(fontSize: 10, color: Colors.tealAccent, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'The teal bubble floating on your screen can be dragged anywhere. Tap it while browsing apps, shopping on Amazon, or reading to open immediate reality calculators & quick vaults.',
            style: TextStyle(fontSize: 12, color: Colors.white70, height: 1.4),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.drag_indicator, size: 14, color: Colors.tealAccent),
                label: const Text('Drag Bubble Around', style: TextStyle(fontSize: 11)),
                backgroundColor: Colors.white70,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Drag the teal floating icon anywhere on your screen!')),
                  );
                },
              ),
              ActionChip(
                avatar: const Icon(Icons.notifications_active, size: 14, color: Colors.amberAccent),
                label: const Text('Simulate Floating Alert', style: TextStyle(fontSize: 11)),
                backgroundColor: Colors.white70,
                onPressed: () {
                  setState(() {
                    _pinnedNotification = 'LifePulse Active Guard: Shopping App Detected!';
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLiveQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Utility Launchpad',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => setState(() => _selectedNavIndex = 1),
                icon: const Icon(Icons.calculate, color: Colors.black87),
                label: const Text('Evaluate Impulse', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => setState(() => _selectedNavIndex = 2),
                icon: const Icon(Icons.add_task, color: Colors.white),
                label: const Text('Screen Clip', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF334155),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActiveGuardsList() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Active Overlay Protections',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          _buildGuardTile(
            icon: Icons.shopping_bag_outlined,
            title: 'E-Commerce Impulse Guard',
            desc: 'Prompts hourly-work calculator when cart total exceeds \$30',
            isActive: true,
          ),
          const Divider(color: Colors.white70),
          _buildGuardTile(
            icon: Icons.timer,
            title: 'Doom-Scroll Interrupt HUD',
            desc: 'Displays micro-break prompt every 25 minutes of continuous screen use',
            isActive: true,
          ),
          const Divider(color: Colors.white70),
          _buildGuardTile(
            icon: Icons.copy_all,
            title: 'Smart Screen Vault Assistant',
            desc: 'Auto-saves useful screen text snippets into floating bubble',
            isActive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildGuardTile({
    required IconData icon,
    required String title,
    required String desc,
    required bool isActive,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.tealAccent, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white, fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: const TextStyle(fontSize: 11, color: Colors.grey),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Icon(
          isActive ? Icons.check_circle : Icons.circle_outlined,
          color: isActive ? Colors.tealAccent : Colors.grey,
          size: 20,
        ),
      ],
    );
  }

  Widget _buildImpulseGuardTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.amberAccent.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.calculate, color: Colors.amberAccent),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Impulse Purchase Reality Check',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Before buying something online, calculate how many hours of your actual life you are trading away!',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Your Net Hourly Wage (\$ / hr)',
                      labelStyle: const TextStyle(color: Colors.amberAccent),
                      hintText: 'e.g. 15.00',
                      hintStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.attach_money, color: Colors.amberAccent),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.white70),
                      ),
                    ),
                    onChanged: (val) {
                      final wage = double.tryParse(val);
                      if (wage != null && wage > 0) {
                        setState(() {
                          _userHourlyWage = wage;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _itemTitleController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Product Name',
                            labelStyle: const TextStyle(color: Colors.white70),
                            hintText: 'e.g. Wireless Headphones',
                            hintStyle: const TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.white70),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 110,
                        child: TextField(
                          controller: _itemPriceController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Price (\$)',
                            labelStyle: const TextStyle(color: Colors.white70),
                            hintText: '89.99',
                            hintStyle: const TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.white70),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _addImpulseCheck,
                      icon: const Icon(Icons.shield, color: Colors.black87),
                      label: const Text(
                        'Calculate Reality Cost',
                        style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amberAccent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Impulse Evaluations',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Text(
                  '${_savedImpulses.length} Items',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (_savedImpulses.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.shopping_cart_outlined, size: 40, color: Colors.grey),
                    SizedBox(height: 8),
                    Text(
                      'No impulse checks performed yet.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _savedImpulses.length,
                itemBuilder: (ctx, idx) {
                  final item = _savedImpulses[idx];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: item.isCanceled
                            ? Colors.teal.withOpacity(0.2)
                            : Colors.amberAccent.withOpacity(0.2),
                        child: Icon(
                          item.isCanceled ? Icons.check : Icons.hourglass_bottom,
                          color: item.isCanceled ? Colors.tealAccent : Colors.amberAccent,
                        ),
                      ),
                      title: Text(
                        item.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          decoration: item.isCanceled ? TextDecoration.lineThrough : null,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        '\$${item.price.toStringAsFixed(2)} = ${item.workHoursNeeded.toStringAsFixed(1)} Work Hours',
                        style: const TextStyle(fontSize: 12, color: Colors.white70),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          item.isCanceled ? Icons.restore : Icons.cancel_outlined,
                          color: item.isCanceled ? Colors.grey : Colors.tealAccent,
                        ),
                        onPressed: () {
                          setState(() {
                            item.isCanceled = !item.isCanceled;
                            if (item.isCanceled) {
                              _dailySavedMoney += item.price.toInt();
                            } else {
                              _dailySavedMoney -= item.price.toInt();
                            }
                          });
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

  Widget _buildScreenVaultTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.screen_share, color: Colors.tealAccent),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Screen Vault & Quick Clipboard',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Keep essential info floating over your phone so you never switch tabs back and forth.',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _vaultNoteController,
                    maxLines: 2,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Paste temporary note, tracking number, code, or address...',
                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 12),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.white70),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedVaultTag,
                          dropdownColor: const Color(0xFF1E293B),
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          items: ['Quick Note', 'Password', 'Shopping', 'Address', 'Idea']
                              .map((tag) => DropdownMenuItem(value: tag, child: Text(tag)))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedVaultTag = val);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: _addVaultNote,
                        icon: const Icon(Icons.add, color: Colors.black87, size: 18),
                        label: const Text('Save Note', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.tealAccent,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Floating Screen Cards',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _vaultNotes.length,
              itemBuilder: (ctx, idx) {
                final note = _vaultNotes[idx];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.tealAccent.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                note.tag.toUpperCase(),
                                style: const TextStyle(fontSize: 10, color: Colors.tealAccent, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.push_pin_outlined, size: 18, color: Colors.amberAccent),
                                  onPressed: () {
                                    setState(() {
                                      _pinnedNotification = note.content;
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Pinned note to screen banner!')),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline, size: 18, color: Colors.grey),
                                  onPressed: () {
                                    setState(() {
                                      _vaultNotes.removeAt(idx);
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          note.content,
                          style: const TextStyle(fontSize: 13, color: Colors.white),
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

  Widget _buildEngagementHubTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.purpleAccent.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.bolt, color: Colors.purpleAccent),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Daily Screen Reality Radar',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your mindfulness momentum & habit resistance score for today.',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildRadarScore('Mindfulness', '88%', Colors.tealAccent),
                      _buildRadarScore('Impulse Shield', '94%', Colors.amberAccent),
                      _buildRadarScore('Focus Level', 'High', Colors.purpleAccent),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Interactive Reality Boosters',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: const Icon(Icons.timer_off, color: Colors.tealAccent),
                title: const Text('Simulate 60s Breathing Break', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: const Text('Triggers screen overlay to cool off online urge', style: TextStyle(fontSize: 11, color: Colors.white70)),
                trailing: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Breathing break overlay activated! Take 3 deep breaths.')),
                    );
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent),
                  child: const Text('Start', style: TextStyle(color: Colors.black)),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.psychology, color: Colors.amberAccent),
                title: const Text('Impulse Reflection Challenge', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: const Text('Answer 2 questions before purchasing anything', style: TextStyle(fontSize: 11, color: Colors.white70)),
                trailing: ElevatedButton(
                  onPressed: () {
                    _showReflectionDialog();
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.amberAccent),
                  child: const Text('Reflect', style: TextStyle(color: Colors.black)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadarScore(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }

  void _showReflectionDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Quick Self-Reflection', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const SingleChildScrollView(
          child: ListBody(
            children: [
              Text('1. Will this item matter to you in 30 days?', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 10),
              Text('2. Are you buying this out of boredom, stress, or genuine utility?', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent),
            child: const Text('Got It!', style: TextStyle(color: Colors.black)),
          )
        ],
      ),
    );
  }

  Widget _buildDraggableFloatingHUD() {
    return Positioned(
      left: _bubblePosition.dx,
      top: _bubblePosition.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _bubblePosition += details.delta;
          });
        },
        child: Material(
          color: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (_isFloatingExpanded)
                Container(
                  width: 200,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.tealAccent, width: 1.5),
                    boxShadow: const [
                      BoxShadow(color: Colors.black87, blurRadius: 10, spreadRadius: 2),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'LifePulse HUD',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                          ),
                          InkWell(
                            onTap: () => setState(() => _isFloatingExpanded = false),
                            child: const Icon(Icons.close, size: 16, color: Colors.white70),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Saved: \$$_dailySavedMoney',
                        style: const TextStyle(fontSize: 11, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Pinned Notes: ${_vaultNotes.length}',
                        style: const TextStyle(fontSize: 11, color: Colors.white70),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _isFloatingExpanded = false;
                              _selectedNavIndex = 1;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.tealAccent,
                            padding: const EdgeInsets.symmetric(vertical: 6),
                          ),
                          child: const Text('Quick Impulse Check', style: TextStyle(fontSize: 10, color: Colors.black, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              FloatingActionButton.small(
                onPressed: () {
                  setState(() {
                    _isFloatingExpanded = !_isFloatingExpanded;
                  });
                },
                backgroundColor: Colors.tealAccent,
                child: const Icon(Icons.touch_app, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }
}