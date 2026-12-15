import 'package:flutter/material.dart';

void main() {
  runApp(const OverlayIQApp());
}

class OverlayIQApp extends StatelessWidget {
  const OverlayIQApp({super.key});

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'OverlayIQ',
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
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> meState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Floating HUD System State
  bool _isOverlayEnabled = true;
  bool _showNotificationBanner = true;
  String _activeNotificationMsg = "OverlayIQ Floating Assist active in background";
  Offset _bubblePosition = const Offset(20, 150);

  // Clipboard Vault State
  final List<String> _clipboardVault = [
    "Order Ref: #TX-984210",
    "Delivery Address: 42 Palm Street, Suite 5B",
    "Discount Code: SAVE20NOW",
    "Customer Care: +1 (800) 555-0199",
  ];
  final TextEditingController _clipInputController = TextEditingController();

  // Price Comparator State
  final TextEditingController _itemAPriceController = TextEditingController(text: "12.50");
  final TextEditingController _itemAQtyController = TextEditingController(text: "500");
  final TextEditingController _itemBPriceController = TextEditingController(text: "18.00");
  final TextEditingController _itemBQtyController = TextEditingController(text: "750");

  // Sticky Notes State
  final List<Map<String, dynamic>> _stickyNotes = [
    {"text": "Confirm invoice details before wire transfer", "color": Colors.amber},
    {"text": "Compare store unit price for milk & cereal", "color": Colors.cyan},
    {"text": "Send tracking code to buyer via WhatsApp", "color": Colors.teal},
  ];
  final TextEditingController _noteInputController = TextEditingController();

  // Engagement Arcade Mini State
  int _dailyStreak = 5;
  int _microTaskCompleted = 12;

  @override
  void dispose() {
    _clipInputController.dispose();
    _itemAPriceController.dispose();
    _itemAQtyController.dispose();
    _itemBPriceController.dispose();
    _itemBQtyController.dispose();
    _noteInputController.dispose();
    super.dispose();
  }

