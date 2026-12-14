import 'package:flutter/material.dart';

void main() {
  runApp(const ImpulseShieldApp());
}

class ImpulseShieldApp extends StatelessWidget {
  const ImpulseShieldApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'ImpulseShield',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.teal,
          secondary: Colors.amber,
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class SavedItem {
  final String title;
  final double price;
  final double hoursSaved;
  final String date;

  SavedItem({
    required this.title,
    required this.price,
    required this.hoursSaved,
    required this.date,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedTabIndex = 0;
  
  // User profile state
  double _hourlyWage = 18.50;
  double _totalMoneySaved = 342.50;
  double _totalHoursSaved = 18.5;
  int _impulsesBlockedCount = 14;

  // Floating Bubble Simulation State
  bool _isOverlayEnabled = true;
  Offset _bubblePosition = const Offset(20, 200);

  // History list
  final List<SavedItem> _savedItems = [
    SavedItem(title: 'Wireless Gaming Earbuds', price: 59.99, hoursSaved: 3.2, date: 'Today, 2:15 PM'),
    SavedItem(title: 'Designer Hoodie', price: 120.00, hoursSaved: 6.5, date: 'Yesterday'),
    SavedItem(title: 'Midnight Fast Food Delivery', price: 28.50, hoursSaved: 1.5, date: '3 days ago'),
  ];

  void _addSavedItem(String name, double price) {
    final double hours = _hourlyWage > 0 ? price / _hourlyWage : 0;
    setState(() {
      _totalMoneySaved += price;
      _totalHoursSaved += hours;
      _impulsesBlockedCount += 1;
      _savedItems.insert(
        0,
        SavedItem(
          title: name.isEmpty ? 'Unnamed Purchase' : name,
          price: price,
          hoursSaved: double.parse(hours.toStringAsFixed(1)),
          date: 'Just now',
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: _selectedTabIndex == 0
                      ? _buildCalculatorTab()
                      : _selectedTabIndex == 1
                          ? _buildDecisionRadarTab()
                          : _selectedTabIndex == 2
                              ? _buildVaultTab()
                              : _buildOverlaySettingsTab(),
                ),
              ],
            ),
          ),
          
          // Simulated Screen Overlay Floating Bubble Widget
          if (_isOverlayEnabled)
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
                  _showQuickShieldModal(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.teal,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.withOpacity(0.5),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.shield, color: Colors.white, size: 20),
                      SizedBox(width: 6),
                      Text(
                        'ImpulseShield',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.drag_indicator, color: Colors.white70, size: 14),
                    ],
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
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Cost Check',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bolt),
            label: '3-Sec Radar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Saved Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'Overlay Helper',
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: const BoxDecoration(
        color: Color(0xFF1E293B),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shield, color: Colors.teal, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ImpulseShield',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Saved \$${_totalMoneySaved.toStringAsFixed(2)} (${_totalHoursSaved.toStringAsFixed(1)} hrs labor)',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.amber,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.teal, size: 14),
                const SizedBox(width: 4),
                Text(
                  '$_impulsesBlockedCount Blocked',
                  style: const TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalculatorTab() {
    final priceController = TextEditingController();
    final nameController = TextEditingController();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Labor-Hour & Opportunity Calculator',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Convert instant price tags into hours of your actual sweat and time.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Your Hourly Wage (\$)',
                            labelStyle: const TextStyle(color: Colors.grey),
                            prefixIcon: const Icon(Icons.work, color: Colors.teal),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onChanged: (val) {
                            setState(() {
                              _hourlyWage = double.tryParse(val) ?? _hourlyWage;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Item / Product Name',
                      hintText: 'e.g. Trendy Shoes, Coffee, Gadget',
                      labelStyle: const TextStyle(color: Colors.grey),
                      hintStyle: const TextStyle(color: Colors.white70),
                      prefixIcon: const Icon(Icons.shopping_cart, color: Colors.amber),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: priceController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Item Price (\$)',
                      labelStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.monetization_on, color: Colors.green),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.calculate, color: Colors.white),
                      label: const Text(
                        'Calculate Time Value',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        final price = double.tryParse(priceController.text) ?? 0.0;
                        if (price > 0) {
                          _showCalculationResultModal(context, nameController.text, price);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Quick Price Reality Rules',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          _buildTipCard(
            icon: Icons.timer,
            title: 'The 48-Hour Rule',
            subtitle: 'Wait 48 hours before purchasing non-essential items over \$50. 80% of purchase desires vanish.',
          ),
          const SizedBox(height: 8),
          _buildTipCard(
            icon: Icons.trending_up,
            title: '10-Year Opportunity Cost',
            subtitle: 'Investing \$100 today at 8% annual return becomes \$215 in 10 years.',
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard({required IconData icon, required String title, required String subtitle}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueGrey.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 11), softWrap: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDecisionRadarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '3-Second Impulse Diagnostic',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Answer 3 rapid questions to determine if this item is a real need or fake dopamine boost.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          _ImpulseDiagnosticQuiz(
            onPass: (title, price) {
              _addSavedItem(title, price);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Awesome! Purchase avoided and logged in Saved Vault!'),
                  backgroundColor: Colors.teal,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Prevented Impulses Vault',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Your streak and actual money saved by walking away from emotional impulse traps.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatBadge('Total Saved', '\$${_totalMoneySaved.toStringAsFixed(2)}', Colors.teal),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildStatBadge('Work Hours Saved', '${_totalHoursSaved.toStringAsFixed(1)} hrs', Colors.amber),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Recent Blocked Purchases',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _savedItems.length,
            itemBuilder: (context, index) {
              final item = _savedItems[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.teal,
                    child: Icon(Icons.shield, color: Colors.white, size: 20),
                  ),
                  title: Text(
                    item.title,
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${item.date} • Free labor: ${item.hoursSaved} hrs',
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                  trailing: Text(
                    '+\$${item.price.toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatBadge(String title, String value, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: accentColor),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildOverlaySettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Screen Overlay Assistant',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Simulate dynamic floating bubble radar while browsing shopping apps or social media.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Floating Companion Bubble', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    subtitle: const Text('Keep bubble active on screen for 1-tap reality checks.', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    value: _isOverlayEnabled,
                    activeColor: Colors.teal,
                    onChanged: (bool value) {
                      setState(() {
                        _isOverlayEnabled = value;
                      });
                    },
                  ),
                  const Divider(color: Colors.white70),
                  const SizedBox(height: 8),
                  ListTile(
                    leading: const Icon(Icons.touch_app, color: Colors.amber),
                    title: const Text('Floating Bubble Position', style: TextStyle(color: Colors.white, fontSize: 14)),
                    subtitle: const Text('Drag the green shield bubble directly anywhere on screen.', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
                      onPressed: () {
                        setState(() {
                          _bubblePosition = const Offset(20, 200);
                        });
                      },
                      child: const Text('Reset', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.teal.withOpacity(0.3)),
            ),
            child: Row(
              children: const [
                Icon(Icons.lightbulb, color: Colors.amber, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Pro Tip: Whenever you open an online store, tap the floating ImpulseShield bubble before clicking checkout to convert price into labor hours!',
                    style: TextStyle(fontSize: 12, color: Colors.white),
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

  void _showQuickShieldModal(BuildContext context) {
    final quickPriceController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.bolt, color: Colors.amber),
                  SizedBox(width: 8),
                  Text(
                    'Quick Screen Reality Check',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: quickPriceController,
                keyboardType: TextInputType.number,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Enter Item Price (\$) right now',
                  labelStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  onPressed: () {
                    final price = double.tryParse(quickPriceController.text) ?? 0.0;
                    Navigator.pop(ctx);
                    if (price > 0) {
                      _showCalculationResultModal(context, 'Quick Store Item', price);
                    }
                  },
                  child: const Text('Check Labor Hours', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showCalculationResultModal(BuildContext context, String name, double price) {
    final double hours = _hourlyWage > 0 ? price / _hourlyWage : 0;
    final double tenYearInvestment = price * 2.15; // Simulated 10-year compound at ~8%

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.shield, color: Colors.teal),
            SizedBox(width: 8),
            Text('Time Reality Check', style: TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name.isEmpty ? 'This Purchase' : name,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.amber),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Item Price:', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text('\$${price.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Requires Working:', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text(
                        '${hours.toStringAsFixed(1)} Hours of Life',
                        style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('If Invested (10 Yrs):', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text(
                        '\$${tenYearInvestment.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('I Still Want It', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              _addSavedItem(name, price);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Purchase avoided! Money added to Saved Vault.'),
                  backgroundColor: Colors.teal,
                ),
              );
            },
            child: const Text('Save My Money!', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

class _ImpulseDiagnosticQuiz extends StatefulWidget {
  final Function(String title, double price) onPass;

  const _ImpulseDiagnosticQuiz({Key? key, required me, required this.onPass}) : super(key: key);

  @override
  State<_ImpulseDiagnosticQuiz> createState() => _ImpulseDiagnosticQuizState();
}

class _ImpulseDiagnosticQuizState extends State<_ImpulseDiagnosticQuiz> {
  final _titleTextController = TextEditingController();
  final _priceTextController = TextEditingController();

  int _q1Choice = -1; // Would I buy this if it was full price / non-discounted?
  int _q2Choice = -1; // Will this item matter in 30 days?
  int _q3Choice = -1; // Am I buying this because I am tired/stressed/bored?

  void _resetQuiz() {
    setState(() {
      _titleTextController.clear();
      _priceTextController.clear();
      _q1Choice = -1;
      _q2Choice = -1;
      _q3Choice = -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool allAnswered = _q1Choice != -1 && _q2Choice != -1 && _q3Choice != -1;
    final bool isImpulse = _q1Choice == 0 || _q2Choice == 0 || _q3Choice == 1;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleTextController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Product / Service Name',
                labelStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _priceTextController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Price (\$)',
                labelStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('1. Would you buy this item if it had NO discount or sale tag?', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Yes'),
                  selected: _q1Choice == 1,
                  onSelected: (val) => setState(() => _q1Choice = 1),
                  selectedColor: Colors.teal,
                ),
                ChoiceChip(
                  label: const Text('No / Only because of sale'),
                  selected: _q1Choice == 0,
                  onSelected: (val) => setState(() => _q1Choice = 0),
                  selectedColor: Colors.teal,
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text('2. Will this purchase significantly improve your life in 30 days?', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Yes, genuine need'),
                  selected: _q2Choice == 1,
                  onSelected: (val) => setState(() => _q2Choice = 1),
                  selectedColor: Colors.teal,
                ),
                ChoiceChip(
                  label: const Text('Probably forgotten'),
                  selected: _q2Choice == 0,
                  onSelected: (val) => setState(() => _q2Choice = 0),
                  selectedColor: Colors.teal,
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text('3. Are you currently tired, bored, stressed, or late-night scrolling?', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Yes, feeling emotional/bored'),
                  selected: _q3Choice == 1,
                  onSelected: (val) => setState(() => _q3Choice = 1),
                  selectedColor: Colors.teal,
                ),
                ChoiceChip(
                  label: const Text('No, calm & clear minded'),
                  selected: _q3Choice == 0,
                  onSelected: (val) => setState(() => _q3Choice = 0),
                  selectedColor: Colors.teal,
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (allAnswered) ...[
              Container(
                padding: const EdgeInsets.all(12),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isImpulse ? Colors.redAccent.withOpacity(0.2) : Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isImpulse ? Colors.redAccent : Colors.green),
                ),
                child: Column(
                  children: [
                    Icon(
                      isImpulse ? Icons.warning_amber : Icons.check_circle,
                      color: isImpulse ? Colors.redAccent : Colors.green,
                      size: 28,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isImpulse ? 'HIGH IMPULSE RISK DETECTED!' : 'Looks like a genuine purchase.',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isImpulse ? Colors.redAccent : Colors.green,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isImpulse
                          ? 'This purchase is driven by temporary dopamine or hype. Walk away now and save your hard-earned cash!'
                          : 'You have verified this item with a calm mind.',
                      style: const TextStyle(color: Colors.white70, fontSize: 11),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isImpulse ? Colors.teal : Colors.blueGrey,
                  ),
                  icon: const Icon(Icons.shield, color: Colors.white),
                  label: Text(
                    isImpulse ? 'Walk Away & Record Savings' : 'Log Purchase Anyway',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  onPressed: () {
                    final price = double.tryParse(_priceTextController.text) ?? 25.0;
                    final title = _titleTextController.text;
                    widget.onPass(title, price);
                    _resetQuiz();
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}