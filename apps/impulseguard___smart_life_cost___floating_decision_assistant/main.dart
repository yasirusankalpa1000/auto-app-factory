import 'package:flutter/material.dart';

void main() {
  runApp(const ImpulseGuardApp());
}

class ImpulseGuardApp extends StatelessWidget {
  const ImpulseGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ImpulseGuard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
          primary: Colors.indigo,
          secondary: Colors.teal,
        ),
        scaffoldBackgroundColor: const Color(0xFFAFAFA),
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
  
  // App state variables
  double _hourlyWage = 25.0;
  double _itemPrice = 120.0;
  String _itemName = 'Wireless Headphones';
  bool _showFloatingOverlay = true;
  bool _showNotificationBanner = true;
  
  // Savings state
  double _totalSaved = 485.0;
  final List<Map<String, dynamic>> _savedItems = [
    {'name': 'Designer Shoes', 'price': 150.0, 'hours': 6.0, 'date': 'Yesterday'},
    {'name': 'Gaming Keyboard', 'price': 85.0, 'hours': 3.4, 'date': '3 days ago'},
    {'name': 'Unnecessary Tech Gadget', 'price': 250.0, 'hours': 10.0, 'date': 'Last week'},
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildConverterTab(),
      _buildDecisionMatrixTab(),
      _buildVaultTab(),
      _buildSettingsTab(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: screens,
            ),
          ),
          
          // Simulated Persistent Floating Notification Banner
          if (_showNotificationBanner)
            Positioned(
              top: 10,
              left: 12,
              right: 12,
              child: SafeArea(
                child: Material(
                  elevation: 6,
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.indigo,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    child: Row(
                      children: [
                        const Icon(Icons.shield, color: Colors.amber, size: 24),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'ImpulseGuard Active: Save \$${_totalSaved.toStringAsFixed(0)} so far!',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _showNotificationBanner = false;
                            });
                          },
                          child: const Icon(Icons.close, color: Colors.white70, size: 20),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

          // Simulated Floating Assistant Overlay Widget
          if (_showFloatingOverlay)
            Positioned(
              bottom: 80,
              right: 16,
              child: DraggableFloatingWidget(
                totalSaved: _totalSaved,
                hourlyWage: _hourlyWage,
                onQuickCheck: () {
                  setState(() {
                    _currentIndex = 0;
                  });
                },
              ),
            ),
        ],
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
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Life Cost',
          ),
          NavigationDestination(
            icon: Icon(Icons.psychology_outlined),
            selectedIcon: Icon(Icons.psychology),
            label: 'Decision Guard',
          ),
          NavigationDestination(
            icon: Icon(Icons.savings_outlined),
            selectedIcon: Icon(Icons.savings),
            label: 'Impulse Vault',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_outlined),
            selectedIcon: Icon(Icons.tune),
            label: 'Floating Assistant',
          ),
        ],
      ),
    );
  }

  // --- TAB 1: LIFE COST CONVERTER ---
  Widget _buildConverterTab() {
    final double hoursNeeded = _hourlyWage > 0 ? _itemPrice / _hourlyWage : 0;
    final double daysNeeded = hoursNeeded / 8.0; // Based on 8h work day
    final double investmentGrowth5Yrs = _itemPrice * 1.46; // ~8% annual growth over 5 yrs

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 40), // Spacing for dynamic top notification banner
          Row(
            children: [
              const Icon(Icons.timer, color: Colors.indigo, size: 28),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'True Work-Hour Cost',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                  softWrap: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Calculate how many hours of your life you must trade for this purchase.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 20),

          // Input Cards
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Product / Item Name',
                      prefixIcon: Icon(Icons.shopping_bag_outlined),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) {
                      setState(() {
                        _itemName = val.isEmpty ? 'Item' : val;
                      });
                    },
                    controller: TextEditingController(text: _itemName)..selection = TextSelection.collapsed(offset: _itemName.length),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Price (\$) ',
                            prefixIcon: Icon(Icons.monetization_on_outlined),
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (val) {
                            setState(() {
                              _itemPrice = double.tryParse(val) ?? 0.0;
                            });
                          },
                          controller: TextEditingController(text: _itemPrice.toStringAsFixed(0))..selection = TextSelection.collapsed(offset: _itemPrice.toStringAsFixed(0).length),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Hourly Wage (\$) ',
                            prefixIcon: Icon(Icons.work_outline),
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (val) {
                            setState(() {
                              _hourlyWage = double.tryParse(val) ?? 0.0;
                            });
                          },
                          controller: TextEditingController(text: _hourlyWage.toStringAsFixed(0))..selection = TextSelection.collapsed(offset: _hourlyWage.toStringAsFixed(0).length),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Main Result Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: hoursNeeded > 10 ? [Colors.red.shade700, Colors.deepOrange] : [Colors.indigo, Colors.blue.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Text(
                  'THIS COSTS YOU EXACTLY',
                  style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${hoursNeeded.toStringAsFixed(1)} Work Hours',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '≈ ${daysNeeded.toStringAsFixed(1)} Full 8-Hour Work Days',
                  style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.w600, fontSize: 15),
                ),
                const Divider(color: Colors.white70, height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatColumn('Item Cost', '\$${_itemPrice.toStringAsFixed(0)}'),
                    _buildStatColumn('5-Yr Opp. Cost', '\$${investmentGrowth5Yrs.toStringAsFixed(0)}'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Quick Action Row
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Skip & Save Money', style: TextStyle(fontWeight: FontWeight.bold)),
                  onPressed: () {
                    setState(() {
                      _totalSaved += _itemPrice;
                      _savedItems.insert(0, {
                        'name': _itemName,
                        'price': _itemPrice,
                        'hours': hoursNeeded,
                        'date': 'Just now',
                      });
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Awesome! Saved \$${_itemPrice.toStringAsFixed(0)} added to your Vault!'),
                        backgroundColor: Colors.teal,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.psychology),
                  label: const Text('Take Decision Quiz'),
                  onPressed: () {
                    setState(() {
                      _currentIndex = 1;
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  // --- TAB 2: DECISION MATRIX ARCADE ---
  Widget _buildDecisionMatrixTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 40),
          Text(
            'Impulse Cool-Down Matrix',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Answer 4 quick micro-questions before tapping BUY on any store.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 16),
          const DecisionQuizWidget(),
        ],
      ),
    );
  }

  // --- TAB 3: IMPULSE SAVINGS VAULT ---
  Widget _buildVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 40),
          Row(
            children: [
              const Icon(Icons.savings, color: Colors.teal, size: 30),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Impulse Savings Vault',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Total Saved Card
          Card(
            color: Colors.teal.shade50,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.teal.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Text(
                    'TOTAL MONEY RECLAIMED',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${_totalSaved.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Equal to ${(_totalSaved / (_hourlyWage > 0 ? _hourlyWage : 25)).toStringAsFixed(1)} hours of free life time earned back!',
                    style: TextStyle(fontSize: 12, color: Colors.teal.shade800, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'Skipped Purchases History',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _savedItems.length,
            itemBuilder: (ctx, index) {
              final item = _savedItems[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.teal,
                    child: Icon(Icons.shield_outlined, color: Colors.white, size: 20),
                  ),
                  title: Text(
                    item['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  subtitle: Text('${item['date']} • Saved ${item['hours'].toStringAsFixed(1)} work hrs'),
                  trailing: Text(
                    '+\$${item['price'].toStringAsFixed(0)}',
                    style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // --- TAB 4: FLOATING ASSISTANT SETTINGS ---
  Widget _buildSettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 40),
          Text(
            'Overlay & Permissions',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Keep ImpulseGuard active on top of shopping apps like Amazon, eBay, and AliExpress.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 20),

          SwitchListTile(
            title: const Text('Simulate Floating Screen Overlay Widget', style: TextStyle(fontWeight: FontWeight.w600)),
            subtitle: const Text('Renders a quick draggable helper bar over apps.'),
            value: _showFloatingOverlay,
            onChanged: (val) {
              setState(() {
                _showFloatingOverlay = val;
              });
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Show Persistent Reminder Bar', style: TextStyle(fontWeight: FontWeight.w600)),
            subtitle: const Text('Displays real-time savings count in notification bar.'),
            value: _showNotificationBanner,
            onChanged: (val) {
              setState(() {
                _showNotificationBanner = val;
              });
            },
          ),
          const SizedBox(height: 20),

          Card(
            color: Colors.amber.shade50,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.amber.shade300),
            ),
            child: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.amber),
                      SizedBox(width: 8),
                      Text('Pro User Tip', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'When browsing online stores, use the floating widget to quickly calculate life-hours spent before adding items to shopping cart!',
                    style: TextStyle(fontSize: 13, color: Colors.black87),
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

// --- INTERACTIVE DRAGGABLE FLOATING OVERLAY COMPONENT ---
class DraggableFloatingWidget extends StatefulWidget {
  final double totalSaved;
  final double hourlyWage;
  final VoidCallback onQuickCheck;

  const DraggableFloatingWidget({
    super.key,
    required this.totalSaved,
    required this.hourlyWage,
    required this.onQuickCheck,
  });

  @override
  State<DraggableFloatingWidget> createState() => _DraggableFloatingWidgetState();
}

class _DraggableFloatingWidgetState extends State<DraggableFloatingWidget> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.indigo,
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(color: Colors.black87, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _expanded = !_expanded;
          });
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.shield, color: Colors.amber, size: 22),
            const SizedBox(width: 6),
            if (_expanded) ...[
              Text(
                'Saved: \$${widget.totalSaved.toStringAsFixed(0)}',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: widget.onQuickCheck,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Calc',
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 11),
                  ),
                ),
              ),
            ] else
              const Text(
                'Guard ON',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12),
              ),
          ],
        ),
      ),
    );
  }
}

