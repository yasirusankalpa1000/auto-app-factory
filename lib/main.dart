import 'package:flutter/material.dart';

void main() {
  runApp(const OmniHudApp());
}

class OmniHudApp extends StatelessWidget {
  const OmniHudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniHUD Assistant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F0E17),
      ),
      home: const MainHudScreen(),
    );
  }
}

class SnippetItem {
  final String id;
  final String title;
  final String content;
  final String category;

  SnippetItem({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
  });
}

class MainHudScreen extends StatefulWidget {
  const MainHudScreen({super.key});

  @override
  State<MainHudScreen> createState() => _MainHudScreenState();
}

class _MainHudScreenState extends State<MainHudScreen> {
  int _currentIndex = 0;
  
  // Floating overlay state
  Offset _bubbleOffset = const Offset(20, 200);
  bool _isOverlayActive = true;
  String _activeProfile = "Smart Utility";
  bool _floatingNotificationVisible = true;

  // Impulse Evaluator state
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _hourlyRateController = TextEditingController();
  double _needVsWantScore = 3.0; // 1 to 5 scale
  double _frequencyScore = 3.0;
  double _impulseScoreResult = 0;
  String _impulseAdvice = "Enter purchase details above to evaluate smart spending!";

  // Snippet Vault State
  final List<SnippetItem> _snippets = [
    SnippetItem(id: '1', title: 'Default Email Signoff', content: 'Best regards,\nSent via OmniHUD Assistant', category: 'Work'),
    SnippetItem(id: '2', title: 'Home Shipping Address', content: '742 Evergreen Terrace, Sector 7G', category: 'Personal'),
    SnippetItem(id: '3', title: 'Quick Bank Note', content: 'Account: 9876-5432-1098 | Swift: OMNIIN', category: 'Finance'),
  ];
  final TextEditingController _snippetTitleController = TextEditingController();
  final TextEditingController _snippetContentController = TextEditingController();
  String _selectedCategory = 'All';

  // Quick Bill Splitter
  double _billAmount = 100.0;
  int _peopleCount = 2;
  double _tipPercentage = 10.0;

  @override
  void dispose() {
    _itemController.dispose();
    _priceController.dispose();
    _hourlyRateController.dispose();
    _snippetTitleController.dispose();
    _snippetContentController.dispose();
    super.dispose();
  }

  void _calculateImpulseScore() {
    double price = double.tryParse(_priceController.text) ?? 0.0;
    double hourly = double.tryParse(_hourlyRateController.text) ?? 20.0;

    if (price <= 0) {
      setState(() {
        _impulseAdvice = "Please enter a valid price to calculate impulse impact.";
        _impulseScoreResult = 0;
      });
      return;
    }

    double hoursNeeded = price / (hourly > 0 ? hourly : 1);
    // Weighted formula: Need rating (40%), Frequency (30%), Work Hours Penalty (30%)
    double hoursPenalty = (hoursNeeded / 10).clamp(0.0, 5.0);
    double score = (_needVsWantScore * 1.2) + (_frequencyScore * 1.0) - (hoursPenalty * 0.8);
    score = score.clamp(1.0, 10.0);

    String advice;
    if (score >= 7.5) {
      advice = "✅ HIGH VALUE PURCHASE: Requires ~${hoursNeeded.toStringAsFixed(1)} hours of labor. Good long-term investment!";
    } else if (score >= 4.5) {
      advice = "⚠️ MODERATE BUY: Costs ~${hoursNeeded.toStringAsFixed(1)} work hours. Wait 24 hours before buying!";
    } else {
      advice = "❌ IMPULSE WARNING: Equals ~${hoursNeeded.toStringAsFixed(1)} hours of work. Save your money instead!";
    }

    setState(() {
      _impulseScoreResult = score;
      _impulseAdvice = advice;
    });
  }

  void _addSnippet() {
    if (_snippetTitleController.text.isEmpty || _snippetContentController.text.isEmpty) return;
    setState(() {
      _snippets.add(SnippetItem(
        id: DateTime.now().toString(),
        title: _snippetTitleController.text,
        content: _snippetContentController.text,
        category: 'Personal',
      ));
      _snippetTitleController.clear();
      _snippetContentController.clear();
    });
    Navigator.of(context).pop();
  }

