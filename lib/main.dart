import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const OverlayMateApp());
}

class OverlayMateApp extends StatelessWidget {
  const OverlayMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OverlayMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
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
  int _selectedTabIndex = 0;

  // Floating Bubble Simulation State
  Offset _bubblePosition = const Offset(20, 200);
  bool _isBubbleMenuOpen = false;
  bool _overlayPermissionGranted = true;
  bool _notificationPermissionGranted = true;

  // Deal Calculator State
  double _originalPrice = 100.0;
  double _salePrice = 69.99;
  double _expectedUses = 30.0;

  // Decision Wheel State
  final List<String> _decisionChoices = [
    'Cook at Home',
    'Order Delivery',
    'Grab Quick Salad',
    'Skip Snack & Drink Water'
  ];
  final TextEditingController _choiceController = TextEditingController();
  double _wheelRotation = 0.0;
  bool _isSpinning = false;
  String _selectedDecision = 'Spin the wheel to decide!';

  // Screen Guard State
  double _screenTintOpacity = 0.25;
  Color _selectedTintColor = Colors.amber;

  @override
  void dispose() {
    _choiceController.dispose();
    super.dispose();
  }

  void _spinWheel() {
    if (_isSpinning || _decisionChoices.isEmpty) return;
    setState(() {
      _isSpinning = true;
    });

    final random = math.Random();
    final double extraTurns = 3.0 + random.nextDouble() * 3.0;
    final double targetRotation = _wheelRotation + (extraTurns * 2 * math.pi);

    setState(() {
      _wheelRotation = targetRotation;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      final int chosenIndex = random.nextInt(_decisionChoices.length);
      setState(() {
        _isSpinning = false;
        _selectedDecision = _decisionChoices[chosenIndex];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Row(
          children: const [
            Icon(Icons.bubble_chart, color: Colors.tealAccent),
            SizedBox(width: 10),
            Text(
              'OverlayMate',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.stars, color: Colors.amber),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('OverlayMate Premium Utility active!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          IndexedStack(
            index: _selectedTabIndex,
            children: [
              _buildFloatingStudioTab(),
              _buildDealAnalyzerTab(),
              _buildMicroDecisionTab(),
              _buildScreenGuardTab(),
            ],
          ),
          // Interactive Floating Companion Bubble Simulation Layer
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
                setState(() {
                  _isBubbleMenuOpen = !_isBubbleMenuOpen;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.teal,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(0.5),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.bolt, color: Colors.white, size: 30),
                  ),
                  if (_isBubbleMenuOpen) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: 180,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.teal.withOpacity(0.5)),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black87,
                            blurRadius: 10,
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Quick Overlay Hub',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Colors.tealAccent,
                            ),
                          ),
                          const Divider(height: 12),
                          _buildQuickOverlayItem(
                            Icons.shopping_bag,
                            'Deal Check',
                            () => setState(() {
                              _selectedTabIndex = 1;
                              _isBubbleMenuOpen = false;
                            }),
                          ),
                          _buildQuickOverlayItem(
                            Icons.casino,
                            'Decision Wheel',
                            () => setState(() {
                              _selectedTabIndex = 2;
                              _isBubbleMenuOpen = false;
                            }),
                          ),
                          _buildQuickOverlayItem(
                            Icons.visibility,
                            'Eye Guard',
                            () => setState(() {
                              _selectedTabIndex = 3;
                              _isBubbleMenuOpen = false;
                            }),
                          ),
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
        currentIndex: _selectedTabIndex,
        onTap: (index) {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Companion',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Deal Checker',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.casino),
            label: 'Decide Now',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.remove_red_eye),
            label: 'Eye Guard',
          ),
        ],
      ),
    );
  }

  Widget _buildQuickOverlayItem(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.white70),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 12, color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: Floating Studio & Permission Setup
  Widget _buildFloatingStudioTab() {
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
                border: Border.all(color: Colors.teal.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.touch_app, color: Colors.tealAccent),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Floating Screen Bubble Active',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Drag the teal bolt floating bubble anywhere on screen. Tap it to launch overlay micro-tools over any screen state.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Required Companion Permissions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildPermissionTile(
              title: 'Display Over Other Apps',
              subtitle: 'Allows the floating companion bubble to remain on screen.',
              value: _overlayPermissionGranted,
              onChanged: (val) {
                setState(() {
                  _overlayPermissionGranted = val;
                });
              },
            ),
            const SizedBox(height: 10),
            _buildPermissionTile(
              title: 'Floating Notification Bar',
              subtitle: 'Keeps background micro-decisions and deal alerts active.',
              value: _notificationPermissionGranted,
              onChanged: (val) {
                setState(() {
                  _notificationPermissionGranted = val;
                });
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Daily Quick Helper Shortcuts',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildActionChip(Icons.monetization_on, 'E-Commerce Deal Reality'),
                _buildActionChip(Icons.restaurant, 'Lunch Decision Picker'),
                _buildActionChip(Icons.wb_sunny, 'Night Eye Filter'),
                _buildActionChip(Icons.lightbulb, 'Micro Split Expense'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: Colors.tealAccent,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildActionChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.tealAccent),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // TAB 2: Fake Discount & Deal Value Analyzer
  Widget _buildDealAnalyzerTab() {
    final double discountAmount = _originalPrice - _salePrice;
    final double discountPercent =
        _originalPrice > 0 ? (discountAmount / _originalPrice) * 100 : 0;
    final double costPerUse =
        _expectedUses > 0 ? _salePrice / _expectedUses : _salePrice;

    final bool isGoodDeal = discountPercent >= 20.0 && costPerUse < 5.0;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Fake Discount & Real Deal Analyzer',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Verify if online retail sales are genuinely worth buying or just inflated price psychological tricks.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Original List Price:'),
                      Text(
                        '\$${_originalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _originalPrice,
                    min: 5.0,
                    max: 500.0,
                    divisions: 99,
                    activeColor: Colors.grey,
                    onChanged: (val) {
                      setState(() {
                        _originalPrice = val;
                        if (_salePrice > _originalPrice) {
                          _salePrice = _originalPrice;
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Discounted Sale Price:'),
                      Text(
                        '\$${_salePrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.tealAccent,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _salePrice,
                    min: 1.0,
                    max: _originalPrice,
                    divisions: 100,
                    activeColor: Colors.tealAccent,
                    onChanged: (val) {
                      setState(() {
                        _salePrice = val;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Expected Uses / Days Used:'),
                      Text(
                        '${_expectedUses.toInt()} times',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _expectedUses,
                    min: 1.0,
                    max: 365.0,
                    divisions: 364,
                    activeColor: Colors.amber,
                    onChanged: (val) {
                      setState(() {
                        _expectedUses = val;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: isGoodDeal
                    ? Colors.green.withOpacity(0.15)
                    : Colors.orange.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isGoodDeal ? Colors.green : Colors.orange,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isGoodDeal ? Icons.check_circle : Icons.warning_amber,
                        color: isGoodDeal ? Colors.green : Colors.orange,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        isGoodDeal ? 'GENUINE VALUE DEAL' : 'DECEPTIVE OR LOW VALUE',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: isGoodDeal ? Colors.green : Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMetricItem(
                        'Real Savings',
                        '${discountPercent.toStringAsFixed(0)}%',
                      ),
                      _buildMetricItem(
                        'Actual Cost/Use',
                        '\$${costPerUse.toStringAsFixed(2)}',
                      ),
                      _buildMetricItem(
                        'Saved Total',
                        '\$${discountAmount.toStringAsFixed(2)}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }

  // TAB 3: Micro-Decision Wheel & Resolver
  Widget _buildMicroDecisionTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Micro-Decision Wheel Resolver',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Stop wasting brain energy on petty daily choices.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 20),
            AnimatedRotation(
              turns: _wheelRotation / (2 * math.pi),
              duration: const Duration(seconds: 2),
              curve: Curves.decelerate,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const SweepGradient(
                    colors: [
                      Colors.teal,
                      Colors.indigo,
                      Colors.purple,
                      Colors.amber,
                      Colors.teal,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.teal.withOpacity(0.3),
                      blurRadius: 15,
                    )
                  ],
                ),
                child: Center(
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0F172A),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.casino, color: Colors.tealAccent, size: 36),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _selectedDecision,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.amberAccent,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _spinWheel,
              icon: const Icon(Icons.refresh, color: Colors.black),
              label: Text(
                _isSpinning ? 'SPINNING...' : 'SPIN DECISION WHEEL',
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _choiceController,
                    decoration: const InputDecoration(
                      hintText: 'Add custom choice...',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.tealAccent),
                  onPressed: () {
                    if (_choiceController.text.trim().isNotEmpty) {
                      setState(() {
                        _decisionChoices.add(_choiceController.text.trim());
                        _choiceController.clear();
                      });
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _decisionChoices
                  .map(
                    (choice) => Chip(
                      label: Text(choice, style: const TextStyle(fontSize: 12)),
                      deleteIcon: const Icon(Icons.close, size: 14),
                      onDeleted: () {
                        setState(() {
                          _decisionChoices.remove(choice);
                        });
                      },
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 4: Eye-Comfort Screen Overlay Guard
  Widget _buildScreenGuardTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Eye Guard Floating Tint Filter',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Applies a gentle tint simulation to reduce night-time eye fatigue across all apps.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 20),
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: const Color(0xFF1E293B),
                border: Border.all(color: Colors.white70),
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Text(
                      'Screen Tint Preview Area',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: _selectedTintColor.withOpacity(_screenTintOpacity),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Filter Density',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Slider(
              value: _screenTintOpacity,
              min: 0.05,
              max: 0.6,
              activeColor: Colors.amber,
              onChanged: (val) {
                setState(() {
                  _screenTintOpacity = val;
                });
              },
            ),
            const SizedBox(height: 12),
            const Text(
              'Color Warmth Preset',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildColorPreset(Colors.amber, 'Warm Amber'),
                _buildColorPreset(Colors.orange, 'Deep Candle'),
                _buildColorPreset(Colors.green, 'Forest Rest'),
                _buildColorPreset(Colors.teal, 'Soft Cyan'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorPreset(Color color, String name) {
    final bool isSelected = _selectedTintColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTintColor = color;
        });
      },
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? Colors.tealAccent : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}