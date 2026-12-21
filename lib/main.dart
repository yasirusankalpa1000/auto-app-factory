import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const ImpulseGuardApp());
}

class ImpulseGuardApp extends StatelessWidget {
  const ImpulseGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ImpulseGuard HUD',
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

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedTabIndex = 0;

  // Floating HUD State
  bool _isHudEnabled = true;
  Offset _bubblePosition = const Offset(20, 200);
  bool _isBubbleExpanded = false;

  // Work Hour Translator Inputs
  double _hourlyWage = 18.50;
  double _itemPrice = 79.99;

  // Micro Savings Visualizer
  double _dailySaved = 5.0;
  int _targetYears = 3;

  // Decision Matrix Items
  final List<String> _pantryItems = [
    'Eggs',
    'Rice',
    'Garlic',
    'Tomatoes',
    'Cheese',
    'Bread',
    'Spinach',
    'Chicken'
  ];
  final Set<String> _selectedPantry = {'Eggs', 'Rice', 'Garlic'};
  String _suggestedMeal = '';

  // Floating Notification Banner Simulation
  String? _activeNotification;

  void _triggerFloatingNotification(String message) {
    setState(() {
      _activeNotification = message;
    });
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _activeNotification = null;
        });
      }
    });
  }

  void _generateMealSuggestion() {
    if (_selectedPantry.isEmpty) {
      setState(() {
        _suggestedMeal = 'Select at least 1 pantry item!';
      });
      return;
    }
    final List<String> recipes = [
      'Crispy Garlic Rice & Fried Egg Bowl',
      'Rustic Cheese & Tomato Omelette',
      'Sauteed Chicken Spinach Stir-fry',
      'Garlic Butter Toast with Egg Slaw',
      'Savory Rice & Vegetable Pan Fry',
    ];
    final random = math.Random();
    setState(() {
      _suggestedMeal = recipes[random.nextInt(recipes.length)];
    });
    _triggerFloatingNotification(
        'Meal Decided! Suggested: $_suggestedMeal');
  }

  @override
  Widget build(BuildContext context) {
    final double workHoursNeeded =
        _hourlyWage > 0 ? (_itemPrice / _hourlyWage) : 0;
    final double yearSavings = _dailySaved * 365;
    final double compoundSavings =
        yearSavings * ((math.pow(1.07, _targetYears) - 1) / 0.07);

    return Scaffold(
      body: Stack(
        children: [
          // Main Body Screen Content
          SafeArea(
            child: Column(
              children: [
                _buildTopAppBar(),
                Expanded(
                  child: IndexedStack(
                    index: _selectedTabIndex,
                    children: [
                      _buildTranslatorTab(workHoursNeeded),
                      _buildSavingsVisualizerTab(compoundSavings),
                      _buildDecisionMatrixTab(),
                      _buildHudSettingsTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Floating Ambient Notification Banner (Overlay Simulation)
          if (_activeNotification != null)
            Positioned(
              top: 50,
              left: 16,
              right: 16,
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(16),
                color: Colors.indigo,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 12.0),
                  child: Row(
                    children: [
                      const Icon(Icons.bolt, color: Colors.amber),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _activeNotification!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close,
                            color: Colors.white70, size: 18),
                        onPressed: () {
                          setState(() {
                            _activeNotification = null;
                          });
                        },
                      )
                    ],
                  ),
                ),
              ),
            ),

          // Simulated Interactive Floating Bubble HUD (Always Accessible)
          if (_isHudEnabled)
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
                    _isBubbleExpanded = !_isBubbleExpanded;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  width: _isBubbleExpanded ? 260 : 56,
                  height: _isBubbleExpanded ? 180 : 56,
                  decoration: BoxDecoration(
                    color: Colors.teal.shade700,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black87,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      )
                    ],
                    border: Border.all(color: Colors.tealAccent, width: 1.5),
                  ),
                  child: _isBubbleExpanded
                      ? _buildExpandedBubbleContent(workHoursNeeded)
                      : const Center(
                          child: Icon(Icons.touch_app,
                              color: Colors.white, size: 28),
                        ),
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
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Cost Translator',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Impulse Shield',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Meal Decider',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'HUD Setup',
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      color: const Color(0xFF1E293B),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.indigo.shade800,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shield, color: Colors.tealAccent, size: 22),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ImpulseGuard HUD',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Contextual Daily Assistant & Spending Guard',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              _isHudEnabled ? Icons.visibility : Icons.visibility_off,
              color: Colors.tealAccent,
            ),
            onPressed: () {
              setState(() {
                _isHudEnabled = !_isHudEnabled;
              });
              _triggerFloatingNotification(_isHudEnabled
                  ? 'Floating HUD Overlay Activated'
                  : 'Floating HUD Hidden');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedBubbleContent(double workHours) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.bolt, color: Colors.amber, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Quick Impulse Check',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isBubbleExpanded = false;
                  });
                },
                child: const Icon(Icons.close, color: Colors.white70, size: 16),
              )
            ],
          ),
          const Divider(color: Colors.white70, height: 12),
          Text(
            'Item: \$${_itemPrice.toStringAsFixed(2)}',
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
          const SizedBox(height: 4),
          Text(
            'Labor Required: ${workHours.toStringAsFixed(1)} Hours',
            style: const TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const Spacer(),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              minimumSize: const Size(double.infinity, 30),
              padding: EdgeInsets.zero,
            ),
            onPressed: () {
              _triggerFloatingNotification(
                  'Saved \$${_itemPrice.toStringAsFixed(2)}! Goal progress updated.');
              setState(() {
                _isBubbleExpanded = false;
              });
            },
            child: const Text(
              'Skip Purchase & Save',
              style: TextStyle(color: Colors.white, fontSize: 11),
            ),
          )
        ],
      ),
    );
  }

  // TAB 1: Work Hour Cost Translator
  Widget _buildTranslatorTab(double workHoursNeeded) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Work-Hour Purchasing Translator',
              'Convert any retail cost into real life working hours before buying.'),
          const SizedBox(height: 16),
          Card(
            color: const Color(0xFF1E293B),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Your Hourly Net Wage:',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ),
                      Text(
                        '\$${_hourlyWage.toStringAsFixed(2)}/hr',
                        style: const TextStyle(
                            color: Colors.tealAccent,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Slider(
                    value: _hourlyWage,
                    min: 5.0,
                    max: 150.0,
                    divisions: 145,
                    activeColor: Colors.tealAccent,
                    onChanged: (val) {
                      setState(() {
                        _hourlyWage = val;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Item Online Price (\$)',
                      labelStyle: const TextStyle(color: Colors.grey),
                      prefixIcon:
                          const Icon(Icons.shopping_cart, color: Colors.indigo),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.white70),
                      ),
                    ),
                    onChanged: (val) {
                      final parsed = double.tryParse(val);
                      if (parsed != null && parsed >= 0) {
                        setState(() {
                          _itemPrice = parsed;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo.shade900, const Color(0xFF1E293B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.indigo.shade400, width: 1),
            ),
            child: Column(
              children: [
                const Text(
                  'REAL COST IN LIFE HOURS',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${workHoursNeeded.toStringAsFixed(1)} Hours',
                  style: const TextStyle(
                    color: Colors.amber,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You must work ${workHoursNeeded.toStringAsFixed(1)} uninterrupted hours just to earn back \$${_itemPrice.toStringAsFixed(2)}.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade700,
                    minimumSize: const Size(double.infinity, 44),
                  ),
                  icon: const Icon(Icons.favorite, color: Colors.white),
                  label: const Text(
                    'I will skip this purchase!',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  onPressed: () {
                    _triggerFloatingNotification(
                        'Awesome! You just saved ${workHoursNeeded.toStringAsFixed(1)} hours of labor!');
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: Impulse Shield & Compound Savings Visualizer
  Widget _buildSavingsVisualizerTab(double compoundSavings) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Impulse Compound Simulator',
              'Visualize how skipping small micro-purchases builds wealth over time.'),
          const SizedBox(height: 16),
          Card(
            color: const Color(0xFF1E293B),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Micro Impulse Saved: \$${_dailySaved.toStringAsFixed(1)}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15),
                  ),
                  Slider(
                    value: _dailySaved,
                    min: 1.0,
                    max: 50.0,
                    divisions: 49,
                    activeColor: Colors.amber,
                    onChanged: (val) {
                      setState(() {
                        _dailySaved = val;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Time Horizon: $_targetYears Years',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15),
                  ),
                  Row(
                    children: [1, 3, 5, 10].map((years) {
                      final isSelected = _targetYears == years;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0, top: 8.0),
                        child: ChoiceChip(
                          label: Text('$years Yrs'),
                          selected: isSelected,
                          selectedColor: Colors.indigo,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _targetYears = years;
                              });
                            }
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.tealAccent.withOpacity(0.4)),
            ),
            child: Column(
              children: [
                const Text(
                  'POTENTIAL INVESTMENT VALUE (7% return)',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$${compoundSavings.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.tealAccent,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: (_dailySaved / 50.0).clamp(0.1, 1.0),
                  backgroundColor: Colors.grey.shade800,
                  color: Colors.amber,
                  minHeight: 8,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFeatureBadge(
                      Icons.star,
                      'Retirement Boost',
                      Colors.indigo,
                    ),
                    _buildFeatureBadge(
                      Icons.check,
                      'Zero Risk',
                      Colors.teal,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: Pantry Micro-Meal Decision Matrix
  Widget _buildDecisionMatrixTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Pantry Micro-Meal Decider',
              'Overcome daily food indecision in 5 seconds using your fridge leftovers.'),
          const SizedBox(height: 16),
          const Text(
            'Select Available Ingredients:',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _pantryItems.map((item) {
              final isSelected = _selectedPantry.contains(item);
              return FilterChip(
                label: Text(item),
                selected: isSelected,
                selectedColor: Colors.indigo,
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedPantry.add(item);
                    } else {
                      _selectedPantry.remove(item);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.casino, color: Colors.tealAccent),
            label: const Text(
              'Decide My Meal Now',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15),
            ),
            onPressed: _generateMealSuggestion,
          ),
          const SizedBox(height: 20),
          if (_suggestedMeal.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.amber, width: 1),
              ),
              child: Row(
                children: [
                  const Icon(Icons.restaurant, color: Colors.amber, size: 30),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'SUGGESTED DISH',
                          style: TextStyle(
                              color: Colors.grey,
                              fontSize: 10,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _suggestedMeal,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
        ],
      ),
    );
  }

  // TAB 4: Floating HUD Settings & Notification Controls
  Widget _buildHudSettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Floating Overlay & Permissions Center',
              'Configure system level simulated ambient notifications and floating HUD controls.'),
          const SizedBox(height: 16),
          Card(
            color: const Color(0xFF1E293B),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Enable Floating Bubble HUD',
                      style: TextStyle(color: Colors.white)),
                  subtitle: const Text(
                      'Renders draggable overlay bubble over active screens',
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                  value: _isHudEnabled,
                  activeColor: Colors.tealAccent,
                  onChanged: (val) {
                    setState(() {
                      _isHudEnabled = val;
                    });
                  },
                ),
                const Divider(color: Colors.white70, height: 1),
                ListTile(
                  leading: const Icon(Icons.notifications, color: Colors.amber),
                  title: const Text('Test Contextual Notification',
                      style: TextStyle(color: Colors.white)),
                  subtitle: const Text('Trigger simulated system floating banner',
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo),
                    onPressed: () {
                      _triggerFloatingNotification(
                          'Smart Alert: You spent 15 mins on this screen!');
                    },
                    child: const Text('Test HUD',
                        style: TextStyle(color: Colors.white, fontSize: 11)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info, color: Colors.tealAccent, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Why ImpulseGuard HUD is Powerful',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'By keeping an active floating overlay, ImpulseGuard intervenes at the exact moment of micro-purchases, saving typical users \$150-\$400 every single month.',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          softWrap: true,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
          softWrap: true,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildFeatureBadge(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}