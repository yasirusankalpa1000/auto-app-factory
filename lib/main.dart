import 'package:flutter/material.dart';

void main() {
  runApp(const OmniHudApp());
}

class OmniHudApp extends StatelessWidget {
  const OmniHudApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniHUD Utility',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFF12181F),
        colorScheme: const ColorScheme.dark(
          primary: Colors.teal,
          secondary: Colors.amber,
          surface: Color(0xFF1E2732),
          background: Color(0xFF12181F),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E2732),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class ClipItem {
  final String id;
  final String text;
  final String category;
  final DateTime timestamp;

  ClipItem({
    required this.id,
    required this.text,
    required this.category,
    required this.timestamp,
  });
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  // Floating Bubble Overlay Position State
  double _bubbleX = 20.0;
  double _bubbleY = 120.0;
  bool _isBubbleActive = true;
  bool _isHudExpanded = false;

  // User Settings State
  double _hourlyWage = 25.0;

  // Shared Clipboard Snips
  final List<ClipItem> _snips = [
    ClipItem(
      id: '1',
      text: 'WiFi Key: TechZone_5G_Guest#99',
      category: 'Password',
      timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
    ClipItem(
      id: '2',
      text: 'Shipping Address: 742 Evergreen Terrace, Sector 7',
      category: 'Address',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  void _addSnip(String text, String category) {
    setState(() {
      _snips.insert(
        0,
        ClipItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: text,
          category: category,
          timestamp: DateTime.now(),
        ),
      );
    });
  }

  void _deleteSnip(String id) {
    setState(() {
      _snips.removeWhere((item) => item.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    final List<Widget> pages = [
      _buildFloatingHudControlTab(),
      _buildImpulseGuardTab(),
      _buildBillSplitterTab(),
      _buildClipboardVaultTab(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          // Main Body Page
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: pages,
            ),
          ),

          // SIMULATED SYSTEM FLOATING BUBBLE OVERLAY HUD
          if (_isBubbleActive)
            Positioned(
              left: _bubbleX,
              top: _bubbleY,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _bubbleX += details.delta.dx;
                    _bubbleY += details.delta.dy;
                    // Clamp to screen bounds
                    _bubbleX = _bubbleX.clamp(0.0, screenSize.width - 60.0);
                    _bubbleY = _bubbleY.clamp(40.0, screenSize.height - 120.0);
                  });
                },
                onTap: () {
                  setState(() {
                    _isHudExpanded = !_isHudExpanded;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _isHudExpanded ? const Color(0xFF2C3E50) : Colors.teal,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(color: Colors.white70, width: 2),
                  ),
                  child: Icon(
                    _isHudExpanded ? Icons.close : Icons.widgets,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),

          // EXPANDED QUICK-HUD TOOL BAR (Simulating Display-Over-Apps Utility)
          if (_isBubbleActive && _isHudExpanded)
            Positioned(
              left: (_bubbleX > screenSize.width / 2) ? null : _bubbleX + 60,
              right: (_bubbleX > screenSize.width / 2) ? (screenSize.width - _bubbleX + 10) : null,
              top: _bubbleY,
              child: Container(
                width: 220,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E2732),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.6),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  border: Border.all(color: Colors.teal.withOpacity(0.5), width: 1.5),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.flash_on, color: Colors.amber, size: 16),
                        SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'OmniHUD Floating Bar',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white70),
                    _buildHudQuickAction(
                      icon: Icons.shopping_bag,
                      label: 'Quick Cost Evaluation',
                      onTap: () {
                        setState(() {
                          _currentIndex = 1;
                          _isHudExpanded = false;
                        });
                      },
                    ),
                    _buildHudQuickAction(
                      icon: Icons.calculate,
                      label: 'Instant Bill Split',
                      onTap: () {
                        setState(() {
                          _currentIndex = 2;
                          _isHudExpanded = false;
                        });
                      },
                    ),
                    _buildHudQuickAction(
                      icon: Icons.content_copy,
                      label: 'Quick Snip Snapper',
                      onTap: () {
                        setState(() {
                          _currentIndex = 3;
                          _isHudExpanded = false;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF151C24),
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'HUD Center'),
          BottomNavigationBarItem(icon: Icon(Icons.shield), label: 'Impulse Guard'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Bill Split'),
          BottomNavigationBarItem(icon: Icon(Icons.paste), label: 'Snip Vault'),
        ],
      ),
    );
  }

  Widget _buildHudQuickAction({required IconData icon, required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 4.0),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.tealAccent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 11, color: Colors.white70),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= TAB 1: HUD CONTROL CENTER =================
  Widget _buildFloatingHudControlTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.widgets, color: Colors.teal, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'OmniHUD Control Center',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Active Screen Overlay & Permissions',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Overlay Permission Banner Card
          Card(
            color: const Color(0xFF1E2732),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'Floating Screen Overlay',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Switch(
                        value: _isBubbleActive,
                        activeColor: Colors.teal,
                        onChanged: (val) {
                          setState(() {
                            _isBubbleActive = val;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Allows OmniHUD to sit quietly on your screen while browsing shopping sites, social apps, or bill split situations.',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: Icon(
                          _isBubbleActive ? Icons.check_circle : Icons.warning,
                          color: _isBubbleActive ? Colors.green : Colors.amber,
                          size: 16,
                        ),
                        label: Text(
                          _isBubbleActive ? 'Overlay Active' : 'Overlay Disabled',
                          style: const TextStyle(fontSize: 11),
                        ),
                        backgroundColor: Colors.black87,
                      ),
                      const Chip(
                        avatar: Icon(Icons.security, color: Colors.blue, size: 16),
                        label: Text('Privacy Safe (Local)', style: TextStyle(fontSize: 11)),
                        backgroundColor: Colors.black87,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Hourly Wage Settings Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your Hourly Wage Baseline',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Used to calculate how many real hours of your work life an item or impulse purchase costs.',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Current Baseline: \$${_hourlyWage.toStringAsFixed(2)} / hr',
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.amber),
                        ),
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: _showWageEditDialog,
                        icon: const Icon(Icons.edit, size: 16),
                        label: const Text('Edit Wage'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Active Statistics Overview
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daily HUD Activity',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatBox(
                          title: 'Saved Snips',
                          value: '${_snips.length}',
                          icon: Icons.content_copy,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatBox(
                          title: 'Impulse Checks',
                          value: '14 Today',
                          icon: Icons.shield,
                          color: Colors.amber,
                        ),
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

  Widget _buildStatBox({required String title, required String value, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }

  void _showWageEditDialog() {
    final controller = TextEditingController(text: _hourlyWage.toStringAsFixed(2));
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E2732),
        title: const Text('Set Net Hourly Wage'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter what you earn per hour after tax to evaluate real-life work cost.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                prefixText: '\$ ',
                labelText: 'Hourly Rate',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              final val = double.tryParse(controller.text);
              if (val != null && val > 0) {
                setState(() => _hourlyWage = val);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save Rate', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ================= TAB 2: IMPULSE GUARD (WORK-HOUR EVALUATOR) =================
  Widget _buildImpulseGuardTab() {
    return const ImpulseGuardView();
  }

  // ================= TAB 3: DYNAMIC GROUP BILL SPLITTER =================
  Widget _buildBillSplitterTab() {
    return const BillSplitterView();
  }

  // ================= TAB 4: SMART CLIPBOARD SNIP VAULT =================
  Widget _buildClipboardVaultTab() {
    return ClipboardVaultView(
      snips: _snips,
      onAddSnip: _addSnip,
      onDeleteSnip: _deleteSnip,
    );
  }
}

// =========================================================================
// IMPULSE GUARD COMPONENT
// =========================================================================
class ImpulseGuardView extends StatefulWidget {
  const ImpulseGuardView({Key? key}) : super(key: key);

  @override
  State<ImpulseGuardView> createState() => _ImpulseGuardViewState();
}

class _ImpulseGuardViewState extends State<ImpulseGuardView> {
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _usageController = TextEditingController();

  double _hourlyWage = 25.0; // Default or sync
  double _itemPrice = 0.0;
  int _expectedUses = 1;
  String _itemName = '';
  bool _evaluated = false;

  void _calculateImpulseScore() {
    final price = double.tryParse(_priceController.text) ?? 0.0;
    final uses = int.tryParse(_usageController.text) ?? 1;

    setState(() {
      _itemPrice = price;
      _expectedUses = uses > 0 ? uses : 1;
      _itemName = _itemController.text.trim().isEmpty ? 'Selected Item' : _itemController.text.trim();
      _evaluated = price > 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double workHoursNeeded = _hourlyWage > 0 ? (_itemPrice / _hourlyWage) : 0.0;
    final double costPerUse = _expectedUses > 0 ? (_itemPrice / _expectedUses) : _itemPrice;

    String riskLevel = 'LOW';
    Color riskColor = Colors.green;
    String adviceText = 'This is a reasonable purchase relative to your work effort.';

    if (workHoursNeeded > 40) {
      riskLevel = 'EXTREME';
      riskColor = Colors.redAccent;
      adviceText = 'Warning: This item costs more than a full 40-hour work week! Sleep on it for 72 hours.';
    } else if (workHoursNeeded > 12) {
      riskLevel = 'HIGH';
      riskColor = Colors.orangeAccent;
      adviceText = 'High work-effort investment. Ask yourself if you will use this weekly.';
    } else if (workHoursNeeded > 4) {
      riskLevel = 'MEDIUM';
      riskColor = Colors.amber;
      adviceText = 'Moderate effort cost. Make sure it isn\'t an impulsive trend purchase.';
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.shield, color: Colors.amber, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Impulse Guard Evaluator',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Convert prices into actual labor hours',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Inputs Card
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
                    controller: _itemController,
                    decoration: const InputDecoration(
                      labelText: 'Item / Product Name',
                      hintText: 'e.g., Wireless Headphones',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _priceController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
                            prefixText: '\$ ',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _usageController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Est. Total Uses',
                            hintText: 'e.g., 100 times',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _calculateImpulseScore,
                      icon: const Icon(Icons.analytics),
                      label: const Text('Calculate Labor Cost & Risk', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (_evaluated) ...[
            const SizedBox(height: 20),
            Card(
              color: const Color(0xFF1E2732),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: riskColor, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _itemName,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: riskColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: riskColor),
                          ),
                          child: Text(
                            '$riskLevel RISK',
                            style: TextStyle(color: riskColor, fontWeight: FontWeight.bold, fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24, color: Colors.white70),

                    // Metrics Grid
                    Row(
                      children: [
                        Expanded(
                          child: _buildMetricCard(
                            label: 'Work Hours Cost',
                            value: '${workHoursNeeded.toStringAsFixed(1)} hrs',
                            subText: 'at \$${_hourlyWage.toStringAsFixed(0)}/hr baseline',
                            icon: Icons.schedule,
                            iconColor: Colors.teal,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildMetricCard(
                            label: 'Cost Per Use',
                            value: '\$${costPerUse.toStringAsFixed(2)}',
                            subText: 'over $_expectedUses uses',
                            icon: Icons.repeat,
                            iconColor: Colors.amber,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.lightbulb, color: riskColor, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              adviceText,
                              style: const TextStyle(fontSize: 12, color: Colors.white70),
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildMetricCard({
    required String label,
    required String value,
    required String subText,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white70),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(subText, style: const TextStyle(fontSize: 10, color: Colors.white70), overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

// =========================================================================
// GROUP BILL SPLITTER COMPONENT
// =========================================================================
class BillSplitterView extends StatefulWidget {
  const BillSplitterView({Key? key}) : super(key: key);

  @override
  State<BillSplitterView> createState() => _BillSplitterViewState();
}

class _BillSplitterViewState extends State<BillSplitterView> {
  final TextEditingController _totalAmountController = TextEditingController();
  final TextEditingController _customTipController = TextEditingController();

  double _totalAmount = 0.0;
  int _peopleCount = 2;
  double _tipPercentage = 15.0;
  double _taxPercentage = 8.0;

  void _calculateSplit() {
    final amount = double.tryParse(_totalAmountController.text) ?? 0.0;
    setState(() {
      _totalAmount = amount;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double taxAmount = _totalAmount * (_taxPercentage / 100);
    final double tipAmount = _totalAmount * (_tipPercentage / 100);
    final double grandTotal = _totalAmount + taxAmount + tipAmount;
    final double perPerson = _peopleCount > 0 ? (grandTotal / _peopleCount) : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.receipt_long, color: Colors.blue, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Group Bill & Tip Splitter',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Fast, zero-friction dining & bill calculations',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Total Input Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _totalAmountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (val) => _calculateSplit(),
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal),
                    decoration: const InputDecoration(
                      labelText: 'Subtotal Amount',
                      prefixText: '\$ ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // People Count Slider / Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Split Between:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          IconButton(
                            onPressed: _peopleCount > 1
                                ? () {
                                    setState(() => _peopleCount--);
                                  }
                                : null,
                            icon: const Icon(Icons.remove_circle_outline),
                            color: Colors.teal,
                          ),
                          Text(
                            '$_peopleCount People',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() => _peopleCount++);
                            },
                            icon: const Icon(Icons.add_circle_outline),
                            color: Colors.teal,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Tip Selector
                  const Text('Tip Percentage:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [10, 15, 18, 20, 25].map((tipRate) {
                      final isSelected = _tipPercentage == tipRate.toDouble();
                      return ChoiceChip(
                        label: Text('$tipRate%'),
                        selected: isSelected,
                        selectedColor: Colors.teal,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() => _tipPercentage = tipRate.toDouble());
                          }
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Result Summary Card
          Card(
            color: const Color(0xFF1E2732),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.teal, width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text('EACH PERSON PAYS', style: TextStyle(fontSize: 12, color: Colors.grey, letterSpacing: 1.2)),
                  const SizedBox(height: 6),
                  FittedBox(
                    child: Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                    ),
                  ),
                  const Divider(height: 24, color: Colors.white70),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Subtotal:', style: TextStyle(color: Colors.grey)),
                      Text('\$${_totalAmount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Estimated Tax ($_taxPercentage%):', style: const TextStyle(color: Colors.grey)),
                      Text('\$${taxAmount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tip (${_tipPercentage.toStringAsFixed(0)}%):', style: const TextStyle(color: Colors.grey)),
                      Text('\$${tipAmount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const Divider(height: 20, color: Colors.white70),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Grand Total:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('\$${grandTotal.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.amber)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.tealAccent,
                        side: const BorderSide(color: Colors.tealAccent),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Copied: Grand Total \$${grandTotal.toStringAsFixed(2)} | \$${perPerson.toStringAsFixed(2)} per person for $_peopleCount people.',
                            ),
                            backgroundColor: Colors.teal,
                          ),
                        );
                      },
                      icon: const Icon(Icons.share, size: 16),
                      label: const Text('Copy Payment Breakdown Summary'),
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
}

// =========================================================================
// SMART CLIPBOARD SNIP VAULT COMPONENT
// =========================================================================
class ClipboardVaultView extends StatefulWidget {
  final List<ClipItem> snips;
  final Function(String text, String category) onAddSnip;
  final Function(String id) onDeleteSnip;

  const ClipboardVaultView({
    Key? key,
    required this.snips,
    required this.onAddSnip,
    required this.onDeleteSnip,
  }) : super(key: key);

  @override
  State<ClipboardVaultView> createState() => _ClipboardVaultViewState();
}

class _ClipboardVaultViewState extends State<ClipboardVaultView> {
  final TextEditingController _snipController = TextEditingController();
  String _selectedCategory = 'General';

  final List<String> _categories = ['General', 'Password', 'Address', 'Link', 'Price'];

  void _submitSnip() {
    final text = _snipController.text.trim();
    if (text.isNotEmpty) {
      widget.onAddSnip(text, _selectedCategory);
      _snipController.clear();
      FocusScope.of(context).unfocus();
    }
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
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.paste, color: Colors.indigoAccent, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Smart Snip Vault',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Keep quick reference text safe & ready',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Add New Snip Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Create Quick Snip', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _snipController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: 'Paste text snippet, serial key, or shopping reference...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedCategory,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          ),
                          items: _categories.map((cat) {
                            return DropdownMenuItem(value: cat, child: Text(cat));
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedCategory = val);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        onPressed: _submitSnip,
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('Save'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Your Saved Snips',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          if (widget.snips.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 30.0),
              child: Center(
                child: Text('No saved snips yet. Add one above!', style: TextStyle(color: Colors.grey)),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.snips.length,
              itemBuilder: (context, index) {
                final item = widget.snips[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    title: Text(
                      item.text,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.teal.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              item.category,
                              style: const TextStyle(fontSize: 10, color: Colors.tealAccent),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            '${item.timestamp.hour}:${item.timestamp.minute.toString().padLeft(2, '0')}',
                            style: const TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.copy, color: Colors.teal, size: 20),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Copied snip to clipboard!'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                          onPressed: () => widget.onDeleteSnip(item.id),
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