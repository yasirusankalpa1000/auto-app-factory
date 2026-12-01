import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const OverlayHubApp());
}

class OverlayHubApp extends StatelessWidget {
  const OverlayHubApp({super.key});

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'OverlayHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        cardTheme: const CardThemeData(
          color: Color(0xFF1E293B),
          elevation: 4,
        ),
      ),
      home: const MainDashboardScreen(),
    );
  }
}

class StashItem {
  final String title;
  final double amount;
  final String category;
  final DateTime date;
  final bool isExpense;

  StashItem({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.isExpense,
  });
}

class MainDashboardScreen extends StatefulWidget {
  const MainDashboardScreen({super.key});

  @override
  State<MainDashboardScreen> meCreateState() => _MainDashboardScreenState();
}

class _MainDashboardScreenState extends State<MainDashboardScreen> {
  int _currentTabIndex = 0;

  // Floating Overlay Settings State
  bool _overlayPermissionGranted = true;
  bool _showFloatingPill = true;
  double _bubbleOpacity = 0.85;
  double _bubbleSize = 56.0;

  // Active Simulated Floating Widgets
  final List<Map<String, dynamic>> _activeWidgets = [
    {'name': 'Quick Note Stash', 'icon': Icons.edit_note, 'active': true, 'color': Colors.teal},
    {'name': 'Instant Math Pad', 'icon': Icons.calculate, 'active': true, 'color': Colors.indigo},
    {'name': 'Context Clipboard', 'icon': Icons.copy, 'active': false, 'color': Colors.amber},
    {'name': 'Screen Micro Ruler', 'icon': Icons.straighten, 'active': true, 'color': Colors.cyan},
  ];

  // Micro Decision Engine State
  final List<String> _decisionOptions = ['Order Healthy Food', 'Cook at Home', 'Quick Fast Food', 'Skip & Drink Tea'];
  String _selectedDecision = 'Tap button to pick!';
  bool _isSpinning = false;
  final TextEditingController _decisionInputController = TextEditingController();

  // Micro Stash Data State
  final List<StashItem> _stashItems = [
    StashItem(title: 'Morning Coffee', amount: 3.50, category: 'Food', date: DateTime.now(), isExpense: true),
    StashItem(title: 'Bus Fare', amount: 1.75, category: 'Travel', date: DateTime.now(), isExpense: true),
    StashItem(title: 'Freelance Micro-Tip', amount: 15.00, category: 'Income', date: DateTime.now(), isExpense: false),
  ];

  final TextEditingController _stashTitleController = TextEditingController();
  final TextEditingController _stashAmountController = TextEditingController();
  String _selectedStashCategory = 'Food';
  bool _isExpenseType = true;

  // Ambient Visualizer Studio State
  Color _ambientBgColor = Colors.teal;
  int _ambientPulseCount = 42;
  bool _isAmbientActive = false;

  @override
  void dispose() {
    _decisionInputController.dispose();
    _stashTitleController.dispose();
    _stashAmountController.dispose();
    super.dispose();
  }

  void _spinDecisionEngine() {
    if (_decisionOptions.isEmpty) return;
    setState(() {
      _isSpinning = true;
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      final random = Random();
      final picked = _decisionOptions[random.nextInt(_decisionOptions.length)];
      setState(() {
        _selectedDecision = picked;
        _isSpinning = false;
      });
    });
  }

