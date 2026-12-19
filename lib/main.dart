import 'package:flutter/material.dart';

void main() {
  runApp(const OmniPulseApp());
}

class OmniPulseApp extends StatelessWidget {
  const OmniPulseApp({super.key});

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'OmniPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
          primary: Colors.indigoAccent,
          secondary: Colors.deepOrangeAccent,
          surface: const Color(0xFF1E1E2C),
        ),
        scaffoldBackgroundColor: const Color(0xFF12121C),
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

  // Global App States
  bool _overlayPermission = true;
  bool _notificationPermission = true;
  bool _isFloatingBubbleActive = false;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      FloatingHubTab(
        overlayPermission: _overlayPermission,
        notificationPermission: _notificationPermission,
        isBubbleActive: _isFloatingBubbleActive,
        onToggleOverlay: (val) => setState(() => _overlayPermission = val),
        onToggleNotif: (val) => setState(() => _notificationPermission = val),
        onToggleBubble: (val) => setState(() => _isFloatingBubbleActive = val),
      ),
      const ToneRefinerTab(),
      const ImpulseCalculatorTab(),
      const PantryMealTab(),
      const DecisionMatrixTab(),
    ];

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            IndexedStack(
              index: _currentIndex,
              children: pages,
            ),
            if (_isFloatingBubbleActive)
              Positioned(
                top: 40,
                right: 16,
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('OmniPulse Floating Overlay Active! Tap to quick-solve.'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.indigoAccent.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.indigoAccent.withOpacity(0.5),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.bolt, color: Colors.amber, size: 20),
                        SizedBox(width: 6),
                        Text(
                          'OmniPulse Active',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E1E2C),
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Floating Hub',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Tone Crafter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Impulse Check',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Pantry Meal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.psychology),
            label: 'Decision',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 1. FLOATING OVERLAY HUB TAB
// ==========================================
class FloatingHubTab extends StatelessWidget {
  final bool overlayPermission;
  final bool notificationPermission;
  final bool isBubbleActive;
  final ValueChanged<bool> onToggleOverlay;
  final ValueChanged<bool> onToggleNotif;
  final ValueChanged<bool> onToggleBubble;