// --- INTERACTIVE DECISION QUIZ WIDGET ---
class DecisionQuizWidget extends StatefulWidget {
  const DecisionQuizWidget({super.key});

  @override
  State<DecisionQuizWidget> createState() => _DecisionQuizWidgetState();
}

class _DecisionQuizWidgetState extends State<DecisionQuizWidget> {
  int _currentStep = 0;
  int _score = 0;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Will you still actively use this product in 3 months?',
      'options': [
        {'text': 'Definitely yes', 'pts': 2},
        {'text': 'Maybe / Unsure', 'pts': 0},
        {'text': 'Probably not', 'pts': -2},
      ]
    },
    {
      'question': 'Can you borrow, rent, or buy this used instead?',
      'options': [
        {'text': 'Yes, easily', 'pts': -2},
        {'text': 'Maybe', 'pts': 0},
        {'text': 'No, must buy new', 'pts': 1},
      ]
    },
    {
      'question': 'Are you buying this because of stress, boredom, or an ad?',
      'options': [
        {'text': 'Yes, emotional buy', 'pts': -3},
        {'text': 'A little bit', 'pts': -1},
        {'text': 'No, planned essential', 'pts': 3},
      ]
    },
    {
      'question': 'If you wait 24 hours, will you regret not buying it right now?',
      'options': [
        {'text': 'Yes, limited deal', 'pts': -1},
        {'text': 'I will test waiting 24h', 'pts': 3},
      ]
    },
  ];

  void _answerQuestion(int pts) {
    setState(() {
      _score += pts;
      _currentStep++;
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentStep = 0;
      _score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentStep >= _questions.length) {
      final bool shouldBuy = _score >= 3;

      return Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: shouldBuy ? Colors.green.shade50 : Colors.red.shade50,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Icon(
                shouldBuy ? Icons.check_circle : Icons.cancel,
                color: shouldBuy ? Colors.green : Colors.red,
                size: 48,
              ),
              const SizedBox(height: 12),
              Text(
                shouldBuy ? 'Green Light to Buy!' : 'Impulse Warning: Pause Purchase!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: shouldBuy ? Colors.green.shade900 : Colors.red.shade900,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                shouldBuy
                    ? 'Your responses indicate a well-thought-out need rather than a sudden impulse.'
                    : 'High probability of post-purchase regret! Wait 24 hours before spending.',
                style: const TextStyle(fontSize: 13, color: Colors.black87),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _resetQuiz,
                icon: const Icon(Icons.refresh),
                label: const Text('Test Another Purchase'),
              ),
            ],
          ),
        ),
      );
    }

    final q = _questions[_currentStep];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question ${_currentStep + 1} of ${_questions.length}',
                  style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Score: $_score',
                  style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              q['question'],
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            ...List.generate(
              (q['options'] as List).length,
              (index) {
                final opt = q['options'][index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                      alignment: Alignment.centerLeft,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () => _answerQuestion(opt['pts'] as int),
                    child: Text(
                      opt['text'],
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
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
}