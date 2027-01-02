import 'package:flutter/material.dart';

void main() {
  runApp(const BubbleGuardApp());
}

class BubbleGuardApp extends StatelessWidget {
  const BubbleGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BubbleGuard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFA5B4FC),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      themeMode: ThemeMode.system,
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
  bool _isFloatingEnabled = true;
  bool _isNotificationEnabled = true;
  Offset _bubblePosition = const Offset(20, 150);
  double _savedTotalMoney = 245.50;

  // Impulse Shield State
  final TextEditingController _itemNameController =
      TextEditingController(text: 'Wireless Headphones');
  final TextEditingController _itemPriceController =
      TextEditingController(text: '129.99');
  final TextEditingController _wageController =
      TextEditingController(text: '22.50');
  double _impulseUrgency = 4.0;

  // Social Script State
  String _selectedCategory = 'Declining Plans';
  String _selectedTone = 'Polite & Soft';
  String _generatedScript =
      "Hey! Thanks so much for thinking of me! I'm completely drained from this week and need a quiet night to reset. Let's definitely catch up next week instead!";

  // Decision Matrix State
  final TextEditingController _decisionTopicController =
      TextEditingController(text: 'Accept New Job Offer');
  final List<Map<String, dynamic>> _prosList = [
    {'title': 'Higher Salary (+\$15k)', 'weight': 5},
    {'title': 'Remote work options', 'weight': 4},
  ];
  final List<Map<String, dynamic>> _consList = [
    {'title': 'Longer daily commute', 'weight': 3},
    {'title': 'New unfamiliar team', 'weight': 2},
  ];

  @override
  void dispose() {
    _itemNameController.dispose();
    _itemPriceController.dispose();
    _wageController.dispose();
    _decisionTopicController.dispose();
    super.dispose();
  }

  void _updateScript() {
    setState(() {
      if (_selectedCategory == 'Declining Plans') {
        if (_selectedTone == 'Polite & Soft') {
          _generatedScript =
              "Hey! Thanks so much for the invite! I'm pretty low on energy today and need a quiet evening. Let's do next week for sure!";
        } else if (_selectedTone == 'Firm & Direct') {
          _generatedScript =
              "Thanks for asking, but I won't be able to make it tonight. Have a great time!";
        } else {
          _generatedScript =
              "My couch and cat have held me hostage for the night! 🛋️ Definitely need to raincheck!";
        }
      } else if (_selectedCategory == 'Late Excuse') {
        if (_selectedTone == 'Polite & Soft') {
          _generatedScript =
              "So sorry! I got held up unexpectedly with urgent matters. Running about 15 minutes behind!";
        } else if (_selectedTone == 'Firm & Direct') {
          _generatedScript =
              "Apologies for the delay. Traffic is backed up, updating ETA to 20 minutes late.";
        } else {
          _generatedScript =
              "I fought the snooze button and the snooze button won! ⏰ Sprinting over now!";
        }
      } else if (_selectedCategory == 'Asking Money Back') {
        if (_selectedTone == 'Polite & Soft') {
          _generatedScript =
              "Hey! Just organizing my monthly budget—whenever you have a second, could you Send over the \$ for dinner last week?";
        } else if (_selectedTone == 'Firm & Direct') {
          _generatedScript =
              "Hi there, sending a quick reminder for the \$45 from last weekend's bill. Thanks!";
        } else {
          _generatedScript =
              "Hey friend! My wallet is weeping 💸 Drop that split bill amount whenever you can!";
        }
      } else {
        _generatedScript =
            "Thanks for reaching out! I am currently focused on a priority task and will respond in detail by end of day.";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildTopHeader(theme),
                if (_isNotificationEnabled) _buildNotificationBanner(theme),
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex,
                    children: [
                      _buildFloatingOverlayTab(theme),
                      _buildImpulseShieldTab(theme),
                      _buildSocialScriptTab(theme),
                      _buildDecisionMatrixTab(theme),
                    ],
                  ),
                ),
              ],
            ),
            if (_isFloatingEnabled)
              Positioned(
                left: _bubblePosition.dx,
                top: _bubblePosition.dy,
                child: GestureDetecatorWidget(
                  onPanUpdate: (details) {
                    setState(() {
                      double newX = _bubblePosition.dx + details.delta.dx;
                      double newY = _bubblePosition.dy + details.delta.dy;
                      newX = newX.clamp(0.0, screenSize.width - 65.0);
                      newY = newY.clamp(0.0, screenSize.height - 180.0);
                      _bubblePosition = Offset(newX, newY);
                    });
                  },
                  child: _buildFloatingBubble(theme),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (idx) => setState(() => _currentIndex = idx),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Floating Assistant',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Impulse Shield',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble),
            label: 'Social Scripts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Decision Matrix',
          ),
        ],
      ),
    );
  }

  Widget _buildTopHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shield,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BubbleGuard Helper',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Saved \$${_savedTotalMoney.toStringAsFixed(2)} from emotional decisions',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              _isFloatingEnabled
                  ? Icons.layers
                  : Icons.layers_clear,
              color: _isFloatingEnabled ? theme.colorScheme.primary : Colors.grey,
            ),
            tooltip: 'Toggle Floating Assistant',
            onPressed: () {
              setState(() {
                _isFloatingEnabled = !_isFloatingEnabled;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationBanner(ThemeData theme) {
    return Container(
      width: double.infinity,
      color: theme.colorScheme.primary,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          const Icon(Icons.notifications_active, color: Colors.white, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Active Guard: Cool-Off Shield & Rapid Social Assist running',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
              softWrap: true,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          InkWell(
            onTap: () => setState(() => _isNotificationEnabled = false),
            child: const Icon(Icons.close, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingBubble(ThemeData theme) {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(30),
      color: Colors.indigo,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Colors.indigo, Colors.blueAccent],
          ),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.touch_app, color: Colors.white, size: 20),
            SizedBox(width: 6),
            Text(
              'Bubble Assist',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: FLOATING OVERLAY PERMISSIONS & QUICK CONTROLS
  Widget _buildFloatingOverlayTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.speed, color: Colors.indigo),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'System Floating Bubble Control',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'BubbleGuard floats over any app on your phone so you can immediately pause impulse purchases or get instant excuse scripts!',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Display Above Apps (Overlay)'),
                    subtitle: const Text('Simulates active system floating widget'),
                    value: _isFloatingEnabled,
                    activeColor: theme.colorScheme.primary,
                    onChanged: (val) {
                      setState(() {
                        _isFloatingEnabled = val;
                      });
                    },
                  ),
                  SwitchListTile(
                    title: const Text('Persistent Quick Notification'),
                    subtitle: const Text('Live status banner in system bar'),
                    value: _isNotificationEnabled,
                    activeColor: theme.colorScheme.primary,
                    onChanged: (val) {
                      setState(() {
                        _isNotificationEnabled = val;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Quick Emergency Tools',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildQuickActionButton(
                  theme,
                  icon: Icons.shield_outlined,
                  title: '1-Tap Cool Down',
                  color: Colors.teal,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Cool-Off Timer Initiated! Take 3 deep breaths.'),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildQuickActionButton(
                  theme,
                  icon: Icons.auto_awesome,
                  title: 'Random Excuse',
                  color: Colors.purple,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Copied: "Unexpected deadline came up, so sorry!"'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Decision Streak',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStreakBadge('🔥 7 Days', 'Streak'),
                      _buildStreakBadge('🛒 12', 'Impulses Stopped'),
                      _buildStreakBadge('💬 34', 'Scripts Generated'),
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

  Widget _buildStreakBadge(String val, String label) {
    return Column(
      children: [
        Text(
          val,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildQuickActionButton(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
              textAlign: TextAlign.center,
              softWrap: true,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: IMPULSE BUYING COOL-OFF SHIELD
  Widget _buildImpulseShieldTab(ThemeData theme) {
    final double price = double.tryParse(_itemPriceController.text) ?? 0.0;
    final double wage = double.tryParse(_wageController.text) ?? 1.0;
    final double hoursNeeded = wage > 0 ? (price / wage) : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Impulse Buy Reality Check',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _itemNameController,
                    decoration: const InputDecoration(
                      labelText: 'Item Name',
                      prefixIcon: Icon(Icons.shopping_bag),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _itemPriceController,
                          keyboardType: TextInputType.number,
                          onChanged: (v) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
                            prefixIcon: Icon(Icons.monetization_on),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _wageController,
                          keyboardType: TextInputType.number,
                          onChanged: (v) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Hourly Wage (\$)',
                            prefixIcon: Icon(Icons.access_time),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Urgency level right now: ${_impulseUrgency.toInt()}/5',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Slider(
                    value: _impulseUrgency,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    activeColor: Colors.amber,
                    label: _impulseUrgency.toInt().toString(),
                    onChanged: (val) {
                      setState(() {
                        _impulseUrgency = val;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Text(
                  'Labor Cost Conversion',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  '${hoursNeeded.toStringAsFixed(1)} Hours',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'You must work ~${hoursNeeded.toStringAsFixed(1)} hours of your life to pay for ${_itemNameController.text.isEmpty ? "this item" : _itemNameController.text} (\$$price).',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Pass & Save \$'),
                  onPressed: () {
                    setState(() {
                      _savedTotalMoney += price;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Awesome! You saved \$${price.toStringAsFixed(2)}!'),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.schedule),
                  label: const Text('Wait 24 Hours'),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('24-Hour Cool Off reminder set!'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // TAB 3: SOCIAL SCRIPT & EXCUSE STUDIO
  Widget _buildSocialScriptTab(ThemeData theme) {
    final categories = [
      'Declining Plans',
      'Late Excuse',
      'Asking Money Back',
      'Work Delay'
    ];
    final tones = ['Polite & Soft', 'Firm & Direct', 'Humorous'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Scenario Category',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: categories.map((cat) {
              final isSelected = _selectedCategory == cat;
              return ChoiceChip(
                label: Text(cat),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedCategory = cat;
                      _updateScript();
                    });
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Text(
            'Desired Tone',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: tones.map((tone) {
              final isSelected = _selectedTone == tone;
              return ChoiceChip(
                label: Text(tone),
                selected: isSelected,
                selectedColor: theme.colorScheme.secondaryContainer,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedTone = tone;
                      _updateScript();
                    });
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Ready Script',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.content_copy),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Script copied to clipboard!'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 8),
                  Text(
                    _generatedScript,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Regenerate Variation'),
                    onPressed: _updateScript,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 4: DECISION MATRIX
  Widget _buildDecisionMatrixTab(ThemeData theme) {
    int proScore = _prosList.fold(0, (sum, item) => sum + (item['weight'] as int));
    int conScore = _consList.fold(0, (sum, item) => sum + (item['weight'] as int));
    String recommendation = proScore >= conScore
        ? 'GO FOR IT (Pros outweigh Cons)'
        : 'RECONSIDER (Cons outweigh Pros)';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _decisionTopicController,
            decoration: const InputDecoration(
              labelText: 'Decision Topic',
              prefixIcon: Icon(Icons.help_outline),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: proScore >= conScore
                  ? Colors.green.withOpacity(0.15)
                  : Colors.red.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: proScore >= conScore ? Colors.green : Colors.red,
              ),
            ),
            child: Column(
              children: [
                Text(
                  'Recommendation',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  recommendation,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: proScore >= conScore ? Colors.green[800] : Colors.red[800],
                  ),
                  textAlign: TextAlign.center,
                  softWrap: true,
                ),
                const SizedBox(height: 8),
                Text(
                  'Pros Score: $proScore  |  Cons Score: $conScore',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PROS COLUMN
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Pros 👍',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Colors.green),
                          onPressed: () {
                            setState(() {
                              _prosList.add({
                                'title': 'New Advantage',
                                'weight': 3,
                              });
                            });
                          },
                        ),
                      ],
                    ),
                    ..._prosList.map(
                      (item) => Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title'],
                                style: const TextStyle(fontWeight: FontWeight.w600),
                                softWrap: true,
                              ),
                              Row(
                                children: [
                                  const Text('Weight: ', style: TextStyle(fontSize: 12)),
                                  Text(
                                    '${item['weight']}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // CONS COLUMN
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Cons 👎',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _consList.add({
                                'title': 'New Drawback',
                                'weight': 3,
                              });
                            });
                          },
                        ),
                      ],
                    ),
                    ..._consList.map(
                      (item) => Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title'],
                                style: const TextStyle(fontWeight: FontWeight.w600),
                                softWrap: true,
                              ),
                              Row(
                                children: [
                                  const Text('Weight: ', style: TextStyle(fontSize: 12)),
                                  Text(
                                    '${item['weight']}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class GestureDetecatorWidget extends StatelessWidget {
  final Widget child;
  final Function(DragUpdateDetails) onPanUpdate;

  const GestureDetecatorWidget({
    super.key,
    required final this.child,
    required final this.onPanUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: onPanUpdate,
      child: child,
    );
  }
}