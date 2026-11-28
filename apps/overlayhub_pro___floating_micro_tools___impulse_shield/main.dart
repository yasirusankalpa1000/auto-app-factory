import 'package:flutter/material.dart';

void main() {
  runApp(const OverlayHubApp());
}

class OverlayHubApp extends StatelessWidget {
  const OverlayHubApp({super.key});

  @override
  Widget build(BuildContext me) {
    return MaterialApp(
      title: 'OverlayHub Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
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

  // Floating Overlay States
  bool _showCalcWidget = true;
  bool _showImpulseWidget = true;
  bool _showClipWidget = false;
  bool _overlayPermissionGranted = false;

  // Impulse Shield Controllers
  final TextEditingController _itemPriceController = TextEditingController();
  final TextEditingController _hourlyWageController = TextEditingController();
  double _calculatedWorkHours = 0.0;
  String _impulseAdvice = "";

  // Link Cleaner Controllers
  final TextEditingController _urlInputController = TextEditingController();
  String _cleanedUrlResult = "";

  // Clipboard Stack Simulation
  final List<Map<String, String>> _clipStack = [
    {"type": "Price", "value": "\$49.99", "time": "2 mins ago"},
    {"type": "Link", "value": "https://example.com/item?utm_source=social", "time": "15 mins ago"},
    {"type": "Phone", "value": "+1 (555) 019-2834", "time": "1 hour ago"},
  ];

  // Bill Splitter States
  double _billAmount = 85.0;
  int _peopleCount = 3;
  double _tipPercentage = 15.0;

  @override
  void dispose() {
    _itemPriceController.dispose();
    _hourlyWageController.dispose();
    _urlInputController.dispose();
    super.dispose();
  }

  void _calculateImpulse() {
    final double price = double.tryParse(_itemPriceController.text) ?? 0.0;
    final double wage = double.tryParse(_hourlyWageController.text) ?? 0.0;

    if (price > 0 && wage > 0) {
      setState(() {
        _calculatedWorkHours = price / wage;
        if (_calculatedWorkHours > 40) {
          _impulseAdvice = "⚠️ Requires over a full work week! Wait 7 days before buying.";
        } else if (_calculatedWorkHours > 8) {
          _impulseAdvice = "🛑 Costs more than 1 full workday of sweat. Wait 48 hours!";
        } else if (_calculatedWorkHours > 2) {
          _impulseAdvice = "🤔 Worth ${_calculatedWorkHours.toStringAsFixed(1)} hours of work. Sleeps on it tonight?";
        } else {
          _impulseAdvice = "✅ Low impact purchase. Fits comfortably in micro-budget.";
        }
      });
    }
  }

  void _cleanUrl() {
    final String rawUrl = _urlInputController.text.trim();
    if (rawUrl.isNotEmpty) {
      Uri? uri = Uri.tryParse(rawUrl);
      if (uri != null && uri.hasQuery) {
        // Strip tracking query parameters
        Map<String, String> cleanParams = Map.from(uri.queryParameters);
        cleanParams.removeWhere((key, value) => 
          key.startsWith('utm_') || key == 'fbclid' || key == 'gclid' || key == 'ref');
        
        Uri cleanUri = uri.replace(queryParameters: cleanParams.isEmpty ? null : cleanParams);
        setState(() {
          _cleanedUrlResult = cleanUri.toString();
        });
      } else {
        setState(() {
          _cleanedUrlResult = rawUrl;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildOverlayHubTab(),
      _buildImpulseShieldTab(),
      _buildClipVaultTab(),
      _buildMicroToolsTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.widgets, color: Colors.deepPurpleAccent),
            SizedBox(width: 8),
            Text('OverlayHub Pro', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _overlayPermissionGranted ? Icons.security : Icons.warning_amber,
              color: _overlayPermissionGranted ? Colors.green : Colors.amber,
            ),
            onPressed: () {
              setState(() {
                _overlayPermissionGranted = !_overlayPermissionGranted;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(_overlayPermissionGranted
                      ? "Overlay Permission Active: Floating Widgets Ready!"
                      : "Permission Paused: Widgets confined to App Screen."),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: pages[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.deepPurpleAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.apps),
            label: 'Floating Dock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Impulse Guard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: 'Clip Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build),
            label: 'Quick Tools',
          ),
        ],
      ),
    );
  }

  // TAB 1: Floating Overlay Control Hub
  Widget _buildOverlayHubTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.deepPurple, Colors.indigo],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.stars, color: Colors.amber),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Floating Screen Overlay Control',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Keep floating micro-tools active over all your social apps and shopping stores for instant access!',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                  softWrap: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Active Floating Widgets',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            value: _showCalcWidget,
            onChanged: (val) => setState(() => _showCalcWidget = val),
            title: const Text('Floating Micro Calculator Bubble'),
            subtitle: const Text('Quick math over shopping screens'),
            secondary: const Icon(Icons.calculate, color: Colors.teal),
          ),
          SwitchListTile(
            value: _showImpulseWidget,
            onChanged: (val) => setState(() => _showImpulseWidget = val),
            title: const Text('Impulse Buy Shield Floating Badge'),
            subtitle: const Text('Warns when viewing expensive web pages'),
            secondary: const Icon(Icons.monetization_on, color: Colors.amber),
          ),
          SwitchListTile(
            value: _showClipWidget,
            onChanged: (val) => setState(() => _showClipWidget = val),
            title: const Text('Smart Copy Stack Bubble'),
            subtitle: const Text('Holds multiple clip history snippets'),
            secondary: const Icon(Icons.content_copy, color: Colors.blue),
          ),
          const SizedBox(height: 24),
          const Text(
            'Live Preview Area',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade800),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Text(
                    'Simulated Screen Surface\n(Drag widgets around)',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                if (_showCalcWidget)
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Chip(
                      avatar: const Icon(Icons.calculate, size: 18, color: Colors.teal),
                      label: const Text('Quick Calc'),
                      backgroundColor: Colors.black.withOpacity(0.8),
                    ),
                  ),
                if (_showImpulseWidget)
                  Positioned(
                    top: 80,
                    right: 20,
                    child: Chip(
                      avatar: const Icon(Icons.shield, size: 18, color: Colors.amber),
                      label: const Text('Impulse Shield'),
                      backgroundColor: Colors.black.withOpacity(0.8),
                    ),
                  ),
                if (_showClipWidget)
                  Positioned(
                    bottom: 20,
                    left: 40,
                    child: Chip(
                      avatar: const Icon(Icons.copy, size: 18, color: Colors.blue),
                      label: const Text('3 Clips Saved'),
                      backgroundColor: Colors.black.withOpacity(0.8),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: Impulse Purchase & Decision Shield
  Widget _buildImpulseShieldTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.shield, color: Colors.amber, size: 28),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Impulse Purchase Shield',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Calculate how many hours of real labor this item actually costs before you hit "Buy Now".',
            style: TextStyle(color: Colors.grey),
            softWrap: true,
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _itemPriceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Item Price (\$)',
              prefixIcon: Icon(Icons.monetization_on),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _hourlyWageController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Your Net Hourly Wage (\$)',
              prefixIcon: Icon(Icons.schedule),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _calculateImpulse,
              icon: const Icon(Icons.calculate, color: Colors.white),
              label: const Text(
                'Calculate Labor Sacrifice',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
          if (_calculatedWorkHours > 0) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade900.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.deepPurpleAccent),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Real Labor Cost:',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    child: Text(
                      '${_calculatedWorkHours.toStringAsFixed(1)} Hours of Work',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _impulseAdvice,
                    style: const TextStyle(fontSize: 14, color: Colors.white),
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // TAB 3: Smart Clip Vault & Link Cleaner
  Widget _buildClipVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'UTM Tracker & Link Cleaner',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Strip tracking code from shared URLs before sending to friends.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
            softWrap: true,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlInputController,
            decoration: const InputDecoration(
              labelText: 'Paste Link with Trackers',
              prefixIcon: Icon(Icons.link),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: _cleanUrl,
            icon: const Icon(Icons.cleaning_services),
            label: const Text('Clean & Remove Trackers'),
          ),
          if (_cleanedUrlResult.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.teal.shade900.withOpacity(0.4),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.teal),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _cleanedUrlResult,
                      style: const TextStyle(color: Colors.white),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy, color: Colors.tealAccent),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Cleaned Link copied!')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Clipboard Stack',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _clipStack.clear();
                  });
                },
                icon: const Icon(Icons.delete, size: 18, color: Colors.grey),
                label: const Text('Clear', style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_clipStack.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text('Clipboard stack is empty.', style: TextStyle(color: Colors.grey)),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _clipStack.length,
              itemBuilder: (context, index) {
                final item = _clipStack[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepPurple.shade800,
                      child: Icon(
                        item['type'] == 'Price'
                            ? Icons.monetization_on
                            : item['type'] == 'Link'
                                ? Icons.link
                                : Icons.phone,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      item['value'] ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('${item['type']} • ${item['time']}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.content_copy, size: 20),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Copied: ${item['value']}')),
                        );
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

  // TAB 4: Instant Micro Tools (Bill Splitter & Tip)
  Widget _buildMicroToolsTab() {
    final double tipAmount = _billAmount * (_tipPercentage / 100);
    final double totalBill = _billAmount + tipAmount;
    final double perPerson = _peopleCount > 0 ? totalBill / _peopleCount : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating Quick Micro-Tools',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          // Card 1: Bill & Tip Splitter
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade800),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.calculate, color: Colors.teal),
                    SizedBox(width: 8),
                    Text(
                      'Instant Bill & Tip Splitter',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text('Total Bill: \$${_billAmount.toStringAsFixed(2)}'),
                Slider(
                  value: _billAmount,
                  min: 5.0,
                  max: 500.0,
                  divisions: 99,
                  activeColor: Colors.teal,
                  onChanged: (val) => setState(() => _billAmount = val),
                ),
                Text('Tip Percentage: ${_tipPercentage.toInt()}%'),
                Slider(
                  value: _tipPercentage,
                  min: 0.0,
                  max: 30.0,
                  divisions: 6,
                  activeColor: Colors.teal,
                  onChanged: (val) => setState(() => _tipPercentage = val),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Split between: $_peopleCount people'),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            if (_peopleCount > 1) {
                              setState(() => _peopleCount--);
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () => setState(() => _peopleCount++),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Per Person Pays:'),
                    Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.tealAccent,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Quick Decision Wheel Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade800),
            ),
            child: Row(
              children: [
                const Icon(Icons.lightbulb, color: Colors.amber, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Micro Decision Solver',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Stuck choosing? Tap to trigger floating quick-choice bubble.',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    final choices = ["Option A", "Option B", "Sleep on it"];
                    final result = (choices..shuffle()).first;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Quick Decision: $result')),
                    );
                  },
                  child: const Text('Spin'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}