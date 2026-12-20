import 'package:flutter/material.dart';

void main() {
  runApp(const OmniDockApp());
}

class OmniDockApp extends StatelessWidget {
  const OmniDockApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniDock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0E17),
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
  int _selectedTabIndex = 0;
  bool _isOverlayEnabled = true;
  bool _isNotificationPermissionGranted = true;
  Offset _floatingPos = const Offset(20, 250);
  bool _isDockExpanded = false;

  // Impulse Calc State
  double _monthlySalary = 3500;
  double _workHoursPerWeek = 40;
  final TextEditingController _itemPriceController = TextEditingController(text: '149.99');
  final TextEditingController _itemNameController = TextEditingController(text: 'Wireless Headphones');
  String _impulseVerdict = '';
  double _hoursRequired = 0.0;

  // Link Sanitizer State
  final TextEditingController _rawUrlController = TextEditingController(
    text: 'https://store.example.com/product/123?utm_source=facebook&utm_medium=cpc&fbclid=IwAR29x871',
  );
  String _cleanUrl = '';

  // Decision Engine State
  final TextEditingController _optionAController = TextEditingController(text: 'Cook Meal at Home');
  final TextEditingController _optionBController = TextEditingController(text: 'Order Takeout (\$25)');
  String _decisionResult = '';

  // Bill Splitter State
  double _totalBill = 85.0;
  int _peopleCount = 3;
  double _tipPercentage = 15.0;

  @override
  void initState() {
    super.initState();
    _calculateImpulse();
    _sanitizeCurrentUrl();
  }

  void _calculateImpulse() {
    double price = double.tryParse(_itemPriceController.text) ?? 0.0;
    if (price <= 0 || _monthlySalary <= 0 || _workHoursPerWeek <= 0) return;

    double hourlyRate = _monthlySalary / (_workHoursPerWeek * 4.33);
    double hoursNeeded = price / hourlyRate;

    setState(() {
      _hoursRequired = hoursNeeded;
      if (hoursNeeded > 40) {
        _impulseVerdict = '⚠️ DANGER: Costs over 1 full week of your hard work! Sleep on it for 48 hours.';
      } else if (hoursNeeded > 12) {
        _impulseVerdict = '🤔 MODERATE: Equals ${hoursNeeded.toStringAsFixed(1)} hours of work. Is it essential?';
      } else {
        _impulseVerdict = '✅ APPROVED: Costs under ${hoursNeeded.toStringAsFixed(1)} hours of labor. Fits your budget!';
      }
    });
  }

  void _sanitizeCurrentUrl() {
    String input = _rawUrlController.text;
    Uri? uri = Uri.tryParse(input);
    if (uri != null && uri.hasQuery) {
      Map<String, String> queryParams = Map.from(uri.queryParameters);
      queryParams.removeWhere((key, value) =>
          key.startsWith('utm_') ||
          key == 'fbclid' ||
          key == 'gclid' ||
          key == 'igshid' ||
          key == 'ref' ||
          key == 'source');

      Uri cleanedUri = uri.replace(queryParameters: queryParams.isEmpty ? null : queryParams);
      setState(() {
        _cleanUrl = cleanedUri.toString();
      });
    } else {
      setState(() {
        _cleanUrl = input;
      });
    }
  }

  void _makeMicroDecision() {
    String optA = _optionAController.text.trim();
    String optB = _optionBController.text.trim();
    if (optA.isEmpty || optB.isEmpty) return;

    List<String> choices = [optA, optB];
    choices.shuffle();
    setState(() {
      _decisionResult = '🎯 OmniDock Recommends: ${choices.first}!';
    });
  }

  void _showNotificationBanner(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.deepPurple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Row(
          children: [
            const Icon(Icons.notifications_active, color: Colors.amber),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFloatingPermissionBanner(),
                        const SizedBox(height: 16),
                        _buildTabNavigation(),
                        const SizedBox(height: 20),
                        if (_selectedTabIndex == 0) _buildImpulseLensTab(),
                        if (_selectedTabIndex == 1) _buildLinkSanitizerTab(),
                        if (_selectedTabIndex == 2) _buildMicroDecisionTab(),
                        if (_selectedTabIndex == 3) _buildQuickBillSplitterTab(),
                        const SizedBox(height: 80),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Simulated Interactive Floating System Overlay Bubble
          if (_isOverlayEnabled)
            Positioned(
              left: _floatingPos.dx.clamp(0, screenSize.width - 70),
              top: _floatingPos.dy.clamp(60, screenSize.height - 150),
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _floatingPos += details.delta;
                  });
                },
                onTap: () {
                  setState(() {
                    _isDockExpanded = !_isDockExpanded;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade700,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(0.5),
                        blurRadius: 15,
                        spreadRadius: 2,
                      )
                    ],
                    border: Border.all(color: Colors.amber, width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.widgets, color: Colors.amber, size: 24),
                      if (_isDockExpanded) ...[
                        const SizedBox(width: 8),
                        Text(
                          'OmniDock Floating Active',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: () => setState(() => _isDockExpanded = false),
                          child: const Icon(Icons.close, color: Colors.white70, size: 18),
                        )
                      ]
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar,
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF161524),
        border: Border(bottom: BorderSide(color: Colors.grey.shade800)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.layers, color: Colors.amber, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'OmniDock HUD',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Daily Micro-Assistant & Saver',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          Row(
            children: [
              const Text('HUD:', style: TextStyle(fontSize: 12, color: Colors.grey)),
              Switch(
                value: _isOverlayEnabled,
                activeColor: Colors.amber,
                onChanged: (val) {
                  setState(() {
                    _isOverlayEnabled = val;
                  });
                  _showNotificationBanner(val ? 'Floating Assistant Dock Enabled!' : 'Floating Assistant Dock Hidden');
                },
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildFloatingPermissionBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.deepPurple.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.deepPurple.shade400, width: 1),
      ),
      child: Row(
        children: [
          const Icon(Icons.shield, color: Colors.amber, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Display Above Apps & Smart Notify',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  _isNotificationPermissionGranted
                      ? 'System Floating Overlay Ready & Active'
                      : 'Grant overlay permissions for instant assist!',
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            ),
            onPressed: () {
              setState(() {
                _isNotificationPermissionGranted = !_isNotificationPermissionGranted;
              });
              _showNotificationBanner('Permissions status refreshed successfully!');
            },
            child: Text(
              _isNotificationPermissionGranted ? 'Active' : 'Enable',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTabNavigation() {
    final tabs = [
      {'icon': Icons.shopping_bag, 'label': 'Impulse Lens'},
      {'icon': Icons.cleaning_services, 'label': 'Clean Link'},
      {'icon': Icons.psychology, 'label': 'Decision'},
      {'icon': Icons.calculate, 'label': 'Quick Split'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _selectedTabIndex == index;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              showCheckmark: false,
              selectedColor: Colors.deepPurple,
              backgroundColor: const Color(0xFF1F1D2B),
              avatar: Icon(
                tabs[index]['icon'] as IconData,
                color: isSelected ? Colors.amber : Colors.grey,
                size: 18,
              ),
              label: Text(
                tabs[index]['label'] as String,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              onSelected: (bool selected) {
                if (selected) {
                  setState(() {
                    _selectedTabIndex = index;
                  });
                }
              },
            ),
          );
        }),
      ),
    );
  }

  // 1. IMPULSE LENS TAB
  Widget _buildImpulseLensTab() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1D2B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.touch_app, color: Colors.amber),
              SizedBox(width: 8),
              Text(
                'Impulse Buying "Life-Hours" Lens',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Converts any store item price into actual hours of labor required to earn it.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Monthly Salary (\$)',
                    labelStyle: const TextStyle(color: Colors.grey, fontSize: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (val) {
                    _monthlySalary = double.tryParse(val) ?? 3500;
                    _calculateImpulse();
                  },
                  controller: TextEditingController(text: _monthlySalary.toStringAsFixed(0)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Hours / Week',
                    labelStyle: const TextStyle(color: Colors.grey, fontSize: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (val) {
                    _workHoursPerWeek = double.tryParse(val) ?? 40;
                    _calculateImpulse();
                  },
                  controller: TextEditingController(text: _workHoursPerWeek.toStringAsFixed(0)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _itemNameController,
            decoration: InputDecoration(
              labelText: 'Item Name',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _itemPriceController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Item Price (\$)',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              suffixIcon: IconButton(
                icon: const Icon(Icons.flash_on, color: Colors.amber),
                onPressed: _calculateImpulse,
              ),
            ),
            onChanged: (_) => _calculateImpulse(),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.deepPurple.shade300),
            ),
            child: Column(
              children: [
                const Text('LIFE TIME COST ASSESSED', style: TextStyle(fontSize: 11, color: Colors.amber, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                FittedBox(
                  child: Text(
                    '${_hoursRequired.toStringAsFixed(1)} Hours of Work',
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _impulseVerdict,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                _showNotificationBanner('Saved to Impulse Savings Tracker! Saved \$${_itemPriceController.text}');
              },
              icon: const Icon(Icons.check_circle_outline, color: Colors.amber),
              label: const Text('Resist Impulse & Save Money', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  // 2. LINK SANITIZER TAB
  Widget _buildLinkSanitizerTab() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1D2B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.cleaning_services, color: Colors.amber),
              SizedBox(width: 8),
              Text(
                'Instant Link Sanitizer',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Automatically strips invasive tracking parameters (utm_, fbclid, ref) before sharing links!',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _rawUrlController,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: 'Paste Messy Web Link',
              alignLabelWithHint: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onChanged: (_) => _sanitizeCurrentUrl(),
          ),
          const SizedBox(height: 14),
          const Text('Clean Safe Link:', style: TextStyle(fontSize: 12, color: Colors.amber, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade800),
            ),
            child: Text(
              _cleanUrl,
              style: const TextStyle(color: Colors.greenAccent, fontSize: 13),
              softWrap: true,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    _sanitizeCurrentUrl();
                    _showNotificationBanner('Clean URL copied to clipboard!');
                  },
                  icon: const Icon(Icons.content_copy, color: Colors.amber, size: 18),
                  label: const Text('Copy Clean Link', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Colors.amber),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    _rawUrlController.clear();
                    setState(() {
                      _cleanUrl = '';
                    });
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.amber, size: 18),
                  label: const Text('Clear', style: TextStyle(color: Colors.amber, fontSize: 12)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  // 3. MICRO DECISION TAB
  Widget _buildMicroDecisionTab() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1D2B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.psychology, color: Colors.amber),
              SizedBox(width: 8),
              Text(
                'Micro-Decision Solver',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Eliminate daily decision fatigue instantly when torn between micro choices!',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _optionAController,
            decoration: InputDecoration(
              labelText: 'Option A',
              prefixIcon: const Icon(Icons.looks_one, color: Colors.amber),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _optionBController,
            decoration: InputDecoration(
              labelText: 'Option B',
              prefixIcon: const Icon(Icons.looks_two, color: Colors.amber),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _makeMicroDecision,
              icon: const Icon(Icons.shuffle, color: Colors.black),
              label: const Text('Solve Friction Now', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          if (_decisionResult.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber),
              ),
              child: Text(
                _decisionResult,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.amber),
              ),
            ),
          ]
        ],
      ),
    );
  }

  // 4. QUICK BILL SPLITTER TAB
  Widget _buildQuickBillSplitterTab() {
    double totalTip = _totalBill * (_tipPercentage / 100);
    double grandTotal = _totalBill + totalTip;
    double perPerson = grandTotal / (_peopleCount > 0 ? _peopleCount : 1);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1D2B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.calculate, color: Colors.amber),
              SizedBox(width: 8),
              Text(
                'Instant Floating Bill & Tip Splitter',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Bill Amount: \$${_totalBill.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          Slider(
            value: _totalBill,
            min: 5.0,
            max: 500.0,
            activeColor: Colors.amber,
            onChanged: (val) {
              setState(() {
                _totalBill = val;
              });
            },
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Tip: ${_tipPercentage.toStringAsFixed(0)}%', style: const TextStyle(color: Colors.white)),
              Text('People: $_peopleCount', style: const TextStyle(color: Colors.white)),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _tipPercentage,
                  min: 0.0,
                  max: 30.0,
                  activeColor: Colors.deepPurple,
                  onChanged: (val) {
                    setState(() {
                      _tipPercentage = val;
                    });
                  },
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline, color: Colors.amber),
                    onPressed: () {
                      if (_peopleCount > 1) {
                        setState(() => _peopleCount--);
                      }
                    },
                  ),
                  Text('$_peopleCount', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline, color: Colors.amber),
                    onPressed: () {
                      setState(() => _peopleCount++);
                    },
                  ),
                ],
              )
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepPurple.shade300),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total with Tip', style: TextStyle(color: Colors.grey, fontSize: 11)),
                    Text('\$${grandTotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Each Person Pays', style: TextStyle(color: Colors.amber, fontSize: 11, fontWeight: FontWeight.bold)),
                    Text('\$${perPerson.toStringAsFixed(2)}', style: const TextStyle(fontSize: 22, color: Colors.amber, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}