  void _triggerFloatingAlert(String msg) {
    setState(() {
      _activeNotificationMsg = msg;
      _showNotificationBanner = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.layers, color: Colors.indigo),
            SizedBox(width: 8),
            Text(
              "OverlayIQ Hub",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isOverlayEnabled ? Icons.visibility : Icons.visibility_off,
              color: _isOverlayEnabled ? Colors.indigo : Colors.grey,
            ),
            tooltip: "Toggle Floating HUD",
            onPressed: () {
              setState(() {
                _isOverlayEnabled = !_isOverlayEnabled;
              });
              _triggerFloatingAlert(
                _isOverlayEnabled
                    ? "Floating Assist Engine Activated!"
                    : "Floating Assist Engine Paused",
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_active, color: Colors.orange),
            onPressed: () {
              _triggerFloatingAlert("Floating Notification Sync Checked!");
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Persistent Animated Notification Banner Simulation
                if (_showNotificationBanner)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade900,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.flash_on, color: Colors.amber, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _activeNotificationMsg,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            setState(() {
                              _showNotificationBanner = false;
                            });
                          },
                          child: const Icon(Icons.close, color: Colors.white70, size: 18),
                        ),
                      ],
                    ),
                  ),

                // Main Navigation Tabs Content
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex,
                    children: [
                      _buildDashboardTab(),
                      _buildClipboardVaultTab(),
                      _buildPriceComparatorTab(),
                      _buildStickyWallTab(),
                      _buildEngagementArcadeTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Interactive Draggable Floating Bubble Engine Simulation
          if (_isOverlayEnabled)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetect(
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePosition += details.delta;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.indigo.withOpacity(0.4),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        constraints: const BoxConstraints(),
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.touch_app, color: Colors.white, size: 26),
                        onPressed: () {
                          _showFloatingQuickMenu(context);
                        },
                      ),
                    ],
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
            icon: Icon(Icons.dashboard),
            label: 'HUD System',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.copy),
            label: 'Clip Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.compare_arrows),
            label: 'Compare',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.note_alt),
            label: 'Sticky Wall',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Rewards',
          ),
        ],
      ),
    );
  }

  // --- TAB 1: HUD SYSTEM DASHBOARD ---
  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.indigo.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.widgets, color: Colors.indigo, size: 32),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Screen Overlay Engine",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo,
                              ),
                            ),
                            Text(
                              "Stay productive across all mobile apps",
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _isOverlayEnabled,
                        onChanged: (val) {
                          setState(() {
                            _isOverlayEnabled = val;
                          });
                          _triggerFloatingAlert(
                            val ? "Floating HUD Enabled" : "Floating HUD Disabled",
                          );
                        },
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.check_circle, color: Colors.green, size: 16),
                        label: const Text("Display Above Apps: Granted"),
                        backgroundColor: Colors.white,
                      ),
                      Chip(
                        avatar: const Icon(Icons.check_circle, color: Colors.green, size: 16),
                        label: const Text("Floating Notifications: Ready"),
                        backgroundColor: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Quick Overlay Shortcuts",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildActionTile(
                  icon: Icons.content_copy,
                  color: Colors.blue,
                  title: "Copy Stack",
                  subtitle: "${_clipboardVault.length} Items Vaulted",
                  onTap: () => setState(() => _currentIndex = 1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildActionTile(
                  icon: Icons.calculate,
                  color: Colors.teal,
                  title: "Unit Matrix",
                  subtitle: "Live Cost Finder",
                  onTap: () => setState(() => _currentIndex = 2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildActionTile(
                  icon: Icons.push_pin,
                  color: Colors.amber.shade800,
                  title: "Float Stickies",
                  subtitle: "${_stickyNotes.length} Active Pins",
                  onTap: () => setState(() => _currentIndex = 3),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildActionTile(
                  icon: Icons.bolt,
                  color: Colors.deepPurple,
                  title: "Quick HUD Alert",
                  subtitle: "Simulate Popup",
                  onTap: () => _triggerFloatingAlert("Live Quick Notification Triggered!"),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Daily User Engagement",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Chip(
                        label: Text("Streak: $_dailyStreak Days"),
                        backgroundColor: Colors.amber.shade100,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: 0.75,
                    backgroundColor: Colors.grey.shade200,
                    color: Colors.indigo,
                    minHeight: 8,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "You solved $_microTaskCompleted micro-tasks today using floating overlays!",
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: color,
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 2: CLIPBOARD VAULT ---
  Widget _buildClipboardVaultTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _clipInputController,
                  decoration: const InputDecoration(
                    hintText: "Add snippet to floating clipboard...",
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.all(14),
                ),
                onPressed: () {
                  if (_clipInputController.text.trim().isNotEmpty) {
                    setState(() {
                      _clipboardVault.insert(0, _clipInputController.text.trim());
                      _clipInputController.clear();
                    });
                    _triggerFloatingAlert("Snippet added to Floating Clip Stack!");
                  }
                },
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Multi-Copy Stack",
                style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
              ),
              Text(
                "${_clipboardVault.length} Items",
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _clipboardVault.isEmpty
                ? const Center(child: Text("Clipboard vault is empty"))
                : ListView.builder(
                    itemCount: _clipboardVault.length,
                    itemBuilder: (context, index) {
                      final item = _clipboardVault[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Colors.indigoAccent,
                            child: Icon(Icons.copy, color: Colors.white, size: 18),
                          ),
                          title: Text(
                            item,
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.content_copy, color: Colors.indigo, size: 20),
                                onPressed: () {
                                  _triggerFloatingAlert("Copied to device clipboard: $item");
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                                onPressed: () {
                                  setState(() {
                                    _clipboardVault.removeAt(index);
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
    );
  }

  // --- TAB 3: PRICE COMPARATOR MATRIX ---
  Widget _buildPriceComparatorTab() {
    double priceA = double.tryParse(_itemAPriceController.text) ?? 0.0;
    double qtyA = double.tryParse(_itemAQtyController.text) ?? 1.0;
    double priceB = double.tryParse(_itemBPriceController.text) ?? 0.0;
    double qtyB = double.tryParse(_itemBQtyController.text) ?? 1.0;

    double unitCostA = qtyA > 0 ? priceA / qtyA : 0.0;
    double unitCostB = qtyB > 0 ? priceB / qtyB : 0.0;

    bool isABetter = unitCostA < unitCostB && unitCostA > 0;
    bool isBBetter = unitCostB < unitCostA && unitCostB > 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Live Unit Price & Value Calculator",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Compare real values while shopping or browsing inside apps",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // Option A Box
          Card(
            color: isABetter ? Colors.green.shade50 : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: isABetter ? Colors.green : Colors.grey.shade300,
                width: isABetter ? 2 : 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Item Package A",
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                      ),
                      if (isABetter)
                        Chip(
                          label: const Text("Best Deal!"),
                          backgroundColor: Colors.green,
                          labelStyle: const TextStyle(color: Colors.white, fontSize: 10),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _itemAPriceController,
                          keyboardType: TextInputType.number,
                          onChanged: (v) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: "Price (\$)",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _itemAQtyController,
                          keyboardType: TextInputType.number,
                          onChanged: (v) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: "Quantity (g/ml/pcs)",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Unit Cost: \$${unitCostA.toStringAsFixed(4)} per unit",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Option B Box
          Card(
            color: isBBetter ? Colors.green.shade50 : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: isBBetter ? Colors.green : Colors.grey.shade300,
                width: isBBetter ? 2 : 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Item Package B",
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                      ),
                      if (isBBetter)
                        Chip(
                          label: const Text("Best Deal!"),
                          backgroundColor: Colors.green,
                          labelStyle: const TextStyle(color: Colors.white, fontSize: 10),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _itemBPriceController,
                          keyboardType: TextInputType.number,
                          onChanged: (v) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: "Price (\$)",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _itemBQtyController,
                          keyboardType: TextInputType.number,
                          onChanged: (v) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: "Quantity (g/ml/pcs)",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Unit Cost: \$${unitCostB.toStringAsFixed(4)} per unit",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.indigo.shade900,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Icon(Icons.lightbulb, color: Colors.amber, size: 28),
                const SizedBox(height: 6),
                Text(
                  isABetter
                      ? "Item A saves you ${((1 - (unitCostA / (unitCostB == 0 ? 1 : unitCostB))) * 100).toStringAsFixed(1)}% compared to Item B!"
                      : isBBetter
                          ? "Item B saves you ${((1 - (unitCostB / (unitCostA == 0 ? 1 : unitCostA))) * 100).toStringAsFixed(1)}% compared to Item A!"
                          : "Enter valid prices and quantities to calculate recommendation.",
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- TAB 4: STICKY WALL ---
  Widget _buildStickyWallTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _noteInputController,
                  decoration: const InputDecoration(
                    hintText: "Create floating sticky note...",
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.all(14),
                ),
                onPressed: () {
                  if (_noteInputController.text.trim().isNotEmpty) {
                    setState(() {
                      _stickyNotes.add({
                        "text": _noteInputController.text.trim(),
                        "color": Colors.amber,
                      });
                      _noteInputController.clear();
                    });
                    _triggerFloatingAlert("Floating Note Pinned!");
                  }
                },
                child: const Icon(Icons.push_pin, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.1,
              ),
              itemCount: _stickyNotes.length,
              itemBuilder: (context, index) {
                final note = _stickyNotes[index];
                return Card(
                  color: (note["color"] as Color).withOpacity(0.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: (note["color"] as Color)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.pin_end, color: note["color"] as Color, size: 20),
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                              icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                              onPressed: () {
                                setState(() {
                                  _stickyNotes.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Text(
                              note["text"],
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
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
    );
  }

  // --- TAB 5: ENGAGEMENT REWARDS & ARCADE ---
  Widget _buildEngagementArcadeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.deepPurple,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Icon(Icons.stars, color: Colors.amber, size: 40),
                  const SizedBox(height: 8),
                  const Text(
                    "Floating Micro-Assistant Points",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Stay active using floating shortcuts & level up your efficiency status",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatColumn("Active Streak", "$_dailyStreak Days"),
                      _buildStatColumn("Completed Tasks", "$_microTaskCompleted"),
                      _buildStatColumn("Level Status", "PRO HUD"),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Quick 30-Second Micro-Focus Pause",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Take a rapid visual break between multi-tasking",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.amber,
                child: Icon(Icons.touch_app, color: Colors.white),
              ),
              title: const Text("Tap Reflex Challenge"),
              subtitle: const Text("Boost focus during long screen sessions"),
              trailing: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _microTaskCompleted++;
                  });
                  _triggerFloatingAlert("Reflex Score +10! Tasks Completed: $_microTaskCompleted");
                },
                child: const Text("Play Micro"),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.teal,
                child: Icon(Icons.share, color: Colors.white),
              ),
              title: const Text("Share OverlayIQ"),
              subtitle: const Text("Invite friends to boost team screen productivity"),
              trailing: IconButton(
                icon: const Icon(Icons.share, color: Colors.indigo),
                onPressed: () {
                  _triggerFloatingAlert("Share link copied to clipboard!");
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 11),
        ),
      ],
    );
  }

  // --- FLOATING QUICK ACTION MODAL ---
  void _showFloatingQuickMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Text(
                "OverlayIQ Floating Mini-Menu",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.copy, color: Colors.indigo),
                title: const Text("Quick Copy Last Vault Snippet"),
                onTap: () {
                  Navigator.pop(ctx);
                  if (_clipboardVault.isNotEmpty) {
                    _triggerFloatingAlert("Copied: ${_clipboardVault.first}");
                  } else {
                    _triggerFloatingAlert("Clipboard vault is empty!");
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.compare_arrows, color: Colors.teal),
                title: const Text("Instant Price Calculator"),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() => _currentIndex = 2);
                },
              ),
              ListTile(
                leading: const Icon(Icons.push_pin, color: Colors.amber),
                title: const Text("Pin Floating Quick Note"),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() => _currentIndex = 3);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}