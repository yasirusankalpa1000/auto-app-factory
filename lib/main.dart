import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const BubbleDeckApp());
}

class BubbleDeckApp extends StatelessWidget {
  const BubbleDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BubbleDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFF121218),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E1E28),
          elevation: 4,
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
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  bool _isFloatingBubbleEnabled = true;
  bool _showFloatingBanner = false;
  String _activeFloatingMessage = 'BubbleDeck is active in background';

  // Shopping Calc State
  double _itemPrice = 49.99;
  double _discountPercent = 20.0;
  double _taxPercent = 8.0;
  int _splitCount = 2;

  // Text Engine State
  final TextEditingController _textController = TextEditingController(
    text: 'Hey check out this cool item!   Use code SAVE20 for dynamic discounts.   ',
  );
  String _processedResult = '';
  final List<String> _savedSnippets = [
    'On my way! See you in 10 mins 🚗',
    'Bank Account: 1234-5678-9012 (Savings)',
    'Can you please share the updated budget sheet?',
  ];

  // Decision Wheel State
  final List<String> _decisionOptions = [
    'Order Pizza 🍕',
    'Cook at Home 🍳',
    'Sushi Night 🍣',
    'Taco Tuesday 🌮',
    'Healthy Salad 🥗'
  ];
  String _selectedDecision = 'Tap spin to decide!';
  bool _isSpinning = false;

  void _triggerFloatingBanner(String message) {
    setState(() {
      _activeFloatingMessage = message;
      _showFloatingBanner = true;
    });
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _showFloatingBanner = false;
        });
      }
    });
  }

  void _spinDecisionWheel() {
    if (_isSpinning || _decisionOptions.isEmpty) return;
    setState(() {
      _isSpinning = true;
      _selectedDecision = 'Thinking... 🤔';
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        final random = Random();
        final choice = _decisionOptions[random.nextInt(_decisionOptions.length)];
        setState(() {
          _selectedDecision = choice;
          _isSpinning = false;
        });
        _triggerFloatingBanner('Decision Made: $choice');
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildHeaderBar(),
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex,
                    children: [
                      _buildDashboardTab(),
                      _buildShoppingCalcTab(),
                      _buildTextStudioTab(),
                      _buildDecisionEngineTab(),
                    ],
                  ),
                ),
              ],
            ),
            if (_showFloatingBanner) _buildSimulatedFloatingBanner(),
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
        backgroundColor: const Color(0xFF181822),
        indicatorColor: Colors.deepPurple,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.apps, color: Colors.white70),
            selectedIcon: Icon(Icons.apps, color: Colors.white),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart, color: Colors.white70),
            selectedIcon: Icon(Icons.shopping_cart, color: Colors.white),
            label: 'Shop HUD',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome, color: Colors.white70),
            selectedIcon: Icon(Icons.auto_awesome, color: Colors.white),
            label: 'Text Studio',
          ),
          NavigationDestination(
            icon: Icon(Icons.casino, color: Colors.white70),
            selectedIcon: Icon(Icons.casino, color: Colors.white),
            label: 'Decision Wheel',
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: const Color(0xFF181824),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.layers, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BubbleDeck Assistant',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Overlay Mode: Active System Floating',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.teal,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Switch(
            value: _isFloatingBubbleEnabled,
            activeColor: Colors.teal,
            onChanged: (val) {
              setState(() {
                _isFloatingBubbleEnabled = val;
              });
              _triggerFloatingBanner(
                val
                    ? 'Floating Bubble Overlay Enabled'
                    : 'Floating Bubble Standby Mode',
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSimulatedFloatingBanner() {
    return Positioned(
      top: 10,
      left: 16,
      right: 16,
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        color: Colors.indigo,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white70, width: 1),
          ),
          child: Row(
            children: [
              const Icon(Icons.flash_on, color: Colors.amber, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _activeFloatingMessage,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.check, color: Colors.white, size: 18),
                onPressed: () {
                  setState(() {
                    _showFloatingBanner = false;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- TAB 1: DASHBOARD ---
  Widget _buildDashboardTab() {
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
                    children: [
                      const Icon(Icons.widgets, color: Colors.amber),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Floating System Status',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _isFloatingBubbleEnabled
                              ? Colors.green.withOpacity(0.2)
                              : Colors.red.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _isFloatingBubbleEnabled ? 'LIVE' : 'OFF',
                          style: TextStyle(
                            color: _isFloatingBubbleEnabled
                                ? Colors.green
                                : Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'BubbleDeck runs seamlessly on top of other apps to facilitate fast math calculations, text cleaning, dynamic snippets, and instant decision making.',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          _triggerFloatingBanner('Test Floating Popup Summoned!');
                        },
                        icon: const Icon(Icons.notifications, size: 16),
                        label: const Text('Test Banner'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          _triggerFloatingBanner('Permissions verified: Overlay Active');
                        },
                        icon: const Icon(Icons.check, size: 16),
                        label: const Text('Check Permissions'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Quick Micro Tools',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 1.3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _buildQuickTile(
                icon: Icons.shopping_cart,
                title: 'Discount HUD',
                subtitle: 'Live Shopping Helper',
                color: Colors.teal,
                onTap: () => setState(() => _currentIndex = 1),
              ),
              _buildQuickTile(
                icon: Icons.auto_awesome,
                title: 'Text Cleaner',
                subtitle: 'Clipboard & Lists',
                color: Colors.orange,
                onTap: () => setState(() => _currentIndex = 2),
              ),
              _buildQuickTile(
                icon: Icons.casino,
                title: 'Decision Spinner',
                subtitle: 'Solve Dilemmas',
                color: Colors.indigo,
                onTap: () => setState(() => _currentIndex = 3),
              ),
              _buildQuickTile(
                icon: Icons.star,
                title: 'Quick Stash',
                subtitle: '${_savedSnippets.length} Saved Items',
                color: Colors.purple,
                onTap: () => setState(() => _currentIndex = 2),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.2),
                radius: 18,
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.white70,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- TAB 2: SHOPPING & DISCOUNT MICRO-CALC HUD ---
  Widget _buildShoppingCalcTab() {
    final double discountAmount = _itemPrice * (_discountPercent / 100);
    final double priceAfterDiscount = _itemPrice - discountAmount;
    final double taxAmount = priceAfterDiscount * (_taxPercent / 100);
    final double finalPrice = priceAfterDiscount + taxAmount;
    final double perPersonPrice = finalPrice / _splitCount;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.teal.shade900.withOpacity(0.4),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'FINAL OUT-OF-POCKET COST',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.tealAccent,,
                    ),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    child: Text(
                      '\$${finalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Divider(color: Colors.white70, height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildCalcStat('Savings', '\$${discountAmount.toStringAsFixed(2)}', Colors.green),
                      _buildCalcStat('Tax Add', '\$${taxAmount.toStringAsFixed(2)}', Colors.orange),
                      _buildCalcStat('Per Person', '\$${perPersonPrice.toStringAsFixed(2)}', Colors.amber),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Original Tag Price: \$${_itemPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Slider(
                    value: _itemPrice,
                    min: 1.0,
                    max: 500.0,
                    divisions: 499,
                    activeColor: Colors.teal,
                    onChanged: (val) {
                      setState(() {
                        _itemPrice = val;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Discount Rate: ${_discountPercent.toInt()}%',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Slider(
                    value: _discountPercent,
                    min: 0.0,
                    max: 90.0,
                    divisions: 18,
                    activeColor: Colors.tealAccent,
                    onChanged: (val) {
                      setState(() {
                        _discountPercent = val;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Estimated Tax Rate: ${_taxPercent.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Slider(
                    value: _taxPercent,
                    min: 0.0,
                    max: 25.0,
                    divisions: 50,
                    activeColor: Colors.orange,
                    onChanged: (val) {
                      setState(() {
                        _taxPercent = val;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Split Between People: $_splitCount',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (_splitCount > 1) {
                                setState(() => _splitCount--);
                              }
                            },
                            icon: const Icon(Icons.remove_circle_outline, color: Colors.white70),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() => _splitCount++);
                            },
                            icon: const Icon(Icons.add_circle_outline, color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(14),
              ),
              onPressed: () {
                _triggerFloatingBanner(
                  'Saved Result: \$${finalPrice.toStringAsFixed(2)} (\$${perPersonPrice.toStringAsFixed(2)} each)',
                );
              },
              icon: const Icon(Icons.copy),
              label: const Text('Copy Cost Summary to Clipboard'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalcStat(String label, String val, Color valColor) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.white70),
        ),
        const SizedBox(height: 2),
        Text(
          val,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: valColor,
          ),
        ),
      ],
    );
  }

  // --- TAB 3: SMART TEXT & CLIPBOARD STUDIO ---
  Widget _buildTextStudioTab() {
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
                  const Text(
                    'Instant Text Transformer',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _textController,
                    maxLines: 3,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: 'Paste text here to transform...',
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Color(0xFF14141E),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            _processedResult = _textController.text
                                .trim()
                                .replaceAll(RegExp(r'\s+'), ' ');
                          });
                        },
                        icon: const Icon(Icons.cleaning_services, size: 14),
                        label: const Text('Clean Spaces'),
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          final lines = _textController.text
                              .split(' ')
                              .where((e) => e.trim().isNotEmpty)
                              .map((e) => '• $e')
                              .join('\n');
                          setState(() {
                            _processedResult = lines;
                          });
                        },
                        icon: const Icon(Icons.format_list_bulleted, size: 14),
                        label: const Text('Make List'),
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber.shade800,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            _processedResult =
                                _textController.text.toUpperCase();
                          });
                        },
                        icon: const Icon(Icons.text_fields, size: 14),
                        label: const Text('UPPERCASE'),
                      ),
                    ],
                  ),
                  if (_processedResult.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF101018),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white70),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Result Preview:',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.tealAccent,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _processedResult,
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                _triggerFloatingBanner(
                                  'Copied result to floating clipboard!',
                                );
                              },
                              icon: const Icon(Icons.copy, size: 14),
                              label: const Text('Copy Result'),
                            ),
                          )
                        ],
                      ),
                    )
                  ]
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Quick Stash Snippets',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _savedSnippets.length,
            itemBuilder: (context, index) {
              final snippet = _savedSnippets[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(
                    snippet,
                    style: const TextStyle(fontSize: 13, color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.copy, color: Colors.teal, size: 18),
                    onPressed: () {
                      _triggerFloatingBanner('Copied: "$snippet"');
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // --- TAB 4: GAMIFIED MICRO-DECISION ROUTETTE ---
  Widget _buildDecisionEngineTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: const Color(0xFF241C38),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.psychology, size: 40, color: Colors.amber),
                  const SizedBox(height: 12),
                  const Text(
                    'Micro-Decision Engine',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Can\'t decide? Let BubbleDeck pick your choice instantly!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF141022),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.amber.withOpacity(0.5), width: 1.5),
                    ),
                    child: Center(
                      child: Text(
                        _selectedDecision,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: _isSpinning ? 18 : 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(14),
                      ),
                      onPressed: _isSpinning ? null : _spinDecisionWheel,
                      icon: const Icon(Icons.play_arrow),
                      label: Text(
                        _isSpinning ? 'SPINNING...' : 'SPIN DECISION WHEEL',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Current Options Pool',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _decisionOptions.map((option) {
                      return Chip(
                        label: Text(
                          option,
                          style: const TextStyle(fontSize: 12, color: Colors.white),
                        ),
                        backgroundColor: const Color(0xFF2A2A38),
                        deleteIcon: const Icon(Icons.close, size: 14, color: Colors.white70),
                        onDeleted: _decisionOptions.length > 2
                            ? () {
                                setState(() {
                                  _decisionOptions.remove(option);
                                });
                              }
                            : null,
                      );
                    }).toList(),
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