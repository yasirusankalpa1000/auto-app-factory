import 'package:flutter/material.dart';

void main() {
  runApp(const ContextDeckApp());
}

class ContextDeckApp extends StatelessWidget {
  const ContextDeckApp({super.key});

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'ContextDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: const MainDeckScreen(),
    );
  }
}

class MainDeckScreen extends StatefulWidget {
  const MainDeckScreen({super.key});

  @override
  State<MainDeckScreen> createState() => _MainDeckScreenState();
}

class _MainDeckScreenState extends State<MainDeckScreen> {
  int _currentIndex = 0;
  bool _isOverlayActive = false;
  bool _overlayPermissionGranted = false;
  bool _notificationPermissionGranted = false;
  bool _autoCatchClipboard = true;

  // Shopping Comparer State
  final TextEditingController _item1Price = TextEditingController(text: '4.50');
  final TextEditingController _item1Qty = TextEditingController(text: '500');
  final TextEditingController _item2Price = TextEditingController(text: '7.80');
  final TextEditingController _item2Qty = TextEditingController(text: '900');
  String _comparisonResult = 'Item 1 is 3.8% cheaper per unit!';

  // Quick Bill Splitter State
  final TextEditingController _billAmount = TextEditingController(text: '48.50');
  double _tipPercent = 10;
  int _peopleCount = 3;

  // Transient Clips
  final List<String> _clipboardStack = [
    'Order code: #98421 - Pickup at 5 PM',
    'https://maps.google.com/?q=6.9271,79.8612',
    'Wi-Fi Password: GuestPass2025!',
  ];
  final TextEditingController _clipInput = TextEditingController();

  // Micro Decision Wheel Options
  final List<String> _decisionOptions = ['Eat Pizza', 'Cook at Home', 'Order Sushi', 'Salad Bowl'];
  String _selectedDecision = 'Press spin to decide!';
  final TextEditingController _newOptionController = TextEditingController();

  void _calculateComparison() {
    final p1 = double.tryParse(_item1Price.text) ?? 0;
    final q1 = double.tryParse(_item1Qty.text) ?? 1;
    final p2 = double.tryParse(_item2Price.text) ?? 0;
    final q2 = double.tryParse(_item2Qty.text) ?? 1;

    if (q1 <= 0 || q2 <= 0 || p1 <= 0 || p2 <= 0) {
      setState(() {
        _comparisonResult = 'Please enter valid positive numbers';
      });
      return;
    }

    final unit1 = p1 / q1;
    final unit2 = p2 / q2;

    setState(() {
      if (unit1 < unit2) {
        final diff = ((unit2 - unit1) / unit2 * 100).toStringAsFixed(1);
        _comparisonResult = 'Option A is $diff% cheaper per unit!';
      } else if (unit2 < unit1) {
        final diff = ((unit1 - unit2) / unit1 * 100).toStringAsFixed(1);
        _comparisonResult = 'Option B is $diff% cheaper per unit!';
      } else {
        _comparisonResult = 'Both options offer identical value per unit!';
      }
    });
  }

  void _addClipboardClip() {
    if (_clipInput.text.trim().isNotEmpty) {
      setState(() {
        _clipboardStack.insert(0, _clipInput.text.trim());
        _clipInput.clear();
      });
    }
  }

