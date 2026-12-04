import 'package:flutter/material.dart';

void main() {
  runApp(const ContextPulseApp());
}

class ContextPulseApp extends StatelessWidget {
  const ContextPulseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ContextPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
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
  bool _isFloatingOverlayEnabled = true;
  bool _isNotificationActive = true;
  Offset _bubblePosition = const Offset(20, 150);
  bool _showFloatingMenu = false;

  final List<String> _quickClipList = [
    'Meeting ID: 884-992-102 (Passcode: 4920)',
    'Grocery order reference: #LK-99201',
    'Wi-Fi password: Guest@Pulse2025!',
  ];

  void _addQuickClip(String text) {
    if (text.trim().isNotEmpty) {
      setState(() {
        _quickClipList.insert(0, text.trim());
      });
    }
  }

  void _deleteClip(int index) {
    setState(() {
      _quickClipList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ToneReframerPage(onSaveClip: _addQuickClip),
      AffordabilityCalculatorPage(),
      DecisionResolverPage(),
      StickyClipsPage(clips: _quickClipList, onDelete: _deleteClip, onAdd: _addQuickClip),
      SettingsPermissionPage(
        overlayEnabled: _isFloatingOverlayEnabled,
        notificationEnabled: _isNotificationActive,
        onOverlayToggle: (val) {
          setState(() {
            _isFloatingOverlayEnabled = val;
          });
        },
        onNotificationToggle: (val) {
          setState(() {
            _isNotificationActive = val;
          });
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.bubble_chart, color: Colors.deepPurple),
            SizedBox(width: 8),
            Text(
              'ContextPulse',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isFloatingOverlayEnabled ? Icons.layers : Icons.layers_clear,
              color: _isFloatingOverlayEnabled ? Colors.deepPurple : Colors.grey,
            ),
            tooltip: 'Toggle Dynamic Overlay Dock',
            onPressed: () {
              setState(() {
                _isFloatingOverlayEnabled = !_isFloatingOverlayEnabled;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _isFloatingOverlayEnabled
                        ? 'Floating Overlay Dynamic Dock Activated!'
                        : 'Floating Overlay Dock Hidden.',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: pages,
            ),
          ),
          if (_isFloatingOverlayEnabled)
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
                    _showFloatingMenu = !_showFloatingMenu;
                  });
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        shape: BoxShape.circle,
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black87,
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          )
                        ],
                      ),
                      child: const Icon(
                        Icons.flash_on,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    if (_showFloatingMenu)
                      Container(
                        margin: const EdgeInsets.only(top: 6),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black87,
                              blurRadius: 8,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  _currentIndex = 0;
                                  _showFloatingMenu = false;
                                });
                              },
                              child: const Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.chat, size: 16, color: Colors.deepPurple),
                                    SizedBox(width: 4),
                                    Text('Tone Fix', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                            const Divider(height: 8),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  _currentIndex = 1;
                                  _showFloatingMenu = false;
                                });
                              },
                              child: const Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.monetization_on, size: 16, color: Colors.green),
                                    SizedBox(width: 4),
                                    Text('Afford?', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Tone Fixer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Affordability',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.psychology),
            label: 'Decider',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Clips',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Controls',
          ),
        ],
      ),
    );
  }
}

// 1. SMART TEXT TONE REFRAMER
class ToneReframerPage extends StatefulWidget {
  final Function(String) onSaveClip;
  const ToneReframerPage({Key? key, required this.onSaveClip}) : super(key: key);

  @override
  State<ToneReframerPage> createState() => _ToneReframerPageState();
}

class _ToneReframerPageState extends State<ToneReframerPage> {
  final TextEditingController _textController = TextEditingController();
  String _selectedTone = 'Professional';
  String _transformedResult = '';

  final List<String> _tones = [
    'Professional',
    'Polite & Soft',
    'Firm & Direct',
    'Witty & Playful',
    'Apologetic',
  ];

