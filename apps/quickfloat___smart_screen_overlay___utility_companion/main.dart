import 'package:flutter/material.dart';

void main() {
  runApp(const QuickFloatApp());
}

class QuickFloatApp extends StatelessWidget {
  const QuickFloatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuickFloat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFF121420),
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

  // Floating Overlay Bubble State
  bool _overlayEnabled = true;
  Offset _bubblePosition = const Offset(20, 150);
  bool _isExpandedBubble = false;
  double _bubbleOpacity = 0.9;
  Color _bubbleColor = Colors.indigo;

  // Clipboard Stash Storage
  final List<String> _clipboardStash = [
    'Meeting link: https://meet.google.com/abc-defg-hij',
    'Customer contact email: support@quickfloat.app or call +1 555-0199',
    'Shopping item: Wireless Earbuds discount code SAVE20',
  ];
  final TextEditingController _stashInputController = TextEditingController();

  // Shopping Deal Evaluator State
  final TextEditingController _priceAController = TextEditingController(text: "49.99");
  final TextEditingController _discountAController = TextEditingController(text: "20");
  final TextEditingController _priceBController = TextEditingController(text: "65.00");
  final TextEditingController _discountBController = TextEditingController(text: "35");

  // Scratchpad Note
  final TextEditingController _floatingNoteController =
      TextEditingController(text: "Quick idea: Check flight prices for next weekend!");

  // Floating Counter Value
  int _floatingCounter = 0;

  @override
  void dispose() {
    _stashInputController.dispose();
    _priceAController.dispose();
    _discountAController.dispose();
    _priceBController.dispose();
    _discountBController.dispose();
    _floatingNoteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.widgets, color: Colors.indigoAccent),
            SizedBox(width: 8),
            Text(
              'QuickFloat HUD',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _overlayEnabled ? Icons.layers : Icons.layers_clear,
              color: _overlayEnabled ? Colors.greenAccent : Colors.grey,
            ),
            tooltip: 'Toggle Overlay HUD',
            onPressed: () {
              setState(() {
                _overlayEnabled = !_overlayEnabled;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _overlayEnabled
                        ? 'Floating Overlay Activated!'
                        : 'Floating Overlay Deactivated',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main Body Screens
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                _buildDashboardTab(),
                _buildClipboardTab(),
                _buildDealEvaluatorTab(),
                _buildOverlaySettingsTab(),
              ],
            ),
          ),

          // Interactive Dragged Floating Overlay Bubble Component
          if (_overlayEnabled)
            Positioned(
              left: _bubblePosition.dx.clamp(10, screenSize.width - 220),
              top: _bubblePosition.dy.clamp(60, screenSize.height - 200),
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePosition += details.delta;
                  });
                },
                child: Material(
                  elevation: 12,
                  borderRadius: BorderRadius.circular(20),
                  color: _bubbleColor.withOpacity(_bubbleOpacity),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(12),
                    width: _isExpandedBubble ? 240 : 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white70, width: 1.5),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.touch_app, size: 16, color: Colors.white),
                                SizedBox(width: 4),
                                Text(
                                  'Float HUD',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  _isExpandedBubble = !_isExpandedBubble;
                                });
                              },
                              child: Icon(
                                _isExpandedBubble
                                    ? Icons.compress
                                    : Icons.open_in_full,
                                size: 16,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                        const Divider(color: Colors.white70, height: 12),
                        Text(
                          _clipboardStash.isNotEmpty
                              ? 'Latest: ${_clipboardStash.last}'
                              : 'Stash is empty',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 11, color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                              icon: const Icon(Icons.remove_circle_outline,
                                  size: 18, color: Colors.white),
                              onPressed: () {
                                setState(() {
                                  if (_floatingCounter > 0) _floatingCounter--;
                                });
                              },
                            ),
                            Text(
                              'Tally: $_floatingCounter',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amberAccent,
                                  fontSize: 12),
                            ),
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                              icon: const Icon(Icons.add_circle_outline,
                                  size: 18, color: Colors.white),
                              onPressed: () {
                                setState(() {
                                  _floatingCounter++;
                                });
                              },
                            ),
                          ],
                        ),
                        if (_isExpandedBubble) ...[
                          const SizedBox(height: 8),
                          TextField(
                            controller: _floatingNoteController,
                            style: const TextStyle(fontSize: 11, color: Colors.white),
                            maxLines: 2,
                            decoration: const InputDecoration(
                              hintText: 'Quick float note...',
                              hintStyle: TextStyle(color: Colors.white70, fontSize: 11),
                              contentPadding: EdgeInsets.all(6),
                              isDense: true,
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ]
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_paste_go),
            label: 'ClipStash',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Deal Finder',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'HUD Setup',
          ),
        ],
      ),
    );
  }

  // TAB 1: MAIN DASHBOARD & HUD OVERVIEW
  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Status
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.indigo, Colors.deepPurple],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.bolt, size: 40, color: Colors.amberAccent),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Overlay Companion Active',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _overlayEnabled
                            ? 'Drag the floating HUD bubble anywhere on screen.'
                            : 'Overlay HUD is currently turned off.',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Quick Action Chips
          const Text(
            'Quick Actions & Tools',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.add, size: 16),
                label: const Text('Add Clip Snippet'),
                onPressed: () => setState(() => _currentIndex = 1),
              ),
              ActionChip(
                avatar: const Icon(Icons.calculate, size: 16),
                label: const Text('Calculate Deal'),
                onPressed: () => setState(() => _currentIndex = 2),
              ),
              ActionChip(
                avatar: const Icon(Icons.palette, size: 16),
                label: const Text('Customize HUD'),
                onPressed: () => setState(() => _currentIndex = 3),
              ),
              ActionChip(
                avatar: const Icon(Icons.refresh, size: 16),
                label: const Text('Reset Tally'),
                onPressed: () {
                  setState(() => _floatingCounter = 0);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Floating Tally reset to 0')),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Overview Stats Cards
          Row(
            children: [
              Expanded(
                child: Card(
                  color: const Color(0xFF1E2235),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Icon(Icons.collections_bookmark,
                            color: Colors.tealAccent, size: 28),
                        const SizedBox(height: 8),
                        Text(
                          '${_clipboardStash.length}',
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text('Saved Snippets',
                            style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  color: const Color(0xFF1E2235),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Icon(Icons.plus_one,
                            color: Colors.amberAccent, size: 28),
                        const SizedBox(height: 8),
                        Text(
                          '$_floatingCounter',
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text('Live Floating Tally',
                            style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Active Floating Note Card
          Card(
            color: const Color(0xFF1E2235),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.sticky_note_2, color: Colors.orangeAccent),
                          SizedBox(width: 8),
                          Text(
                            'Active Scratchpad Note',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () =>
                            setState(() => _floatingNoteController.clear()),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _floatingNoteController,
                    maxLines: 3,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: 'Type persistent screen note here...',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) => setState(() {}),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: SMART CLIPBOARD STASH & TEXT TRANSFORMER
  Widget _buildClipboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Multi-Slot ClipStash',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Collect multiple text snippets and instantly transform or extract data.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // Input Box to Add Snippets
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _stashInputController,
                  decoration: const InputDecoration(
                    labelText: 'Add text snippet or link',
                    hintText: 'Paste copied content here...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  backgroundColor: Colors.indigoAccent,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (_stashInputController.text.trim().isNotEmpty) {
                    setState(() {
                      _clipboardStash.add(_stashInputController.text.trim());
                      _stashInputController.clear();
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Snippet added to ClipStash!')),
                    );
                  }
                },
                child: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // List of Stash Items
          if (_clipboardStash.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Text('No snippets in stash. Add some above!'),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _clipboardStash.length,
              itemBuilder: (context, index) {
                final item = _clipboardStash[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: const Color(0xFF1E2235),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SelectableText(
                          item,
                          style: const TextStyle(fontSize: 13),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              icon: const Icon(Icons.text_fields, size: 14),
                              label: const Text('UPPERCASE',
                                  style: TextStyle(fontSize: 10)),
                              onPressed: () {
                                setState(() {
                                  _clipboardStash[index] = item.toUpperCase();
                                });
                              },
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              icon: const Icon(Icons.cleaning_services, size: 14),
                              label: const Text('Clean Spaces',
                                  style: TextStyle(fontSize: 10)),
                              onPressed: () {
                                setState(() {
                                  _clipboardStash[index] =
                                      item.replaceAll(RegExp(r'\s+'), ' ');
                                });
                              },
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              icon: const Icon(Icons.email, size: 14),
                              label: const Text('Extract Contacts',
                                  style: TextStyle(fontSize: 10)),
                              onPressed: () {
                                final emails = RegExp(
                                        r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}')
                                    .allMatches(item)
                                    .map((m) => m.group(0))
                                    .join(', ');
                                final result = emails.isNotEmpty
                                    ? 'Extracted: $emails'
                                    : 'No emails found';
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(result)),
                                );
                              },
                            ),
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              icon: const Icon(Icons.delete,
                                  size: 16, color: Colors.redAccent),
                              onPressed: () {
                                setState(() {
                                  _clipboardStash.removeAt(index);
                                });
                              },
                            ),
                          ],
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

  // TAB 3: INSTANT SHOPPING DEAL EVALUATOR
  Widget _buildDealEvaluatorTab() {
    final double priceA = double.tryParse(_priceAController.text) ?? 0.0;
    final double discA = double.tryParse(_discountAController.text) ?? 0.0;
    final double netA = priceA - (priceA * (discA / 100));

    final double priceB = double.tryParse(_priceBController.text) ?? 0.0;
    final double discB = double.tryParse(_discountBController.text) ?? 0.0;
    final double netB = priceB - (priceB * (discB / 100));

    String dealWinner = 'Enter prices to compare';
    Color winnerColor = Colors.grey;

    if (netA > 0 && netB > 0) {
      if (netA < netB) {
        dealWinner = 'Deal A is better by \$${(netB - netA).toStringAsFixed(2)}!';
        winnerColor = Colors.greenAccent;
      } else if (netB < netA) {
        dealWinner = 'Deal B is better by \$${(netA - netB).toStringAsFixed(2)}!';
        winnerColor = Colors.tealAccent;
      } else {
        dealWinner = 'Both deals cost the exact same!';
        winnerColor = Colors.amberAccent;
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Deal & Savings Evaluator',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Quickly compare two shopping deals to see which one saves real money.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // Deal Comparison Result Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2235),
              border: Border.all(color: winnerColor, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Icon(Icons.stars, color: winnerColor, size: 32),
                const SizedBox(height: 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    dealWinner,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: winnerColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Option A Card
          Card(
            color: const Color(0xFF1E2235),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Option A (e.g. Regular Store)',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.indigoAccent)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _priceAController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Original Price (\$)',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _discountAController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Discount (%)',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Net Final Price: \$${netA.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Option B Card
          Card(
            color: const Color(0xFF1E2235),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Option B (e.g. Online Store / Promo Code)',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.tealAccent)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _priceBController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Original Price (\$)',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _discountBController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Discount (%)',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Net Final Price: \$${netB.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 4: FLOATING HUD STYLER & OVERLAY SETTINGS
  Widget _buildOverlaySettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating HUD Customizer',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Personalize transparency, colors, and quick shortcuts for your overlay bubble.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          SwitchListTile(
            title: const Text('Enable Floating Overlay Bubble'),
            subtitle: const Text('Keep float widget visible on top of app context'),
            value: _overlayEnabled,
            activeColor: Colors.indigoAccent,
            onChanged: (val) {
              setState(() {
                _overlayEnabled = val;
              });
            },
          ),
          const Divider(),

          // Opacity Slider
          ListTile(
            title: const Text('Overlay Opacity'),
            subtitle: Text('${(_bubbleOpacity * 100).toInt()}% visible'),
          ),
          Slider(
            value: _bubbleOpacity,
            min: 0.3,
            max: 1.0,
            divisions: 7,
            activeColor: Colors.indigoAccent,
            onChanged: (val) {
              setState(() {
                _bubbleOpacity = val;
              });
            },
          ),
          const Divider(),

          // Theme Color Selector
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              'Floating Bubble Accent Color',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildColorChoice(Colors.indigo),
              _buildColorChoice(Colors.deepPurple),
              _buildColorChoice(Colors.teal),
              _buildColorChoice(Colors.amber),
              _buildColorChoice(Colors.redAccent),
            ],
          ),
          const SizedBox(height: 24),

          // Test Notification Trigger Banner
          Card(
            color: const Color(0xFF1E2235),
            child: ListTile(
              leading: const Icon(Icons.notifications_active, color: Colors.amberAccent),
              title: const Text('Simulate Floating Notification HUD'),
              subtitle: const Text('Trigger quick ambient heads-up toast'),
              trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      behavior: SnackBarBehavior.floating,
                      margin: const EdgeInsets.only(
                          bottom: 20, left: 16, right: 16),
                      backgroundColor: Colors.indigoAccent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      content: Row(
                        children: const [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'QuickFloat Overlay HUD synced successfully!',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                child: const Text('Test'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorChoice(Color color) {
    final bool isSelected = _bubbleColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          _bubbleColor = color;
        });
      },
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent,
            width: 3,
          ),
        ),
        child: isSelected
            ? const Icon(Icons.check, color: Colors.white, size: 20)
            : null,
      ),
    );
  }
}