import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MicroLifeApp());
}

class MicroLifeApp extends StatelessWidget {
  const MicroLifeApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MicroLife OS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const MainHomeScreen(),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;
  bool _isFloatingHudEnabled = true;
  bool _isHudExpanded = false;
  
  // Stats tracking for retention
  double _totalDollarsSaved = 145.50;
  int _decisionsMade = 28;
  int _streakDays = 5;

  // Global context dynamic floating message
  String _hudMessage = "Impulse Shield Active: You saved \$145.50 this week!";

  void _addSavings(double amount) {
    setState(() {
      _totalDollarsSaved += amount;
      _decisionsMade += 1;
      _hudMessage = "Saved \$${amount.toStringAsFixed(2)}! Total: \$${_totalDollarsSaved.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main Tab Content
            IndexedStack(
              index: _currentIndex,
              children: [
                ImpulseGuardTab(onSaveImpulse: _addSavings),
                DiplomaticMessageTab(),
                MicroMealDeciderTab(),
                UserDashboardTab(
                  totalSaved: _totalDollarsSaved,
                  decisionsCount: _decisionsMade,
                  streak: _streakDays,
                  isHudEnabled: _isFloatingHudEnabled,
                  onToggleHud: (val) {
                    setState(() {
                      _isFloatingHudEnabled = val;
                    });
                  },
                ),
              ],
            ),

            // Simulated Floating System Overlay HUD Bar
            if (_isFloatingHudEnabled)
              Positioned(
                top: 12,
                left: 16,
                right: 16,
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.indigo,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.bolt, color: Colors.amber, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _hudMessage,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  _isHudExpanded = !_isHudExpanded;
                                });
                              },
                              child: Icon(
                                _isHudExpanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        if (_isHudExpanded) ...[
                          const Divider(color: Colors.white70, height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildHudQuickAction(
                                icon: Icons.shield,
                                label: "Impulse Check",
                                onTap: () => setState(() => _currentIndex = 0),
                              ),
                              _buildHudQuickAction(
                                icon: Icons.chat,
                                label: "Quick Reply",
                                onTap: () => setState(() => _currentIndex = 1),
                              ),
                              _buildHudQuickAction(
                                icon: Icons.restaurant,
                                label: "Meal Pick",
                                onTap: () => setState(() => _currentIndex = 2),
                              ),
                            ],
                          ),
                        ]
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.monetization_on),
            label: 'Impulse Guard',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble),
            label: 'Text Helper',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            label: 'Meal Decider',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Profile & Hub',
          ),
        ],
      ),
    );
  }

  Widget _buildHudQuickAction({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: () {
        onTap();
        setState(() {
          _isHudExpanded = false;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 1: IMPULSE GUARD & WORK HOURS CALCULATOR
// -----------------------------------------------------------------------------
class ImpulseGuardTab extends StatefulWidget {
  final Function(double) onSaveImpulse;
  const ImpulseGuardTab({Key? key, required this.onSaveImpulse}) : super(key: key);

  @override
  State<ImpulseGuardTab> createState() => _ImpulseGuardTabState();
}

class _ImpulseGuardTabState extends State<ImpulseGuardTab> {
  final TextEditingController _itemController = TextEditingController(text: "Designer Sneakers");
  final TextEditingController _priceController = TextEditingController(text: "85.00");
  final TextEditingController _salaryController = TextEditingController(text: "3200.00");
  
  double _hoursOfLifeWork = 0;
  double _regretScore = 0; // 0 to 100
  String _verdict = "";
  Color _verdictColor = Colors.green;

  @override
  void initState() {
    super.initState();
    _calculateImpulse();
  }

  void _calculateImpulse() {
    final double price = double.tryParse(_priceController.text) ?? 0;
    final double monthlySalary = double.tryParse(_salaryController.text) ?? 1;

    // Assume 160 working hours per month
    final double hourlyWage = (monthlySalary / 160).clamp(0.1, 10000);
    final double hoursWorked = price / hourlyWage;

    // Regret index calculation formula based on relative cost
    final double ratio = price / monthlySalary;
    double regret = ratio * 300;
    if (regret > 100) regret = 100;

    String verdictText = "SAFE PURCHASE";
    Color verdictC = Colors.green;

    if (hoursWorked > 20 || ratio > 0.15) {
      verdictText = "DANGER: HIGH IMPULSE REGRET RISK!";
      verdictC = Colors.red;
    } else if (hoursWorked > 8 || ratio > 0.05) {
      verdictText = "THINK 24 HOURS BEFORE BUYING";
      verdictC = Colors.orange;
    }

    setState(() {
      _hoursOfLifeWork = hoursWorked;
      _regretScore = regret;
      _verdict = verdictText;
      _verdictColor = verdictC;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 70, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(Icons.shield_outlined, size: 40, color: Colors.teal),
                  const SizedBox(height: 8),
                  Text(
                    "Impulse Purchase Evaluator",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Translates money into real working hours of your life before you buy!",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _itemController,
            decoration: const InputDecoration(
              labelText: "Item / Service Name",
              prefixIcon: Icon(Icons.shopping_bag),
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => _calculateImpulse(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Price (\$) ",
                    prefixIcon: Icon(Icons.attach_money),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => _calculateImpulse(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _salaryController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Monthly Income (\$) ",
                    prefixIcon: Icon(Icons.account_balance_wallet),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => _calculateImpulse(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _verdictColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _verdictColor, width: 1.5),
            ),
            child: Column(
              children: [
                Text(
                  _verdict,
                  style: TextStyle(
                    color: _verdictColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        const Text("Life Hours Spent", style: TextStyle(fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(
                          "${_hoursOfLifeWork.toStringAsFixed(1)} hrs",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Container(height: 40, width: 1, color: Colors.grey),
                    Column(
                      children: [
                        const Text("Regret Index", style: TextStyle(fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(
                          "${_regretScore.toStringAsFixed(0)} / 100",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: _verdictColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final double price = double.tryParse(_priceController.text) ?? 0;
              if (price > 0) {
                widget.onSaveImpulse(price);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Awesome! You saved \$${price.toStringAsFixed(2)} by resisting impulse!",
                    ),
                    backgroundColor: Colors.teal,
                  ),
                );
              }
            },
            icon: const Icon(Icons.check_circle),
            label: const Text(
              "I Resisted This Purchase! (+Save Money)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 12),
          // AD MOB RETENTION PLACEHOLDER BANNER
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.withOpacity(0.3)),
            ),
            child: Row(
              children: const [
                Icon(Icons.stars, color: Colors.amber),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Ad Mobility Rewards: Lock in your streak daily to earn shopping vouchers!",
                    style: TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 2: DIPLOMATIC MESSAGE & CONFLICT REPLY GENERATOR
// -----------------------------------------------------------------------------
class DiplomaticMessageTab extends StatefulWidget {
  const DiplomaticMessageTab({Key? key}) : super(key: key);

  @override
  State<DiplomaticMessageTab> createState() => _DiplomaticMessageTabState();
}

class _DiplomaticMessageTabState extends State<DiplomaticMessageTab> {
  String _selectedScenario = "Decline Social Event";
  double _politenessLevel = 0.8; // 0.0 to 1.0
  double _firmnessLevel = 0.6; // 0.0 to 1.0

  final Map<String, List<String>> _scenarios = {
    "Decline Social Event": [
      "Hey! Thank you so much for inviting me. I have a prior commitment and won't be able to make it this time. Hope you guys have an awesome time!",
      "Thanks for thinking of me! I'm completely drained this week and need a quiet evening to reset. Let's definitely catch up next week!",
      "I won't be able to join today due to personal schedules, but thanks a lot for asking! Have fun!"
    ],
    "Ask Owed Money Back": [
      "Hey! Just checking in regarding the \$[Amount] from last time. Whenever you get a free moment, could you send that over? Thanks!",
      "Hope you're having a good day! Quick reminder about the money we split earlier. Let me know when you transferred it!",
      "Hey buddy, settling my monthly accounts right now. Could you please send over the owed balance today? Appreciate it!"
    ],
    "Delay Work Deadline": [
      "Hi team, I am currently finalizing the quality check on this task to ensure accuracy. I will deliver the complete file by tomorrow morning.",
      "Hello, to give this project the attention to detail it deserves, I need a quick extension of 24 hours. I'll share the final draft shortly.",
      "Hi! I encountered a minor bottleneck while completing this. I am resolving it now and will deliver the update by end of day."
    ],
    "Polite Price Negotiation": [
      "Hi there! I really love this item. Is there any flexibility on the price? I am ready to purchase immediately if we can agree on a lower rate.",
      "Hello! Thanks for the details. My budget for this is capped slightly lower. Would you consider an offer of \$[Amount]?",
      "Great item! I'm very interested. What is your absolute best cash price for an instant pickup today?"
    ]
  };

  String _generatedOutput = "";

  @override
  void initState() {
    super.initState();
    _updateGeneratedText();
  }

  void _updateGeneratedText() {
    final List<String>? options = _scenarios[_selectedScenario];
    if (options != null && options.isNotEmpty) {
      int index = 0;
      if (_firmnessLevel > 0.7) {
        index = options.length - 1;
      } else if (_politenessLevel > 0.6) {
        index = 0;
      } else {
        index = (options.length / 2).floor();
      }
      setState(() {
        _generatedOutput = options[index];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 70, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: Theme.of(context).colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(Icons.chat_bubble_outline, size: 40, color: Colors.indigo),
                  const SizedBox(height: 8),
                  Text(
                    "Diplomatic Conflict & Reply Generator",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Craft zero-awkwardness responses for sticky personal & work situations!",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Select Communication Scenario:",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: _scenarios.keys.map((scenario) {
              final isSelected = _selectedScenario == scenario;
              return ChoiceChip(
                label: Text(scenario),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedScenario = scenario;
                      _updateGeneratedText();
                    });
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Text(
            "Politeness Tone: ${(_politenessLevel * 100).toInt()}%",
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          Slider(
            value: _politenessLevel,
            activeColor: Colors.teal,
            onChanged: (val) {
              setState(() {
                _politenessLevel = val;
                _updateGeneratedText();
              });
            },
          ),
          Text(
            "Firmness Level: ${(_firmnessLevel * 100).toInt()}%",
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          Slider(
            value: _firmnessLevel,
            activeColor: Colors.deepOrange,
            onChanged: (val) {
              setState(() {
                _firmnessLevel = val;
                _updateGeneratedText();
              });
            },
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "GENERATED READY-TO-SEND TEXT:",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    Icon(Icons.copy, size: 16, color: Colors.grey),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  _generatedOutput,
                  style: const TextStyle(fontSize: 15, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: _generatedOutput));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Copied to clipboard! Ready to paste into WhatsApp/SMS."),
                  backgroundColor: Colors.indigo,
                ),
              );
            },
            icon: const Icon(Icons.content_copy),
            label: const Text(
              "Copy Response to Clipboard",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 3: PANTRY MICRO-MEAL DECIDER & SPINNER
// -----------------------------------------------------------------------------
class MicroMealDeciderTab extends StatefulWidget {
  const MicroMealDeciderTab({Key? key}) : super(key: key);

  @override
  State<MicroMealDeciderTab> createState() => _MicroMealDeciderTabState();
}

class _MicroMealDeciderTabState extends State<MicroMealDeciderTab> {
  final List<String> _availableIngredients = [
    "Eggs",
    "Bread",
    "Rice",
    "Tomatoes",
    "Cheese",
    "Noodles",
    "Onion",
    "Canned Tuna"
  ];

  final Set<String> _selectedIngredients = {"Eggs", "Bread"};

  String _suggestedMeal = "Crispy French Toast with Savory Onions";
  String _prepTime = "7 mins";

  final List<Map<String, String>> _recipes = [
    {
      "title": "5-Minute Garlic Egg Toast",
      "time": "5 mins",
      "desc": "Toast bread slices, scrambled eggs with diced tomatoes and salt."
    },
    {
      "title": "Quick Cheesy Fried Rice",
      "time": "8 mins",
      "desc": "Toss leftover rice with onions, scrambled egg, and melted cheese slices."
    },
    {
      "title": "Spiced Ramen Egg Bowls",
      "time": "6 mins",
      "desc": "Boil instant noodles, drop egg into broth during last 2 mins, top with fresh onions."
    },
    {
      "title": "Savory Tuna & Onion Melt",
      "time": "10 mins",
      "desc": "Mix tuna with diced onion, toast over bread with cheese slice in frying pan."
    }
  ];

  void _spinMealWheel() {
    final randomItem = (_recipes..shuffle()).first;
    setState(() {
      _suggestedMeal = randomItem["title"]!;
      _prepTime = randomItem["time"]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 70, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: Theme.of(context).colorScheme.tertiaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(Icons.restaurant, size: 40, color: Colors.deepOrange),
                  const SizedBox(height: 8),
                  Text(
                    "Emergency Pantry Meal Spinner",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onTertiaryContainer,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Select items currently in your fridge to instantly fix meal paralysis!",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Check What You Have Right Now:",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: _availableIngredients.map((ing) {
              final isChecked = _selectedIngredients.contains(ing);
              return FilterChip(
                label: Text(ing),
                selected: isChecked,
                onSelected: (val) {
                  setState(() {
                    if (val) {
                      _selectedIngredients.add(ing);
                    } else {
                      _selectedIngredients.remove(ing);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.deepOrange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.deepOrange.withOpacity(0.4)),
            ),
            child: Column(
              children: [
                const Icon(Icons.casino, size: 36, color: Colors.deepOrange),
                const SizedBox(height: 8),
                const Text(
                  "DECISION ENGINE SUGGESTION",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _suggestedMeal,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Chip(
                  avatar: const Icon(Icons.timer, size: 16),
                  label: Text("Ready in $_prepTime"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.deepOrange,
              foregroundColor: Colors.white,
            ),
            onPressed: _spinMealWheel,
            icon: const Icon(Icons.refresh),
            label: const Text(
              "Spin For Another Recipe!",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 4: USER DASHBOARD, OVERLAY PERMISSIONS & RETENTION HUB
// -----------------------------------------------------------------------------
class UserDashboardTab extends StatelessWidget {
  final double totalSaved;
  final int decisionsCount;
  final int streak;
  final bool isHudEnabled;
  final Function(bool) onToggleHud;

  const UserDashboardTab({
    Key? key,
    required this.totalSaved,
    required this.decisionsCount,
    required this.streak,
    required this.isHudEnabled,
    required this.onToggleHud,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 70, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.teal,
                child: Icon(Icons.person, color: Colors.white, size: 36),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Smart Micro-User",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Daily Efficiency Master",
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Gamified Metric Cards
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  context: context,
                  title: "Total Saved",
                  value: "\$${totalSaved.toStringAsFixed(2)}",
                  icon: Icons.savings,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildMetricCard(
                  context: context,
                  title: "Decisions Solved",
                  value: "$decisionsCount",
                  icon: Icons.check_circle,
                  color: Colors.teal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildMetricCard(
            context: context,
            title: "Daily Discipline Streak",
            value: "$streak Days 🔥",
            icon: Icons.local_fire_department,
            color: Colors.deepOrange,
          ),

          const SizedBox(height: 24),
          const Text(
            "App Preferences & Dynamic System Tools",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),

          SwitchListTile(
            title: const Text("Simulate Top Floating HUD Bar"),
            subtitle: const Text("Keeps decision tools quick-accessible anywhere in app"),
            value: isHudEnabled,
            onChanged: onToggleHud,
            secondary: const Icon(Icons.widgets, color: Colors.indigo),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.notifications_active, color: Colors.teal),
            title: const Text("Display Above Apps Permission"),
            subtitle: const Text("Simulated status: Active & Authorized"),
            trailing: const Icon(Icons.check_circle, color: Colors.green),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("System Permission status verified: Overlay Enabled."),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.share, color: Colors.purple),
            title: const Text("Invite Friends & Earn Rewards"),
            subtitle: const Text("Share your total savings counter on social media"),
            onTap: () {
              Clipboard.setData(
                ClipboardData(
                  text: "I saved \$${totalSaved.toStringAsFixed(2)} using MicroLife OS app!",
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Share link & savings summary copied to clipboard!"),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required BuildContext context,
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24),
              const Icon(Icons.trending_up, size: 16, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}