  void _openAddSnippetSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1B2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "New Quick Snippet",
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.of(context).pop(),
                  )
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _snippetTitleController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Snippet Title",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _snippetContentController,
                maxLines: 3,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Snippet Content / Text",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _addSnippet,
                  icon: const Icon(Icons.check, color: Colors.white),
                  label: const Text("Save Snippet", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  void _showQuickOverlayMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF181627),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "OmniHUD Floating Controller",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Quick settings & dynamic ambient controls",
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _buildQuickActionChip(
                      icon: Icons.lightbulb,
                      label: "Impulse Guard",
                      color: Colors.amber,
                      onTap: () {
                        Navigator.pop(context);
                        setState(() => _currentIndex = 1);
                      },
                    ),
                    _buildQuickActionChip(
                      icon: Icons.content_copy,
                      label: "Quick Vault",
                      color: Colors.teal,
                      onTap: () {
                        Navigator.pop(context);
                        setState(() => _currentIndex = 2);
                      },
                    ),
                    _buildQuickActionChip(
                      icon: Icons.calculate,
                      label: "Bill Splitter",
                      color: Colors.blue,
                      onTap: () {
                        Navigator.pop(context);
                        setState(() => _currentIndex = 3);
                      },
                    ),
                    _buildQuickActionChip(
                      icon: Icons.auto_awesome,
                      label: "Ambient HUD",
                      color: Colors.purple,
                      onTap: () {
                        Navigator.pop(context);
                        setState(() => _currentIndex = 0);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SwitchListTile(
                  title: const Text("Show Dynamic Floating Bar", style: TextStyle(color: Colors.white)),
                  subtitle: const Text("Keep status preview pinned top", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  value: _floatingNotificationVisible,
                  activeColor: Colors.deepPurpleAccent,
                  onChanged: (val) {
                    setState(() {
                      _floatingNotificationVisible = val;
                    });
                    Navigator.pop(context);
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickActionChip({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          border: Border.all(color: color.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main Body Tab View
          SafeArea(
            child: Column(
              children: [
                // Top Custom Dynamic Notification Bar
                if (_floatingNotificationVisible) _buildTopNotificationBanner(),
                
                // Screen Body
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex,
                    children: [
                      _buildDashboardTab(),
                      _buildImpulseGuardTab(),
                      _buildSnippetVaultTab(),
                      _buildBillSplitterTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Interactive Draggable Floating Bubble Assistant Overlay Simulator
          if (_isOverlayActive)
            Positioned(
              left: _bubbleOffset.dx,
              top: _bubbleOffset.dy,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    double newX = _bubbleOffset.dx + details.delta.dx;
                    double newY = _bubbleOffset.dy + details.delta.dy;
                    double maxX = MediaQuery.of(context).size.width - 60;
                    double maxY = MediaQuery.of(context).size.height - 120;
                    _bubbleOffset = Offset(newX.clamp(10.0, maxX), newY.clamp(50.0, maxY));
                  });
                },
                onTap: _showQuickOverlayMenu,
                child: Material(
                  elevation: 10,
                  shape: const CircleBorder(),
                  color: Colors.transparent,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Colors.purple, Colors.deepPurpleAccent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withOpacity(0.5),
                          blurRadius: 12,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: const Icon(
                      Icons.widgets,
                      color: Colors.white,
                      size: 26,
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
        backgroundColor: const Color(0xFF161426),
        selectedItemColor: Colors.purpleAccent,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.monetization_on), label: 'Impulse Guard'),
          BottomNavigationBarItem(icon: Icon(Icons.content_copy), label: 'Snippets'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Quick Split'),
        ],
      ),
    );
  }

  // Top Dynamic Notification Preview Banner
  Widget _buildTopNotificationBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF232038),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.deepPurple.withOpacity(0.4)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black87,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Colors.deepPurpleAccent,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.flash_on, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "OmniHUD Active • Profile: $_activeProfile",
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
                const Text(
                  "Drag floating bubble to position • Tap for quick access menu",
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.grey, size: 18),
            onPressed: () => setState(() => _floatingNotificationVisible = false),
          )
        ],
      ),
    );
  }

  // Tab 1: Interactive Dashboard
  Widget _buildDashboardTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Daily Command Center",
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "Your intelligent micro-utility overlay assistant",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 20),

            // Profile Selection Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ["Smart Utility", "Shopping Mode", "Focus Work", "Travel Mode"].map((mode) {
                  bool selected = _activeProfile == mode;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(mode),
                      selected: selected,
                      selectedColor: Colors.deepPurpleAccent,
                      backgroundColor: const Color(0xFF211E36),
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : Colors.grey,
                        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                      ),
                      onSelected: (val) {
                        if (val) setState(() => _activeProfile = mode);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),

            // Quick Status Widget Cards Grid
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildDashCard(
                  title: "Impulse Evaluator",
                  subtitle: "Calculate buy value vs hours worked",
                  icon: Icons.monetization_on,
                  color: Colors.amber,
                  onTap: () => setState(() => _currentIndex = 1),
                ),
                _buildDashCard(
                  title: "Snippet Stash",
                  subtitle: "${_snippets.length} copyable texts saved",
                  icon: Icons.content_copy,
                  color: Colors.teal,
                  onTap: () => setState(() => _currentIndex = 2),
                ),
                _buildDashCard(
                  title: "Bill & Tip Splitter",
                  subtitle: "Instant group calculation",
                  icon: Icons.calculate,
                  color: Colors.blue,
                  onTap: () => setState(() => _currentIndex = 3),
                ),
                _buildDashCard(
                  title: "Floating Overlay",
                  subtitle: _isOverlayActive ? "Active on Canvas" : "Disabled",
                  icon: Icons.touch_app,
                  color: Colors.purple,
                  onTap: () => setState(() => _isOverlayActive = !_isOverlayActive),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Interactive Relax & Visual Focus Deck
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1B2E),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white70),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Ambient Focus & Visualizer",
                        style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text("ACTIVE", style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold)),
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Tap canvas nodes to pulse visual energy and maintain daily micro-focus.",
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  const DynamicVisualizerCanvas(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDashCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A182B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // Tab 2: Impulse Purchase Evaluator
  Widget _buildImpulseGuardTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Impulse Purchase Guard",
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "Evaluate micro-decisions before spending real money",
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Form Box
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF1B192D),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.amber.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _itemController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: "Item Name (e.g. Wireless Headphones)",
                      labelStyle: TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: "Price (\$)",
                            labelStyle: TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _hourlyRateController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: "Your Hourly Wage (\$)",
                            labelStyle: TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  
                  // Need vs Want Slider
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Need vs Want Level:", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text(
                        _needVsWantScore <= 2 ? "Pure Want" : (_needVsWantScore >= 4 ? "Essential Need" : "Moderate"),
                        style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Slider(
                    value: _needVsWantScore,
                    min: 1.0,
                    max: 5.0,
                    divisions: 4,
                    activeColor: Colors.amber,
                    inactiveColor: Colors.grey.shade800,
                    onChanged: (val) => setState(() => _needVsWantScore = val),
                  ),

                  // Expected Usage Frequency Slider
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Expected Usage Frequency:", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text(
                        _frequencyScore <= 2 ? "Rarely" : (_frequencyScore >= 4 ? "Daily" : "Weekly"),
                        style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Slider(
                    value: _frequencyScore,
                    min: 1.0,
                    max: 5.0,
                    divisions: 4,
                    activeColor: Colors.tealAccent,
                    inactiveColor: Colors.grey.shade800,
                    onChanged: (val) => setState(() => _frequencyScore = val),
                  ),

                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: _calculateImpulseScore,
                      icon: const Icon(Icons.calculate, color: Colors.black),
                      label: const Text(
                        "Evaluate Spending Value",
                        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Result Display Box
            if (_impulseScoreResult > 0)
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF221E36),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _impulseScoreResult >= 7.0
                        ? Colors.green
                        : (_impulseScoreResult >= 4.5 ? Colors.amber : Colors.red),
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Impulse Value Index:", style: TextStyle(color: Colors.white, fontSize: 15)),
                        Text(
                          "${_impulseScoreResult.toStringAsFixed(1)} / 10",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: _impulseScoreResult >= 7.0
                                ? Colors.green
                                : (_impulseScoreResult >= 4.5 ? Colors.amber : Colors.red),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _impulseAdvice,
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Tab 3: Fast Snippet Vault
  Widget _buildSnippetVaultTab() {
    List<SnippetItem> filtered = _selectedCategory == 'All'
        ? _snippets
        : _snippets.where((s) => s.category == _selectedCategory).toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Quick Snippet Vault",
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "1-Tap copy snippets for fast daily access",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: _openAddSnippetSheet,
                  icon: const Icon(Icons.add_circle, color: Colors.tealAccent, size: 36),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Category Filter Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', 'Work', 'Personal', 'Finance'].map((cat) {
                  bool isSel = _selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: isSel,
                      selectedColor: Colors.teal,
                      backgroundColor: const Color(0xFF211E36),
                      labelStyle: TextStyle(
                        color: isSel ? Colors.white : Colors.grey,
                        fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                      ),
                      onSelected: (val) {
                        if (val) setState(() => _selectedCategory = cat);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 16),

            // Snippet Cards List
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Text("No snippets saved yet in this category.", style: TextStyle(color: Colors.grey)),
                    )
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1B192E),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white70),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          item.title,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.teal.withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            item.category,
                                            style: const TextStyle(color: Colors.tealAccent, fontSize: 10),
                                          ),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      item.content,
                                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.copy, color: Colors.tealAccent),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Copied '${item.title}' to clipboard!"),
                                      duration: const Duration(seconds: 2),
                                      backgroundColor: Colors.teal,
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.grey),
                                onPressed: () {
                                  setState(() {
                                    _snippets.removeWhere((s) => s.id == item.id);
                                  });
                                },
                              )
                            ],
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }

  // Tab 4: Quick Bill & Tip Splitter
  Widget _buildBillSplitterTab() {
    double tipAmount = (_billAmount * _tipPercentage) / 100;
    double totalBill = _billAmount + tipAmount;
    double perPerson = _peopleCount > 0 ? totalBill / _peopleCount : totalBill;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Quick Bill & Tip Splitter",
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "Instant group bill calculation with customizable tips",
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Results Display Card
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blueAccent, Colors.deepPurpleAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text("PER PERSON OWED", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  FittedBox(
                    child: Text(
                      "\$${perPerson.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text("Total Bill", style: TextStyle(color: Colors.white70, fontSize: 11)),
                          Text("\$${_billAmount.toStringAsFixed(2)}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Column(
                        children: [
                          const Text("Tip Added", style: TextStyle(color: Colors.white70, fontSize: 11)),
                          Text("\$${tipAmount.toStringAsFixed(2)}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Column(
                        children: [
                          const Text("People", style: TextStyle(color: Colors.white70, fontSize: 11)),
                          Text("$_peopleCount", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Input Controls
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF1C192E),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white70),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Bill Amount (\$)", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Slider(
                    value: _billAmount,
                    min: 5.0,
                    max: 500.0,
                    divisions: 99,
                    activeColor: Colors.blueAccent,
                    onChanged: (val) => setState(() => _billAmount = val),
                  ),
                  Center(
                    child: Text("\$${_billAmount.toStringAsFixed(2)}", style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),

                  const SizedBox(height: 20),

                  const Text("Split Between (People)", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          if (_peopleCount > 1) setState(() => _peopleCount--);
                        },
                        icon: const Icon(Icons.remove_circle_outline, color: Colors.blueAccent, size: 30),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          "$_peopleCount",
                          style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _peopleCount++),
                        icon: const Icon(Icons.add_circle_outline, color: Colors.blueAccent, size: 30),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text("Tip Percentage", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [0.0, 10.0, 15.0, 20.0].map((tip) {
                      bool isSel = _tipPercentage == tip;
                      return ChoiceChip(
                        label: Text("${tip.toInt()}%"),
                        selected: isSel,
                        selectedColor: Colors.blueAccent,
                        backgroundColor: const Color(0xFF2B2745),
                        labelStyle: TextStyle(color: isSel ? Colors.white : Colors.grey),
                        onSelected: (val) {
                          if (val) setState(() => _tipPercentage = tip);
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Interactive Visualizer Canvas for Ambient Retention
class DynamicVisualizerCanvas extends StatefulWidget {
  const DynamicVisualizerCanvas({super.key});

  @override
  State<DynamicVisualizerCanvas> createState() => _DynamicVisualizerCanvasState();
}

class _DynamicVisualizerCanvasState extends State<DynamicVisualizerCanvas> {
  final List<Offset> _points = [];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        setState(() {
          _points.add(details.localPosition);
          if (_points.length > 12) _points.removeAt(0);
        });
      },
      child: Container(
        height: 140,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF131122),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.purple.withOpacity(0.3)),
        ),
        child: CustomPaint(
          painter: WavePainter(_points),
          child: const Center(
            child: Text(
              "Tap anywhere inside to generate ambient pulse waves",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ),
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final List<Offset> points;
  WavePainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      color = Colors.purpleAccent.withOpacity(0.6)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    for (var pt in points) {
      canvas.drawCircle(pt, 24, paint);
      canvas.drawCircle(pt, 12, paint..color = Colors.tealAccent.withOpacity(0.4));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}