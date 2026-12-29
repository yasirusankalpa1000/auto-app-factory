import 'package:flutter/material.dart';

void main() {
  runApp(const SmartPulseApp());
}

class SmartPulseApp extends StatelessWidget {
  const SmartPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartPulse HUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6F9),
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

  // Floating Overlay Bubble Position Simulation
  double _bubbleX = 20.0;
  double _bubbleY = 120.0;
  bool _isOverlayActive = true;
  bool _isFloatingExpanded = false;

  // Gamified Tracker State
  double _totalSaved = 145.50;
  int _decisionsMade = 28;
  int _impulseAvoidedCount = 12;

  // Impulse Evaluator Inputs
  final TextEditingController _itemPriceController = TextEditingController(text: '49.99');
  final TextEditingController _hourlyWageController = TextEditingController(text: '18.00');
  double _wantVsNeedValue = 3.0; // 1 (Need) to 5 (Pure Want)
  double _calculatedHoursNeeded = 2.77;
  double _impulseRiskScore = 65.0;

  void _recalculateImpulse() {
    final price = double.tryParse(_itemPriceController.text) ?? 0.0;
    final wage = double.tryParse(_hourlyWageController.text) ?? 1.0;
    
    setState(() {
      _calculatedHoursNeeded = wage > 0 ? (price / wage) : 0.0;
      // Risk algorithm based on price and want score
      _impulseRiskScore = ((_wantVsNeedValue / 5.0) * 60) + (price > 100 ? 35 : (price / 100) * 35);
      if (_impulseRiskScore > 100) _impulseRiskScore = 100;
    });
  }

  void _logSavedPurchase() {
    final price = double.tryParse(_itemPriceController.text) ?? 0.0;
    setState(() {
      _totalSaved += price;
      _impulseAvoidedCount += 1;
      _decisionsMade += 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Great job! You saved \$${price.toStringAsFixed(2)} and avoided an impulse buying trap!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildTopDynamicIslandHeader(),
                Expanded(
                  child: IndexedStack(
                    index: _selectedTabIndex,
                    children: [
                      _buildImpulseEvaluatorTab(),
                      _buildDecisionMatrixTab(),
                      _buildOverlayPermissionStudioTab(),
                      _buildSavingsAnalyticsTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Interactive Floating Widget / Bubble Simulation
          if (_isOverlayActive) _buildDraggableFloatingBubble(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTabIndex,
        onTap: (index) => setState(() => _selectedTabIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Impulse Shield',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: 'Decider',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'HUD Floating',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Savings HUD',
          ),
        ],
      ),
    );
  }

  // --- Dynamic Floating Island Top Bar ---
  Widget _buildTopDynamicIslandHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Colors.indigo,
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black87,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: const BoxDecoration(
              color: Colors.white70,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.widgets, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SmartPulse Live Shield',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  'Total Saved: \$${_totalSaved.toStringAsFixed(2)} • ${_impulseAvoidedCount} Traps Blocked',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              _isOverlayActive ? Icons.notifications_active : Icons.notifications_off,
              color: Colors.amber,
            ),
            onPressed: () {
              setState(() {
                _isOverlayActive = !_isOverlayActive;
              });
            },
            tooltip: 'Toggle Dynamic Overlay',
          )
        ],
      ),
    );
  }

  // --- TAB 1: Impulse Purchase Evaluator ---
  Widget _buildImpulseEvaluatorTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Impulse Purchase Risk Evaluator', 'Calculate real work time cost before buying'),
            const SizedBox(height: 12),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _itemPriceController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Item Price (\$)',
                        prefixIcon: Icon(Icons.monetization_on),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => _recalculateImpulse(),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _hourlyWageController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Your Hourly Wage after Tax (\$)',
                        prefixIcon: Icon(Icons.schedule),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => _recalculateImpulse(),
                    ),
                    const SizedBox(height: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Urgency / Desire Level:',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              _wantVsNeedValue <= 2
                                  ? 'Essential Need'
                                  : (_wantVsNeedValue >= 4 ? 'Pure Impulse Want' : 'Moderate Want'),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _wantVsNeedValue >= 4 ? Colors.red : Colors.teal,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: _wantVsNeedValue,
                          min: 1.0,
                          max: 5.0,
                          divisions: 4,
                          activeColor: Colors.indigo,
                          label: 'Level ${_wantVsNeedValue.toInt()}',
                          onChanged: (val) {
                            setState(() {
                              _wantVsNeedValue = val;
                              _recalculateImpulse();
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Work Hours Equivalent Visualizer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(color: Colors.amber.shade300),
              ),
              child: Column(
                children: [
                  const Icon(Icons.lightbulb, color: Colors.amber, size: 36),
                  const SizedBox(height: 8),
                  const Text(
                    'Work Time Required',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    child: Text(
                      '${_calculatedHoursNeeded.toStringAsFixed(1)} Hours of Life',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'You must work around ${_calculatedHoursNeeded.toStringAsFixed(1)} hours solely to afford this single item.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.black87, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Risk Indicator Meter
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Impulse Risk Score:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Chip(
                        label: Text(
                          _impulseRiskScore > 65
                              ? 'HIGH RISK'
                              : (_impulseRiskScore > 35 ? 'MEDIUM RISK' : 'LOW RISK'),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        backgroundColor: _impulseRiskScore > 65
                            ? Colors.red
                            : (_impulseRiskScore > 35 ? Colors.orange : Colors.green),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: _impulseRiskScore / 100,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                    color: _impulseRiskScore > 65
                        ? Colors.red
                        : (_impulseRiskScore > 35 ? Colors.orange : Colors.green),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.vertical: 14),
                    onPressed: _logSavedPurchase,
                    icon: const Icon(Icons.check_circle, color: Colors.white),
                    label: const Text(
                      'I Skipped Buying This!',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 2: Micro-Decision Engine ---
  Widget _buildDecisionMatrixTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Smart Micro-Decision Matrix', 'Stuck deciding? Let the multi-factor decider guide you.'),
            const SizedBox(height: 16),
            const MicroDeciderCard(),
          ],
        ),
      ),
    );
  }

  // --- TAB 3: HUD Permission & Dynamic Floating Studio ---
  Widget _buildOverlayPermissionStudioTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Floating HUD Control Studio', 'Simulate overlay widget behavior & permissions'),
            const SizedBox(height: 12),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Enable Screen Floating Bubble', style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: const Text('Allows SmartPulse pill to float over shopping apps'),
                      value: _isOverlayActive,
                      onChanged: (val) {
                        setState(() {
                          _isOverlayActive = val;
                        });
                      },
                      secondary: const Icon(Icons.layers, color: Colors.indigo),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.notifications_active, color: Colors.orange),
                      title: const Text('Smart Shopping Detection Notification'),
                      subtitle: const Text('Triggers HUD automatically on checkout pages'),
                      trailing: const Icon(Icons.check_circle, color: Colors.green),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.build, color: Colors.teal),
                      title: const Text('Quick Floating Calculator Tool'),
                      subtitle: const Text('Access calculations without closing main apps'),
                      trailing: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Floating Quick Calculator Active on Bubble!')),
                          );
                        },
                        child: const Text('Test HUD'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blueGrey.shade200),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Why Users Keep SmartPulse Open Daily:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  SizedBox(height: 6),
                  Text('• Real-time savings psychological reward loop.', style: TextStyle(fontSize: 12)),
                  Text('• Floating micro-widget eliminates shopping cart regret.', style: TextStyle(fontSize: 12)),
                  Text('• Instant micro-decision solver for daily routine dilemmas.', style: TextStyle(fontSize: 12)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // --- TAB 4: Gamified Savings Analytics ---
  Widget _buildSavingsAnalyticsTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Gamified Savings & Badges', 'Track money saved and micro-decisions won'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    'Total Saved',
                    '\$${_totalSaved.toStringAsFixed(2)}',
                    Icons.account_balance_wallet,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricTile(
                    'Impulses Blocked',
                    '$_impulseAvoidedCount',
                    Icons.shopping_cart,
                    Colors.indigo,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Unlocked Saver Badges',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildBadgeChip('Impulse Shield Master', Icons.stars, Colors.amber),
                _buildBadgeChip('Decision Guru', Icons.auto_awesome, Colors.purple),
                _buildBadgeChip('\$100+ Saver', Icons.monetization_on, Colors.green),
                _buildBadgeChip('Smart Shopper', Icons.shopping_bag, Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- Draggable Dynamic Overlay Bubble Widget ---
  Widget _buildDraggableFloatingBubble() {
    return Positioned(
      left: _bubbleX,
      top: _bubbleY,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _bubbleX += details.delta.dx;
            _bubbleY += details.delta.dy;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.indigo.shade900,
            borderRadius: BorderRadius.circular(_isFloatingExpanded ? 20 : 30),
            boxShadow: const [
              BoxShadow(
                color: Colors.black87,
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: _isFloatingExpanded
              ? Container(
                  width: 220,
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.widgets, color: Colors.amber, size: 18),
                              SizedBox(width: 6),
                              Text(
                                'SmartPulse HUD',
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () => setState(() => _isFloatingExpanded = false),
                            child: const Icon(Icons.close, color: Colors.white70, size: 18),
                          )
                        ],
                      ),
                      const Divider(color: Colors.white70),
                      Text(
                        'Total Saved: \$${_totalSaved.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                padding: const EdgeInsets.symmetric(vertical: 4),
                              ),
                              onPressed: () {
                                setState(() => _isFloatingExpanded = false);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Impulse Evaluator Triggered from HUD!')),
                                );
                              },
                              child: const Text('Quick Check', style: TextStyle(color: Colors.black, fontSize: 11, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                )
              : InkWell(
                  onTap: () => setState(() => _isFloatingExpanded = true),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.amber,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.touch_app, color: Colors.black, size: 18),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Smart HUD',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  // --- Helper Layout Widgets ---
  Widget _buildSectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildMetricTile(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: const [
          BoxShadow(color: Colors.black87, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          FittedBox(
            child: Text(
              value,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeChip(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// --- Interactive Micro Decision Engine Widget ---
class MicroDeciderCard extends StatefulWidget {
  const MicroDeciderCard({super.key});

  @override
  State<MicroDeciderCard> createState() => _MicroDeciderCardState();
}

class _MicroDeciderCardState extends State<MicroDeciderCard> {
  final TextEditingController _optionAController = TextEditingController(text: 'Cook dinner at home');
  final TextEditingController _optionBController = TextEditingController(text: 'Order takeaway food');

  String? _recommendationResult;

  void _makeDecision() {
    final optA = _optionAController.text.trim();
    final optB = _optionBController.text.trim();

    if (optA.isEmpty || optB.isEmpty) return;

    // Decider logic choosing based on micro-algorithm
    final chosen = (optA.length % 2 == 0) ? optA : optB;
    setState(() {
      _recommendationResult = chosen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Micro-Decision Comparison',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _optionAController,
              decoration: const InputDecoration(
                labelText: 'Option A',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.check_box_outlined),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _optionBController,
              decoration: const InputDecoration(
                labelText: 'Option B',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.check_box_outlined),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.vertical: 12,
                  backgroundColor: Colors.indigo,
                ),
                onPressed: _makeDecision,
                icon: const Icon(Icons.auto_awesome, color: Colors.white),
                label: const Text(
                  'Solve Decision Paralysis',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            if (_recommendationResult != null) ...[
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal),
                ),
                child: Column(
                  children: [
                    const Text(
                      'SmartPulse Recommended Choice:',
                      style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _recommendationResult!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}