  const FloatingHubTab({
    super.key,
    required this.overlayPermission,
    required this.notificationPermission,
    required this.isBubbleActive,
    required this.onToggleOverlay,
    required this.onToggleNotif,
    required this.onToggleBubble,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.indigoAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.layers, color: Colors.indigoAccent, size: 28),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'OmniPulse Hub',
                      style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'System Floating Companion & Permissions',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Active Mode Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isBubbleActive
                    ? [Colors.indigo.shade800, Colors.deepPurple.shade900]
                    : [const Color(0xFF2A2A3D), const Color(0xFF1E1E2C)],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isBubbleActive ? Colors.indigoAccent : Colors.grey.withOpacity(0.3),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isBubbleActive ? Icons.bubble_chart : Icons.bubble_chart_outlined,
                          color: isBubbleActive ? Colors.amber : Colors.grey,
                          size: 30,
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Floating Smart Overlay',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                            ),
                            Text(
                              isBubbleActive ? 'Status: ACTIVE on screen' : 'Status: Disabled',
                              style: TextStyle(
                                fontSize: 12,
                                color: isBubbleActive ? Colors.greenAccent : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Switch(
                      value: isBubbleActive,
                      onChanged: overlayPermission ? onToggleBubble : null,
                      activeColor: Colors.amber,
                    ),
                  ],
                ),
                if (!overlayPermission)
                  Padding(
                    padding: const EdgeInsets.only(top: 12.0),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.redAccent, size: 16),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Enable "Display Over Apps" permission to activate floating companion.',
                              style: TextStyle(fontSize: 11, color: Colors.redAccent),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Text(
            'System Permission Controls',
            style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),

          Card(
            color: const Color(0xFF1E1E2C),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Display Over Other Apps', style: TextStyle(fontSize: 14, color: Colors.white)),
                  subtitle: const Text('Allows overlay tools on top of social/messaging apps', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  value: overlayPermission,
                  activeColor: Colors.indigoAccent,
                  onChanged: (val) {
                    onToggleOverlay(val);
                    if (!val && isBubbleActive) onToggleBubble(false);
                  },
                ),
                const Divider(height: 1, color: Colors.white70),
                SwitchListTile(
                  title: const Text('Floating Ambient Notifications', style: TextStyle(fontSize: 14, color: Colors.white)),
                  subtitle: const Text('Sends contextual micro-reminders & instant reply shortcuts', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  value: notificationPermission,
                  activeColor: Colors.indigoAccent,
                  onChanged: onToggleNotif,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Text(
            'Instant Micro-Tools Bar',
            style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAxisAlignment.start,
            children: [
              _buildToolChip(context, Icons.security, 'Privacy Shield', 'Active'),
              _buildToolChip(context, Icons.bolt, 'Impulse Guard', 'Ready'),
              _buildToolChip(context, Icons.tune, 'Tone Refiner', 'Standby'),
              _buildToolChip(context, Icons.lightbulb, 'Life Hacks', '12 Tips'),
            ],
          ),

          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2C),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white70),
            ),
            child: const Row(
              children: [
                Icon(Icons.star, color: Colors.amber),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'OmniPulse works in the background to solve instant everyday friction. Keep app open or floating bubble enabled for fast access.',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                    softWrap: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolChip(BuildContext context, IconData icon, String title, String badge) {
    return Container(
      width: (MediaQuery.of(context).size.width - 44) / 2,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white70),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigoAccent, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  badge,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 2. SMART TONE & REPLY REFINER TAB
// ==========================================
class ToneRefinerTab extends StatefulWidget {
  const ToneRefinerTab({super.key});

  @override
  State<ToneRefinerTab> createState() => _ToneRefinerTabState();
}

class _ToneRefinerTabState extends State<ToneRefinerTab> {
  final TextEditingController _inputController = TextEditingController();
  String _selectedTone = 'Polite Refusal';
  String _refinedOutput = '';

  final Map<String, List<String>> _premadeScenarios = {
    'Polite Refusal': [
      'Thanks for reaching out! Unfortunately, I won\'t be able to commit to this right now due to existing priorities.',
      'I really appreciate you thinking of me, but I have to pass this time around. Let\'s keep in touch!',
    ],
    'Professional Delay': [
      'Thanks for your patience. I am currently reviewing the details and will get back to you with a full update by tomorrow afternoon.',
      'I wanted to acknowledge receipt of this. I am actively looking into it and will follow up shortly.',
    ],
    'Assertive Boundaries': [
      'I am currently offline and will respond to work communications during regular hours tomorrow morning.',
      'I understand this is urgent, but I am unable to take on additional requests outside our agreed scope.',
    ],
    'Warm & Friendly': [
      'Hey! So great to hear from you. I\'d love to catch up soon, let me check my schedule and get back to you!',
      'That sounds awesome! Thanks a lot for sharing this with me.',
    ],
  };

  void _refineText() {
    final raw = _inputController.text.trim();
    final templates = _premadeScenarios[_selectedTone]!;
    if (raw.isEmpty) {
      setState(() => _refinedOutput = templates[0]);
    } else {
      setState(() {
        if (_selectedTone == 'Polite Refusal') {
          _refinedOutput = 'Regarding "$raw": I really appreciate you asking, but I am currently unable to take this on. Thanks so much for understanding!';
        } else if (_selectedTone == 'Professional Delay') {
          _refinedOutput = 'Thanks for your note about "$raw". I am reviewing this now and will follow up with complete details shortly.';
        } else if (_selectedTone == 'Assertive Boundaries') {
          _refinedOutput = 'I acknowledge your message regarding "$raw". I will address this during standard hours tomorrow.';
        } else {
          _refinedOutput = 'Hey! Thanks for bringing up "$raw". That sounds interesting, let\'s chat more about it soon!';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.deepOrangeAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.message, color: Colors.deepOrangeAccent, size: 28),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Smart Tone Crafter',
                      style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'Convert awkward thoughts into perfect replies',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          const Text('1. Select Response Vibe:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
          const SizedBox(height: 8),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _premadeScenarios.keys.map((tone) {
              final isSelected = tone == _selectedTone;
              return ChoiceChip(
                label: Text(tone),
                selected: isSelected,
                selectedColor: Colors.deepOrangeAccent,
                backgroundColor: const Color(0xFF1E1E2C),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (selected) {
                  if (selected) setState(() => _selectedTone = tone);
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 20),
          const Text('2. What do you roughly want to say? (Optional)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
          const SizedBox(height: 8),

          TextField(
            controller: _inputController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'e.g., I don\'t want to go to party tonight cause I\'m tired',
              hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
              filled: true,
              fillColor: Color(0xFF1E1E2C),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _refineText,
              icon: const Icon(Icons.auto_fix_high, color: Colors.white),
              label: const Text('Polite & Refine Message', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrangeAccent,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),

          if (_refinedOutput.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Text('Perfectly Phrased Output:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E2C),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepOrangeAccent.withOpacity(0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _refinedOutput,
                    style: const TextStyle(fontSize: 14, color: Colors.white, height: 1.4),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Copied to clipboard!')),
                          );
                        },
                        icon: const Icon(Icons.copy, size: 16, color: Colors.deepOrangeAccent),
                        label: const Text('Copy Text', style: TextStyle(color: Colors.deepOrangeAccent, fontSize: 12)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ==========================================
// 3. IMPULSE BUY & LIFE-VALUE CONVERTER TAB
// ==========================================
class ImpulseCalculatorTab extends StatefulWidget {
  const ImpulseCalculatorTab({super.key});

  @override
  State<ImpulseCalculatorTab> createState() => _ImpulseCalculatorTabState();
}

class _ImpulseCalculatorTabState extends State<ImpulseCalculatorTab> {
  double _hourlyWage = 25.0;
  double _itemPrice = 120.0;
  final TextEditingController _itemNameController = TextEditingController(text: 'Sneakers');

  @override
  Widget build(BuildContext context) {
    final double workHoursNeeded = _itemPrice / (_hourlyWage > 0 ? _hourlyWage : 1);
    final double coffeesEquivalent = _itemPrice / 5.0;
    final double mealsEquivalent = _itemPrice / 15.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.monetization_on, color: Colors.teal, size: 28),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Impulse Reality Check',
                      style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'Is this item really worth your actual life hours?',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Item Name Input
          TextField(
            controller: _itemNameController,
            onChanged: (v) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'What are you planning to buy?',
              labelStyle: TextStyle(color: Colors.grey, fontSize: 13),
              filled: true,
              fillColor: Color(0xFF1E1E2C),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Hourly Wage Slider
          Card(
            color: const Color(0xFF1E1E2C),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Your Net Hourly Income:', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      Text('\$${_hourlyWage.toStringAsFixed(0)} / hr', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontSize: 16)),
                    ],
                  ),
                  Slider(
                    value: _hourlyWage,
                    min: 5,
                    max: 150,
                    divisions: 29,
                    activeColor: Colors.teal,
                    onChanged: (val) => setState(() => _hourlyWage = val),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Item Price Slider
          Card(
            color: const Color(0xFF1E1E2C),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Item Purchase Price:', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      Text('\$${_itemPrice.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.amber, fontSize: 16)),
                    ],
                  ),
                  Slider(
                    value: _itemPrice,
                    min: 10,
                    max: 1000,
                    divisions: 99,
                    activeColor: Colors.amber,
                    onChanged: (val) => setState(() => _itemPrice = val),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Reality Breakdown Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade900.withOpacity(0.6), const Color(0xFF1E1E2C)],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.teal.withOpacity(0.4)),
            ),
            child: Column(
              children: [
                Text(
                  'REAL COST OF "${_itemNameController.text.toUpperCase()}"',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.tealAccent, letterSpacing: 1),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      workHoursNeeded.toStringAsFixed(1),
                      style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    const SizedBox(width: 8),
                    const Text('Hours of Work', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(color: Colors.white70),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildConversionMetric(Icons.local_cafe, '${coffeesEquivalent.toStringAsFixed(0)} Coffees'),
                    _buildConversionMetric(Icons.fastfood, '${mealsEquivalent.toStringAsFixed(0)} Full Meals'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConversionMetric(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.amber, size: 20),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.white70, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

// ==========================================
// 4. PANTRY MICRO-MEAL RESOLVER TAB
// ==========================================
class PantryMealTab extends StatefulWidget {
  const PantryMealTab({super.key});

  @override
  State<PantryMealTab> createState() => _PantryMealTabState();
}

class _PantryMealTabState extends State<PantryMealTab> {
  final List<String> _availableIngredients = [
    'Eggs', 'Rice', 'Bread', 'Cheese', 'Tomatoes', 'Onions', 'Garlic', 'Pasta', 'Canned Tuna', 'Potatoes'
  ];

  final Set<String> _selectedIngredients = {'Eggs', 'Bread'};

  final List<Map<String, String>> _recipeDatabase = [
    {
      'title': 'Classic French Toast & Scramble',
      'ingredients': 'Eggs, Bread',
      'prep': '10 mins',
      'steps': 'Whisk eggs with a pinch of salt/sugar, dip bread and pan-fry in butter until golden.'
    },
    {
      'title': 'Cheesy Garlic Bread',
      'ingredients': 'Bread, Cheese, Garlic',
      'prep': '8 mins',
      'steps': 'Toast bread, rub raw garlic clove over warm toast, top with cheese and grill until melted.'
    },
    {
      'title': 'Quick Fried Rice',
      'ingredients': 'Rice, Eggs, Garlic, Onions',
      'prep': '12 mins',
      'steps': 'Sauté garlic and onions, push to side, scramble eggs, fold in cold cooked rice with soy sauce.'
    },
    {
      'title': 'Tuna Pasta Melt',
      'ingredients': 'Pasta, Canned Tuna, Cheese',
      'prep': '15 mins',
      'steps': 'Boil pasta, mix in drained canned tuna, cover with cheese and let warm melt under cover.'
    },
    {
      'title': 'Crispy Potato Egg Hash',
      'ingredients': 'Potatoes, Eggs, Onions',
      'prep': '15 mins',
      'steps': 'Dice potatoes thin, fry until crispy with onions, crack eggs directly on top and cover.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filter matching recipes
    final matchingRecipes = _recipeDatabase.where((recipe) {
      final reqs = recipe['ingredients']!.split(', ');
      return reqs.any((req) => _selectedIngredients.contains(req));
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.restaurant, color: Colors.green, size: 28),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pantry Meal Resolver',
                      style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'What to cook with items in your fridge right now',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          const Text('Tap ingredients you have right now:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
          const SizedBox(height: 10),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _availableIngredients.map((item) {
              final isSelected = _selectedIngredients.contains(item);
              return FilterChip(
                label: Text(item),
                selected: isSelected,
                selectedColor: Colors.green.shade700,
                backgroundColor: const Color(0xFF1E1E2C),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedIngredients.add(item);
                    } else {
                      _selectedIngredients.remove(item);
                    }
                  });
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Suggested Micro-Meals:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
              Text('${matchingRecipes.length} recipes', style: const TextStyle(fontSize: 12, color: Colors.green)),
            ],
          ),
          const SizedBox(height: 12),

          if (matchingRecipes.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E2C),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text('Select at least 1 ingredient to discover meal ideas.', style: TextStyle(color: Colors.grey, fontSize: 13)),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: matchingRecipes.length,
              itemBuilder: (context, index) {
                final recipe = matchingRecipes[index];
                return Card(
                  color: const Color(0xFF1E1E2C),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                recipe['title']!,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                recipe['prep']!,
                                style: const TextStyle(fontSize: 11, color: Colors.greenAccent, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Uses: ${recipe['ingredients']}',
                          style: const TextStyle(fontSize: 12, color: Colors.amber),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          recipe['steps']!,
                          style: const TextStyle(fontSize: 13, color: Colors.white70, height: 1.3),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

// ==========================================
// 5. MICRO-DECISION DILEMMA MATRIX TAB
// ==========================================
class DecisionMatrixTab extends StatefulWidget {
  const DecisionMatrixTab({super.key});

  @override
  State<DecisionMatrixTab> createState() => _DecisionMatrixTabState();
}

class _DecisionMatrixTabState extends State<DecisionMatrixTab> {
  final TextEditingController _optionAController = TextEditingController(text: 'Cook Dinner at Home');
  final TextEditingController _optionBController = TextEditingController(text: 'Order Takeout');

  double _energyLevel = 3.0; // 1-5 scale
  String? _winningDecision;

  void _resolveDilemma() {
    final optA = _optionAController.text.trim();
    final optB = _optionBController.text.trim();

    if (optA.isEmpty || optB.isEmpty) return;

    // Smart Micro logic: low energy favors convenience (Option B), high energy favors constructive choice (Option A)
    setState(() {
      if (_energyLevel <= 2) {
        _winningDecision = optB;
      } else if (_energyLevel >= 4) {
        _winningDecision = optA;
      } else {
        // Random tie-break
        _winningDecision = (DateTime.now().millisecondsSinceEpoch % 2 == 0) ? optA : optB;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.purple.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.psychology, color: Colors.purpleAccent, size: 28),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dilemma Matrix',
                      style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'Break daily micro-decision fatigue in 5 seconds',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Option A Input
          TextField(
            controller: _optionAController,
            decoration: const InputDecoration(
              labelText: 'Option A',
              labelStyle: TextStyle(color: Colors.indigoAccent, fontSize: 13),
              filled: true,
              fillColor: Color(0xFF1E1E2C),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 12),

          const Center(child: Text('VS', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
          const SizedBox(height: 12),

          // Option B Input
          TextField(
            controller: _optionBController,
            decoration: const InputDecoration(
              labelText: 'Option B',
              labelStyle: TextStyle(color: Colors.deepOrangeAccent, fontSize: 13),
              filled: true,
              fillColor: Color(0xFF1E1E2C),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),

          const SizedBox(height: 20),
          Card(
            color: const Color(0xFF1E1E2C),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Current Personal Energy Level:', style: TextStyle(fontSize: 13, color: Colors.grey)),
                      Text('${_energyLevel.toInt()} / 5', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.purpleAccent)),
                    ],
                  ),
                  Slider(
                    value: _energyLevel,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    activeColor: Colors.purpleAccent,
                    onChanged: (val) => setState(() => _energyLevel = val),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _resolveDilemma,
              icon: const Icon(Icons.bolt, color: Colors.white),
              label: const Text('Resolve Dilemma Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),

          if (_winningDecision != null) ...[
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple.shade900, const Color(0xFF1E1E2C)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.purpleAccent),
              ),
              child: Column(
                children: [
                  const Text(
                    'OPTIMAL CHOICE RESOLUTION',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.purpleAccent, letterSpacing: 1),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _winningDecision!,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.amber),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Execute this decision without second-guessing for maximum mental clarity!',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}