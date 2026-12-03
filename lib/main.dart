import 'package:flutter/material.dart';

void main() {
  runApp(const OmniDeckApp());
}

class OmniDeckApp extends StatelessWidget {
  const OmniDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniDeck Floating Utility',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFA5B4FC), // light indigo backdrop tint
      ),
      home: const MainHomeScreen(),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  // Floating Overlay Bubble Position
  double _floatingX = 20.0;
  double _floatingY = 150.0;
  bool _isFloatingOpen = false;
  String _activeFloatingTool = 'Quick Note';

  // Floating Note State
  final TextEditingController _floatingNoteController = TextEditingController();
  String _savedFloatingNote = "Tap to edit floating quick memo...";

  // Shopping Compare Controllers
  final TextEditingController _prodAQtyController = TextEditingController(text: "250");
  final TextEditingController _prodAPriceController = TextEditingController(text: "4.99");
  final TextEditingController _prodBQtyController = TextEditingController(text: "400");
  final TextEditingController _prodBPriceController = TextEditingController(text: "7.20");
  String _compareResult = "Enter prices and quantities above to compare value.";
  String _bestDealTag = "";

  // Quick Vault State
  final List<Map<String, String>> _vaultItems = [
    {"title": "Home Address", "content": "1248 Skyline Blvd, Suite 400, NY 10001", "cat": "Personal"},
    {"title": "Business Email", "content": "support@omnideck-app.com", "cat": "Work"},
    {"title": "Standard Reply", "content": "Thanks for your inquiry! I will get back to you shortly.", "cat": "Templates"},
    {"title": "Wi-Fi Guest Password", "content": "GuestPass2025!#", "cat": "Personal"},
  ];
  final TextEditingController _vaultTitleController = TextEditingController();
  final TextEditingController _vaultContentController = TextEditingController();

  // Stats / Gamification
  int _toolsUsedCount = 14;
  int _moneySavedCents = 1850;

  @override
  void dispose() {
    _floatingNoteController.dispose();
    _prodAQtyController.dispose();
    _prodAPriceController.dispose();
    _prodBQtyController.dispose();
    _prodBPriceController.dispose();
    _vaultTitleController.dispose();
    _vaultContentController.dispose();
    super.dispose();
  }

  void _calculateBestDeal() {
    final qtyA = double.tryParse(_prodAQtyController.text) ?? 0;
    final priceA = double.tryParse(_prodAPriceController.text) ?? 0;
    final qtyB = double.tryParse(_prodBQtyController.text) ?? 0;
    final priceB = double.tryParse(_prodBPriceController.text) ?? 0;

    if (qtyA <= 0 || priceA <= 0 || qtyB <= 0 || priceB <= 0) {
      setState(() {
        _compareResult = "Please enter valid quantities and prices greater than zero.";
        _bestDealTag = "";
      });
      return;
    }

    final unitCostA = priceA / qtyA;
    final unitCostB = priceB / qtyB;

    if (unitCostA < unitCostB) {
      final diffPercent = (((unitCostB - unitCostA) / unitCostB) * 100).toStringAsFixed(1);
      final savings = ((unitCostB * qtyA) - priceA).toStringAsFixed(2);
      setState(() {
        _compareResult = "Option A is $diffPercent% cheaper!\nUnit Rate: \$${unitCostA.toStringAsFixed(4)} per unit.\nEstimated Savings: \$${savings}.";
        _bestDealTag = "OPTION A IS BETTER";
        _moneySavedCents += (double.parse(savings) * 100).toInt();
      });
    } else if (unitCostB < unitCostA) {
      final diffPercent = (((unitCostA - unitCostB) / unitCostA) * 100).toStringAsFixed(1);
      final savings = ((unitCostA * qtyB) - priceB).toStringAsFixed(2);
      setState(() {
        _compareResult = "Option B is $diffPercent% cheaper!\nUnit Rate: \$${unitCostB.toStringAsFixed(4)} per unit.\nEstimated Savings: \$${savings}.";
        _bestDealTag = "OPTION B IS BETTER";
        _moneySavedCents += (double.parse(savings) * 100).toInt();
      });
    } else {
      setState(() {
        _compareResult = "Both options have equal unit value (\$${unitCostA.toStringAsFixed(4)} / unit).";
        _bestDealTag = "EQUAL VALUE";
      });
    }
  }

  void _addNewVaultItem() {
    if (_vaultTitleController.text.trim().isEmpty || _vaultContentController.text.trim().isEmpty) return;
    setState(() {
      _vaultItems.insert(0, {
        "title": _vaultTitleController.text.trim(),
        "content": _vaultContentController.text.trim(),
        "cat": "Custom",
      });
      _vaultTitleController.clear();
      _vaultContentController.clear();
      _toolsUsedCount++;
    });
    Navigator.of(context).pop();
  }

  void _showAddVaultDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Add Quick Snippet", style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _vaultTitleController,
              decoration: const InputDecoration(
                labelText: "Snippet Title",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _vaultContentController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Content / Text Snippet",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: _addNewVaultItem,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
            child: const Text("Save Snippet"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.widgets, color: Colors.indigo),
            SizedBox(width: 8),
            Text(
              "OmniDeck HUD",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.indigo.shade200),
            ),
            child: Row(
              children: [
                const Icon(Icons.stars, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(
                  "\$${(_moneySavedCents / 100).toStringAsFixed(2)} Saved",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.indigo),
                ),
              ],
            ),
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          // Main Body Screens
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                _buildFloatingControlTab(),
                _buildPriceComparatorTab(),
                _buildQuickVaultTab(),
                _buildEngagementStatsTab(),
              ],
            ),
          ),

          // Simulated Interactive Floating Overlay Bubble
          Positioned(
            left: _floatingX,
            top: _floatingY,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _floatingX += details.delta.dx;
                  _floatingY += details.delta.dy;
                  // Clamp to screen bounds
                  if (_floatingX < 0) _floatingX = 0;
                  if (_floatingX > screenSize.width - 70) _floatingX = screenSize.width - 70;
                  if (_floatingY < 50) _floatingY = 50;
                  if (_floatingY > screenSize.height - 150) _floatingY = screenSize.height - 150;
                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isFloatingOpen = !_isFloatingOpen;
                        _toolsUsedCount++;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(60),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        _isFloatingOpen ? Icons.close : Icons.apps,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),

                  // Floating Expansion Window
                  if (_isFloatingOpen) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: 260,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(50),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                        border: Border.all(color: Colors.indigo.shade100, width: 2),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                child: Text(
                                  "Floating Quick HUD",
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.indigo),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => setState(() => _isFloatingOpen = false),
                                child: const Icon(Icons.close, size: 18, color: Colors.grey),
                              ),
                            ],
                          ),
                          const Divider(height: 12),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAxisAlignment.center,
                            children: [
                              _buildMiniChip("Quick Note", Icons.edit),
                              _buildMiniChip("Calculator", Icons.calculate),
                              _buildMiniChip("Clipboard", Icons.content_copy),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (_activeFloatingTool == 'Quick Note') ...[
                            Text(
                              _savedFloatingNote,
                              style: const TextStyle(fontSize: 12, color: Colors.black87),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            TextField(
                              controller: _floatingNoteController,
                              style: const TextStyle(fontSize: 12),
                              decoration: InputDecoration(
                                hintText: "Type floating note...",
                                isDense: true,
                                border: const OutlineInputBorder(),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, size: 16),
                                  onPressed: () {
                                    if (_floatingNoteController.text.isNotEmpty) {
                                      setState(() {
                                        _savedFloatingNote = _floatingNoteController.text;
                                        _floatingNoteController.clear();
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                          ] else if (_activeFloatingTool == 'Calculator') ...[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Quick Math Helper", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      _currentIndex = 1; // Switch to Compare tab
                                      _isFloatingOpen = false;
                                    });
                                  },
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    minimumSize: Size.zero,
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: const Text("Open Comparator", style: TextStyle(fontSize: 10)),
                                ),
                              ],
                            ),
                          ] else ...[
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Vault Shortcut:", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                Text(
                                  _vaultItems.isNotEmpty ? "${_vaultItems.first['title']}: ${_vaultItems.first['content']}" : "No vault items",
                                  style: const TextStyle(fontSize: 11, color: Colors.black87),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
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
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Floating HUD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Price Compare',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: 'Quick Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.stars),
            label: 'Activity & Stats',
          ),
        ],
      ),
    );
  }

  Widget _buildMiniChip(String label, IconData icon) {
    final isSelected = _activeFloatingTool == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeFloatingTool = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.indigo : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: isSelected ? Colors.white : Colors.black87),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: Floating HUD Controller & Screen Assistant
  Widget _buildFloatingControlTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo, Colors.indigo.shade800],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.indigo.withAlpha(60), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.notifications_active, color: Colors.amber, size: 24),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Smart Floating Overlay Active",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "Drag the blue bubble anywhere on screen to keep your quick notes, calculators, and text vault floating over all app operations!",
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                  softWrap: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            "Floating Control Shortcuts",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 12),

          // Utility Cards Grid Simulation
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildControlCard(
                    title: "Instant Compare",
                    subtitle: "Compare unit prices side-by-side while shopping",
                    icon: Icons.shopping_cart,
                    badgeColor: Colors.teal,
                    onTap: () => setState(() => _currentIndex = 1),
                  ),
                  _buildControlCard(
                    title: "Quick Text Vault",
                    subtitle: "Copy frequent addresses, templates & info",
                    icon: Icons.content_copy,
                    badgeColor: Colors.purple,
                    onTap: () => setState(() => _currentIndex = 2),
                  ),
                  _buildControlCard(
                    title: "Floating Scratchpad",
                    subtitle: "Keep quick temporary thoughts pinned",
                    icon: Icons.edit_note,
                    badgeColor: Colors.orange,
                    onTap: () {
                      setState(() {
                        _isFloatingOpen = true;
                        _activeFloatingTool = "Quick Note";
                      });
                    },
                  ),
                  _buildControlCard(
                    title: "Impulse Saver",
                    subtitle: "Log money saved from micro-decisions",
                    icon: Icons.monetization_on,
                    badgeColor: Colors.green,
                    onTap: () => setState(() => _currentIndex = 3),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),

          // Floating Assistant Status Widget
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Overlay Companion Status",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    Icon(Icons.check_circle, color: Colors.green, size: 20),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "• Display Over Apps: Enabled (Simulated)\n• Smart Notification Trigger: Active\n• Background Micro-Session: Running",
                  style: TextStyle(color: Colors.black87, fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color badgeColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 165,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 6, offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: badgeColor.withAlpha(30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: badgeColor, size: 22),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: Smart Price & Deal Comparator
  Widget _buildPriceComparatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Value-for-Money Comparator",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 4),
          const Text(
            "Solve store price tricks instantly! Compare two products by weight, count, or volume to find the real deal.",
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
          const SizedBox(height: 16),

          // Option A & B Cards Side-by-Side
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product A
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.indigo.shade100),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "OPTION A",
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo, fontSize: 13),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _prodAQtyController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(fontSize: 13),
                        decoration: const InputDecoration(
                          labelText: "Quantity (g/ml/pcs)",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _prodAPriceController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        style: const TextStyle(fontSize: 13),
                        decoration: const InputDecoration(
                          labelText: "Price (\$)",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Product B
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.teal.shade100),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "OPTION B",
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontSize: 13),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _prodBQtyController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(fontSize: 13),
                        decoration: const InputDecoration(
                          labelText: "Quantity (g/ml/pcs)",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _prodBPriceController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        style: const TextStyle(fontSize: 13),
                        decoration: const InputDecoration(
                          labelText: "Price (\$)",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Compare Action Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                _calculateBestDeal();
                setState(() {
                  _toolsUsedCount++;
                });
              },
              icon: const Icon(Icons.calculate),
              label: const Text("Calculate Best Value", style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Result Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_bestDealTag.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _bestDealTag,
                      style: TextStyle(color: Colors.green.shade900, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                Text(
                  _compareResult,
                  style: const TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w500, height: 1.4),
                  softWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: Quick Text & Clipboard Vault
  Widget _buildQuickVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  "Quick-Copy Vault",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _showAddVaultDialog,
                icon: const Icon(Icons.add, size: 18),
                label: const Text("Add Snippet"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            "Store frequently used addresses, accounts, and templates for 1-tap instant reference.",
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _vaultItems.length,
            itemBuilder: (context, index) {
              final item = _vaultItems[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.content_copy, color: Colors.indigo, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  item["title"] ?? "",
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  item["cat"] ?? "",
                                  style: const TextStyle(fontSize: 10, color: Colors.black87),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item["content"] ?? "",
                            style: const TextStyle(fontSize: 12, color: Colors.black87),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey, size: 20),
                      onPressed: () {
                        setState(() {
                          _vaultItems.removeAt(index);
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 4: Activity & Monetization Engagement Stats
  Widget _buildEngagementStatsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Daily Engagement & Impact",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 4),
          const Text(
            "Track how much micro-time and money OmniDeck saves you every day.",
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
          const SizedBox(height: 16),

          // Stat Cards Row
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.indigo.shade100),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.touch_app, color: Colors.indigo, size: 28),
                      const SizedBox(height: 8),
                      Text(
                        "$_toolsUsedCount",
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo),
                      ),
                      const Text(
                        "HUD Interactions",
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.teal.shade100),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.savings, color: Colors.teal, size: 28),
                      const SizedBox(height: 8),
                      Text(
                        "\$${(_moneySavedCents / 100).toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
                      ),
                      const Text(
                        "Estimated Savings",
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Productivity Rewards Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.amber.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.emoji_events, color: Colors.amber, size: 24),
                    SizedBox(width: 8),
                    Text(
                      "Smart Micro-Saver Level 3",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "You have interacted with the floating HUD active companion for over 15 session cycles today! Keep the app running in the background to access floating utilities anytime.",
                  style: TextStyle(fontSize: 12, color: Colors.black87, height: 1.4),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: 0.75,
                  backgroundColor: Colors.amber.shade100,
                  color: Colors.amber,
                  minHeight: 8,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}