  void _reframerText() {
    final input = _textController.text.trim();
    if (input.isEmpty) {
      setState(() {
        _transformedResult = 'Please type or paste a draft message above first!';
      });
      return;
    }

    String result = '';
    switch (_selectedTone) {
      case 'Professional':
        result = 'Dear recipient, regarding "$input", I would appreciate it if we could address this effectively at your earliest convenience.';
        break;
      case 'Polite & Soft':
        result = 'Hey there! Hope you are doing well 😊. Just wanted to gently check in about "$input". No rush at all!';
        break;
      case 'Firm & Direct':
        result = 'Hi. Please be advised regarding "$input". We need this resolved promptly to proceed. Thanks.';
        break;
      case 'Witty & Playful':
        result = 'Quick plot twist regarding "$input"! 🚀 Let me know your thoughts before the universe decides for us!';
        break;
      case 'Apologetic':
        result = 'Hi, I sincerely apologize for any delay or confusion regarding "$input". I am working to ensure this is handled right away.';
        break;
      default:
        result = input;
    }

    setState(() {
      _transformedResult = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.deepPurple.shade50,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: const Padding(
              padding: EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, color: Colors.deepPurple),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Smart Tone Polish: Reframing rough thoughts into ideal messages instant copy ready.',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Raw Draft Message:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _textController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'e.g. i cant come to work today im feeling sick',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Target Tone Mood:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: _tones.map((tone) {
              final isSelected = tone == _selectedTone;
              return ChoiceChip(
                label: Text(tone),
                selected: isSelected,
                selectedColor: Colors.deepPurple,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedTone = tone;
                    });
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: _reframerText,
              icon: const Icon(Icons.flash_on),
              label: const Text('Transform Message Tone', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 20),
          if (_transformedResult.isNotEmpty) ...[
            const Text(
              'Polished Result:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple.shade200),
                boxShadow: const [
                  BoxShadow(color: Colors.black87, blurRadius: 4, offset: Offset(0, 2))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _transformedResult,
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {
                          widget.onSaveClip(_transformedResult);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Saved to Floating Sticky Clips!')),
                          );
                        },
                        icon: const Icon(Icons.bookmark_add, size: 18),
                        label: const Text('Save Clip'),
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

// 2. "CAN I AFFORD THIS?" WORK-HOUR CONVERTER
class AffordabilityCalculatorPage extends StatefulWidget {
  const AffordabilityCalculatorPage({Key? key}) : super(key: key);

  @override
  State<AffordabilityCalculatorPage> createState() => _AffordabilityCalculatorPageState();
}

class _AffordabilityCalculatorPageState extends State<AffordabilityCalculatorPage> {
  final TextEditingController _monthlyIncomeController = TextEditingController(text: '1500');
  final TextEditingController _itemPriceController = TextEditingController(text: '75');
  final TextEditingController _workHoursPerWeek = TextEditingController(text: '40');

  double _hoursNeeded = 0;
  double _daysNeeded = 0;
  String _impactRating = '';
  Color _impactColor = Colors.green;

  void _calculateAffordability() {
    final income = double.tryParse(_monthlyIncomeController.text) ?? 0;
    final price = double.tryParse(_itemPriceController.text) ?? 0;
    final weeklyHours = double.tryParse(_workHoursPerWeek.text) ?? 40;

    if (income <= 0 || price <= 0 || weeklyHours <= 0) {
      return;
    }

    final monthlyHours = weeklyHours * 4.33;
    final hourlyRate = income / monthlyHours;

    final calculatedHours = price / hourlyRate;
    final calculatedDays = calculatedHours / (weeklyHours / 5);

    String rating = 'Low Financial Impact';
    Color ratingColor = Colors.green;

    if (calculatedHours > 40) {
      rating = 'High Risk! Costs more than 1 full week of work life.';
      ratingColor = Colors.red;
    } else if (calculatedHours > 8) {
      rating = 'Moderate Impact! Requires multiple work days to earn back.';
      ratingColor = Colors.orange;
    } else if (calculatedHours > 2) {
      rating = 'Minor Impact. Takes a few hours of life output.';
      ratingColor = Colors.teal;
    }

    setState(() {
      _hoursNeeded = calculatedHours;
      _daysNeeded = calculatedDays;
      _impactRating = rating;
      _impactColor = ratingColor;
    });
  }

  @override
  void initState() {
    super.initState();
    _calculateAffordability();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.green.shade50,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: const Padding(
              padding: EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Icon(Icons.monetization_on, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Micro-Purchase Evaluator: Translates price tag into real hours of your working life.',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _monthlyIncomeController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Monthly Income (\$)',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => _calculateAffordability(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _workHoursPerWeek,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Hours/Week',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => _calculateAffordability(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _itemPriceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Micro-Purchase Cost (\$)',
              hintText: 'e.g. 45',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => _calculateAffordability(),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _impactColor, width: 2),
              boxShadow: const [
                BoxShadow(color: Colors.black87, blurRadius: 6, offset: Offset(0, 3))
              ],
            ),
            child: Column(
              children: [
                const Text(
                  'This purchase costs you:',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  child: Text(
                    '${_hoursNeeded.toStringAsFixed(1)} Work Hours',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: _impactColor,
                    ),
                  ),
                ),
                Text(
                  '(≈ ${_daysNeeded.toStringAsFixed(1)} Full Work Days)',
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _impactColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _impactRating,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _impactColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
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

// 3. DAILY MICRO-DECISION RESOLVER
class DecisionResolverPage extends StatefulWidget {
  const DecisionResolverPage({Key? key}) : super(key: key);

  @override
  State<DecisionResolverPage> createState() => _DecisionResolverPageState();
}

class _DecisionResolverPageState extends State<DecisionResolverPage> {
  final List<String> _options = ['Option A', 'Option B'];
  final TextEditingController _optionController = TextEditingController();
  String _selectedDecision = '';
  bool _isDeciding = false;

  void _addOption() {
    final text = _optionController.text.trim();
    if (text.isNotEmpty && _options.length < 6) {
      setState(() {
        _options.add(text);
        _optionController.clear();
      });
    }
  }

  void _spinDecision() {
    if (_options.isEmpty) return;

    setState(() {
      _isDeciding = true;
      _selectedDecision = '';
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      final randomIndex = (DateTime.now().millisecondsSinceEpoch) % _options.length;
      setState(() {
        _selectedDecision = _options[randomIndex];
        _isDeciding = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.amber.shade50,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: const Padding(
              padding: EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Icon(Icons.psychology, color: Colors.orange),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Micro-Decision Engine: Stop wasting time on small daily choices (What to eat, who goes first, task order).',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _optionController,
                  decoration: const InputDecoration(
                    hintText: 'Add choice (e.g., Pizza, Salad)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                ),
                onPressed: _addOption,
                child: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: _options.asMap().entries.map((entry) {
              final idx = entry.key;
              final val = entry.value;
              return Chip(
                label: Text(val),
                backgroundColor: Colors.deepPurple.shade50,
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () {
                  setState(() {
                    _options.removeAt(idx);
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _options.isNotEmpty && !_isDeciding ? _spinDecision : null,
              icon: _isDeciding
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : const Icon(Icons.casino),
              label: Text(
                _isDeciding ? 'Resolving Choice...' : 'Resolve Decision Now',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
          const SizedBox(height: 24),
          if (_selectedDecision.isNotEmpty)
            Center(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.orange, width: 2),
                ),
                child: Column(
                  children: [
                    const Text(
                      'YOUR DECISION HAS BEEN MADE:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _selectedDecision,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 26,
                        color: Colors.black87,
                      ),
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

// 4. FLOATING STICKY CLIPS HUB
class StickyClipsPage extends StatelessWidget {
  final List<String> clips;
  final Function(int) onDelete;
  final Function(String) onAdd;

  const StickyClipsPage({
    Key? key,
    required this.clips,
    required this.onDelete,
    required this.onAdd,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextEditingController newClipController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: newClipController,
                  decoration: const InputDecoration(
                    hintText: 'Quick pin text / note...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  onAdd(newClipController.text);
                  newClipController.clear();
                },
                child: const Icon(Icons.push_pin),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Active Floating Sticky Memory:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: clips.isEmpty
                ? const Center(
                    child: Text('No clips saved yet. Pin items for quick screen access!'),
                  )
                : ListView.builder(
                    itemCount: clips.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: const Icon(Icons.bookmark, color: Colors.deepPurple),
                          title: Text(
                            clips[index],
                            style: const TextStyle(fontSize: 14),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.grey),
                            onPressed: () => onDelete(index),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// 5. CONTROL & PERMISSION SIMULATOR HUB
class SettingsPermissionPage extends StatelessWidget {
  final bool overlayEnabled;
  final bool notificationEnabled;
  final Function(bool) onOverlayToggle;
  final Function(bool) onNotificationToggle;

  const SettingsPermissionPage({
    Key? key,
    required this.overlayEnabled,
    required this.notificationEnabled,
    required this.onOverlayToggle,
    required this.onNotificationToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'System Companion Controls',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: const Text('Display Above Apps (Floating Overlay Dock)', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Allows the floating bubble dock to stay accessible while using other app features.'),
              value: overlayEnabled,
              activeColor: Colors.deepPurple,
              onChanged: onOverlayToggle,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: SwitchListTile(
              title: const Text('Dynamic Smart Notifications', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Sends contextual micro-reminders and tone reframer shortcuts throughout your day.'),
              value: notificationEnabled,
              activeColor: Colors.deepPurple,
              onChanged: onNotificationToggle,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.grey.shade100,
            child: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info, color: Colors.deepPurple),
                      SizedBox(width: 8),
                      Text(
                        'User Engagement Stat',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'ContextPulse runs seamlessly in your daily routine to save you 40+ minutes of hesitation and communication friction daily.',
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