  void _addDecisionOption() {
    final text = _decisionInputController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _decisionOptions.add(text);
        _decisionInputController.clear();
      });
    }
  }

  void _addStashItem() {
    final title = _stashTitleController.text.trim();
    final amount = double.tryParse(_stashAmountController.text.trim()) ?? 0.0;
    if (title.isNotEmpty && amount > 0) {
      setState(() {
        _stashItems.insert(
          0,
          StashItem(
            title: title,
            amount: amount,
            category: _selectedStashCategory,
            date: DateTime.now(),
            isExpense: _isExpenseType,
          ),
        );
        _stashTitleController.clear();
        _stashAmountController.clear();
      });
    }
  }

  double get _totalExpenses {
    return _stashItems.where((item) => item.isExpense).fold(0.0, (sum, item) => sum + item.amount);
  }

  double get _totalIncome {
    return _stashItems.where((item) => !item.isExpense).fold(0.0, (sum, item) => sum + item.amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildTopAppBar(),
                Expanded(
                  child: IndexedStack(
                    index: _currentTabIndex,
                    children: [
                      _buildFloatingToolsTab(),
                      _buildDecisionEngineTab(),
                      _buildMicroStashTab(),
                      _buildAmbientStudioTab(),
                    ],
                  ),
                ),
              ],
            ),
            if (_showFloatingPill && _overlayPermissionGranted) _buildSimulatedFloatingPill(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTabIndex,
        onTap: (index) {
          setState(() {
            _currentTabIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Floating HUD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.psychology),
            label: 'Decider Hub',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Micro Stash',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.stars),
            label: 'Ambient Studio',
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF1E293B),
        border: Border(bottom: BorderSide(color: Colors.white70, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.layers, color: Colors.teal),
              SizedBox(width: 8),
              Text(
                'OverlayHub',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _overlayPermissionGranted ? Colors.teal.withOpacity(0.2) : Colors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _overlayPermissionGranted ? Colors.teal : Colors.red,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  _overlayPermissionGranted ? Icons.check_circle : Icons.warning,
                  size: 14,
                  color: _overlayPermissionGranted ? Colors.teal : Colors.red,
                ),
                const SizedBox(width: 4),
                Text(
                  _overlayPermissionGranted ? 'Overlay Active' : 'Permission Required',
                  style: TextStyle(
                    fontSize: 11,
                    color: _overlayPermissionGranted ? Colors.teal : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimulatedFloatingPill() {
    return Positioned(
      right: 16,
      top: 100,
      child: GestureDetector(
        onPanUpdate: (details) {},
        child: Opacity(
          opacity: _bubbleOpacity,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.teal.withOpacity(0.4),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.stars, color: Colors.white, size: _bubbleSize * 0.4),
                const SizedBox(width: 6),
                const Text(
                  'HUD Active',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 4),
                InkWell(
                  onTap: () {
                    setState(() {
                      _showFloatingPill = false;
                    });
                  },
                  child: const Icon(Icons.close, color: Colors.white70, size: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // TAB 1: Floating Tools Controller
  Widget _buildFloatingToolsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'System Display Above Apps',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Switch(
                        value: _overlayPermissionGranted,
                        activeColor: Colors.teal,
                        onChanged: (val) {
                          setState(() {
                            _overlayPermissionGranted = val;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Allows OverlayHub to render interactive micro-tools on top of your standard daily apps.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Active Floating Micro-Widgets',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _activeWidgets.length,
            itemBuilder: (context, index) {
              final w = _activeWidgets[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: (w['color'] as Color).withOpacity(0.2),
                    child: Icon(w['icon'] as IconData, color: w['color'] as Color),
                  ),
                  title: Text(
                    w['name'] as String,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    w['active'] ? 'Rendered in overlay HUD' : 'Disabled',
                    style: TextStyle(color: w['active'] ? Colors.teal : Colors.grey, fontSize: 12),
                  ),
                  trailing: Switch(
                    value: w['active'] as bool,
                    activeColor: Colors.teal,
                    onChanged: (val) {
                      setState(() {
                        _activeWidgets[index]['active'] = val;
                      });
                    },
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'HUD Floating Bubble Customizer',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const SizedBox(width: 80, child: Text('Opacity')),
                      Expanded(
                        child: Slider(
                          value: _bubbleOpacity,
                          min: 0.2,
                          max: 1.0,
                          activeColor: Colors.teal,
                          onChanged: (val) {
                            setState(() {
                              _bubbleOpacity = val;
                            });
                          },
                        ),
                      ),
                      Text('${(_bubbleOpacity * 100).toInt()}%'),
                    ],
                  ),
                  Row(
                    children: [
                      const SizedBox(width: 80, child: Text('Bubble Size')),
                      Expanded(
                        child: Slider(
                          value: _bubbleSize,
                          min: 40.0,
                          max: 80.0,
                          activeColor: Colors.teal,
                          onChanged: (val) {
                            setState(() {
                              _bubbleSize = val;
                            });
                          },
                        ),
                      ),
                      Text('${_bubbleSize.toInt()}px'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    onPressed: () {
                      setState(() {
                        _showFloatingPill = true;
                      });
                    },
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    label: const Text('Reset Floating Widget Position', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: Life Decider Engine
  Widget _buildDecisionEngineTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: const Color(0xFF0F2942),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.psychology, size: 48, color: Colors.teal),
                  const SizedBox(height: 12),
                  const Text(
                    'Instant Micro Decision Engine',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Eliminate routine daily decision fatigue in seconds.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.teal.withOpacity(0.5)),
                    ),
                    child: Center(
                      child: Text(
                        _isSpinning ? 'Analyzing Choices...' : _selectedDecision,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: _isSpinning ? Colors.amber : Colors.teal,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: _isSpinning ? null : _spinDecisionEngine,
                    child: const Text(
                      'DECIDE FOR ME NOW',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Custom Choices List',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _decisionInputController,
                  decoration: const InputDecoration(
                    hintText: 'Add new choice option...',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                style: IconButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: _addDecisionOption,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _decisionOptions.map((option) {
              return Chip(
                label: Text(option),
                backgroundColor: const Color(0xFF1E293B),
                deleteIcon: const Icon(Icons.cancel, size: 18),
                onDeleted: () {
                  setState(() {
                    _decisionOptions.remove(option);
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // TAB 3: Instant Micro Stash & Expense Logger
  Widget _buildMicroStashTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Card(
                  color: Colors.red.withOpacity(0.15),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Spent Today', style: TextStyle(color: Colors.red, fontSize: 13)),
                        const SizedBox(height: 4),
                        FittedBox(
                          child: Text(
                            '\$${_totalExpenses.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  color: Colors.green.withOpacity(0.15),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Earned Today', style: TextStyle(color: Colors.green, fontSize: 13)),
                        const SizedBox(height: 4),
                        FittedBox(
                          child: Text(
                            '\$${_totalIncome.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('1-Tap Fast Stash Logger', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _stashTitleController,
                    decoration: const InputDecoration(
                      labelText: 'Title / Description',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _stashAmountController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Amount (\$)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      DropdownButton<String>(
                        value: _selectedStashCategory,
                        dropdownColor: const Color(0xFF1E293B),
                        items: ['Food', 'Travel', 'Bills', 'Income', 'Other'].map((cat) {
                          return DropdownMenuItem(value: cat, child: Text(cat));
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _selectedStashCategory = val;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      FilterChip(
                        label: const Text('Expense'),
                        selected: _isExpenseType,
                        selectedColor: Colors.red.withOpacity(0.3),
                        onSelected: (val) {
                          setState(() {
                            _isExpenseType = true;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: const Text('Income'),
                        selected: !_isExpenseType,
                        selectedColor: Colors.green.withOpacity(0.3),
                        onSelected: (val) {
                          setState(() {
                            _isExpenseType = false;
                          });
                        },
                      ),
                      const Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                        onPressed: _addStashItem,
                        child: const Text('Stash Entry', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Stash Stream', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _stashItems.length,
            itemBuilder: (context, index) {
              final item = _stashItems[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: item.isExpense ? Colors.red.withOpacity(0.2) : Colors.green.withOpacity(0.2),
                    child: Icon(
                      item.isExpense ? Icons.arrow_downward : Icons.arrow_upward,
                      color: item.isExpense ? Colors.red : Colors.green,
                    ),
                  ),
                  title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${item.category} • ${item.date.hour}:${item.date.minute.toString().padLeft(2, '0')}'),
                  trailing: Text(
                    '${item.isExpense ? "-" : "+"}\$${item.amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: item.isExpense ? Colors.red : Colors.green,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 4: Ambient Visualizer Studio (Screen Stay-Awake Companion)
  Widget _buildAmbientStudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            color: _ambientBgColor.withOpacity(0.2),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    _isAmbientActive ? Icons.wb_sunny : Icons.nightlight_round,
                    size: 64,
                    color: _ambientBgColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _isAmbientActive ? 'Ambient Screen Engine Running' : 'Ambient Visualizer Paused',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Keeps your screen active and visually relaxing while working on your desktop or bedside desk.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Active Visual Energy Pulse: $_ambientPulseCount Hz',
                    style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isAmbientActive ? Colors.deepOrange : Colors.teal,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () {
                      setState(() {
                        _isAmbientActive = !_isAmbientActive;
                        if (_isAmbientActive) {
                          _ambientPulseCount += 5;
                        }
                      });
                    },
                    icon: Icon(_isAmbientActive ? Icons.pause : Icons.play_arrow, color: Colors.white),
                    label: Text(
                      _isAmbientActive ? 'PAUSE AMBIENT MODE' : 'START AMBIENT DISPLAY',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Select Visual Theme Mood', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildColorOption(Colors.teal, 'Teal Glow'),
              _buildColorOption(Colors.indigo, 'Deep Indigo'),
              _buildColorOption(Colors.amber, 'Warm Amber'),
              _buildColorOption(Colors.purple, 'Neon Purple'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorOption(Color color, String label) {
    final bool isSelected = _ambientBgColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          _ambientBgColor = color;
        });
      },
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.5),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isSelected ? Colors.white : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}