  void _spinDecision() {
    if (_decisionOptions.isEmpty) return;
    final index = DateTime.now().millisecondsSinceEpoch % _decisionOptions.length;
    setState(() {
      _selectedDecision = _decisionOptions[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.layers, color: Colors.indigo),
            const SizedBox(width: 8),
            const Flexible(
              child: Text(
                'ContextDeck',
                style: TextStyle(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isOverlayActive ? Icons.stop_circle : Icons.play_circle_fill,
              color: _isOverlayActive ? Colors.red : Colors.green,
            ),
            onPressed: () {
              if (!_overlayPermissionGranted) {
                _showPermissionDialog();
              } else {
                setState(() {
                  _isOverlayActive = !_isOverlayActive;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _isOverlayActive
                          ? 'Floating Assistant Activated!'
                          : 'Floating Assistant Stopped',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            IndexedStack(
              index: _currentIndex,
              children: [
                _buildDashboardTab(),
                _buildPriceComparerTab(),
                _buildBillSplitterTab(),
                _buildClipStackTab(),
                _buildDecisionTab(),
              ],
            ),
            if (_isOverlayActive) _buildSimulatedFloatingWidget(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Deck'),
          BottomNavigationBarItem(icon: Icon(Icons.compare_arrows), label: 'Value'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Split'),
          BottomNavigationBarItem(icon: Icon(Icons.sticky_note_2), label: 'Clips'),
          BottomNavigationBarItem(icon: Icon(Icons.stars), label: 'Decide'),
        ],
      ),
    );
  }

  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.indigo.shade50,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _isOverlayActive ? Icons.check_circle : Icons.pause_circle_filled,
                        color: _isOverlayActive ? Colors.green : Colors.orange,
                        size: 32,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isOverlayActive
                                  ? 'Floating Hub is ACTIVE'
                                  : 'Floating Hub is Standby',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              _isOverlayActive
                                  ? 'Overlay head visible over other apps'
                                  : 'Tap to start background helper',
                              style: const TextStyle(fontSize: 13, color: Colors.black87),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    icon: Icon(_isOverlayActive ? Icons.power_settings_new : Icons.flash_on),
                    label: Text(_isOverlayActive ? 'Disable Floating Bubble' : 'Launch Floating Bubble'),
                    onPressed: () {
                      if (!_overlayPermissionGranted) {
                        _showPermissionDialog();
                      } else {
                        setState(() {
                          _isOverlayActive = !_isOverlayActive;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'System Permissions & Setup',
            style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 1,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Display Over Other Apps'),
                  subtitle: const Text('Required for floating assist bubble'),
                  value: _overlayPermissionGranted,
                  activeColor: Colors.indigo,
                  onChanged: (val) {
                    setState(() {
                      _overlayPermissionGranted = val;
                      if (!val) _isOverlayActive = false;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Sticky Floating Notifications'),
                  subtitle: const Text('Keeps micro tools accessible in shade'),
                  value: _notificationPermissionGranted,
                  activeColor: Colors.indigo,
                  onChanged: (val) {
                    setState(() {
                      _notificationPermissionGranted = val;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Auto Clipboard Capture'),
                  subtitle: const Text('Saves context when you copy snippets'),
                  value: _autoCatchClipboard,
                  activeColor: Colors.indigo,
                  onChanged: (val) {
                    setState(() {
                      _autoCatchClipboard = val;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Quick Utility Shortcuts',
            style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildShortcutCard(
                icon: Icons.compare_arrows,
                title: 'Unit Price Comparer',
                color: Colors.teal,
                onTap: () => setState(() => _currentIndex = 1),
              ),
              _buildShortcutCard(
                icon: Icons.calculate,
                title: 'Quick Bill Splitter',
                color: Colors.deepOrange,
                onTap: () => setState(() => _currentIndex = 2),
              ),
              _buildShortcutCard(
                icon: Icons.sticky_note_2,
                title: 'Transient Notes Stack',
                color: Colors.blue,
                onTap: () => setState(() => _currentIndex = 3),
              ),
              _buildShortcutCard(
                icon: Icons.stars,
                title: 'Micro Decision Wheel',
                color: Colors.purple,
                onTap: () => setState(() => _currentIndex = 4),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShortcutCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    final width = (MediaQuery.of(context).size.width - 44) / 2;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: width > 130 ? width : 130,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color,
              radius: 20,
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              softWrap: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceComparerTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Unit Value Comparer',
            style: TextStyle(fontSize: 20, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Compare grocery packs, weights or quantities to find true value.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Option A (e.g. Small Pack)', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _item1Price,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _item1Qty,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Quantity/Grams',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Option B (e.g. Large Pack)', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _item2Price,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _item2Qty,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Quantity/Grams',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: _calculateComparison,
                    child: const Text('Compare Best Deal'),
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
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal),
            ),
            child: Column(
              children: [
                const Icon(Icons.stars, color: Colors.teal, size: 36),
                const SizedBox(height: 8),
                Text(
                  _comparisonResult,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    FontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillSplitterTab() {
    final bill = double.tryParse(_billAmount.text) ?? 0;
    final tipVal = bill * (_tipPercent / 100);
    final totalVal = bill + tipVal;
    final perPerson = _peopleCount > 0 ? totalVal / _peopleCount : 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Instant Bill & Tip Splitter',
            style: TextStyle(fontSize: 20, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Split group dining or shared taxi fares with custom tip percent.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _billAmount,
                    keyboardType: TextInputType.number,
                    onChanged: (v) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Total Bill Amount (\$)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.monetization_on),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Tip Percentage: ${_tipPercent.toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold)),
                  Slider(
                    value: _tipPercent,
                    min: 0,
                    max: 30,
                    divisions: 6,
                    label: '${_tipPercent.toInt()}%',
                    activeColor: Colors.indigo,
                    onChanged: (val) => setState(() => _tipPercent = val),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Split Among People:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: _peopleCount > 1
                                ? () => setState(() => _peopleCount--)
                                : null,
                          ),
                          Text('$_peopleCount', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () => setState(() => _peopleCount++),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.indigo,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total (Inc. Tip)', style: TextStyle(color: Colors.white70)),
                      Text('\$${totalVal.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Divider(color: Colors.white70, height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Per Person Pays:', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                      Text(
                        '\$${perPerson.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.amberAccent, fontSize: 26, fontWeight: FontWeight.bold),
                      ),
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

  Widget _buildClipStackTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Transient Clipboard Stack',
            style: TextStyle(fontSize: 20, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Quickly save links, numbers, or text clips while multi-tasking.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _clipInput,
                  decoration: const InputDecoration(
                    hintText: 'Type or paste quick note...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: _addClipboardClip,
                child: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_clipboardStack.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32.0),
              child: Center(
                child: Text('No saved clips yet.', style: TextStyle(color: Colors.grey)),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _clipboardStack.length,
              itemBuilder: (context, index) {
                final clip = _clipboardStack[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.content_copy, color: Colors.indigo),
                    title: Text(clip, style: const TextStyle(fontSize: 14)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          _clipboardStack.removeAt(index);
                        });
                      },
                    ),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Clip copied to active buffer!'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildDecisionTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Micro-Decision Picker',
            style: TextStyle(fontSize: 20, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'End micro-indecisions daily (What to eat, what to pick, micro tasks).',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade400, Colors.indigo.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(Icons.psychology, color: Colors.amber, size: 48),
                const SizedBox(height: 12),
                Text(
                  _selectedDecision,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Spin Random Pick', style: TextStyle(fontWeight: FontWeight.bold)),
                  onPressed: _spinDecision,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _newOptionController,
                  decoration: const InputDecoration(
                    hintText: 'Add custom choice...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  if (_newOptionController.text.trim().isNotEmpty) {
                    setState(() {
                      _decisionOptions.add(_newOptionController.text.trim());
                      _newOptionController.clear();
                    });
                  }
                },
                child: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _decisionOptions.map((opt) {
              return Chip(
                label: Text(opt),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () {
                  setState(() {
                    _decisionOptions.remove(opt);
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSimulatedFloatingWidget() {
    return Positioned(
      right: 16,
      top: 120,
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(28),
        color: Colors.indigo,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.widgets, color: Colors.white, size: 20),
              const SizedBox(width: 6),
              const Text(
                'ContextDeck Active',
                style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isOverlayActive = false;
                  });
                },
                child: const Icon(Icons.close, color: Colors.white70, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.layers, color: Colors.indigo),
            SizedBox(width: 8),
            Text('Grant Overlay Permission'),
          ],
        ),
        content: const Text(
          'To show floating quick controls while using WhatsApp, Chrome or Shopping apps, ContextDeck needs "Display over other apps" permission.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
            onPressed: () {
              setState(() {
                _overlayPermissionGranted = true;
                _isOverlayActive = true;
              });
              Navigator.pop(ctx);
            },
            child: const Text('Allow & Activate'),
          ),
        ],
      ),
    );
  }
}