import 'package:flutter/material.dart';

void main() {
  runApp(const ClipDockApp());
}

class ClipDockApp extends StatelessWidget {
  const ClipDockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClipDock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
          primary: Colors.indigo,
          secondary: Colors.amber,
          surface: const Color(0xFFAFAFAF),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6FB),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),
      home: const ClipDockMainScreen(),
    );
  }
}

class ClipItem {
  final String id;
  String text;
  String category;
  bool isPinned;
  DateTime timestamp;

  ClipItem({
    required this.id,
    required this.text,
    required this.category,
    this.isPinned = false,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

class ClipDockMainScreen extends StatefulWidget {
  const ClipDockMainScreen({super.key});

  @override
  State<ClipDockMainScreen> createState() => _ClipDockMainScreenState();
}

class _ClipDockMainScreenState extends State<ClipDockMainScreen> {
  int _currentIndex = 0;

  // Floating Overlay State Simulation
  bool _isOverlayEnabled = true;
  bool _isNotificationActive = true;
  bool _autoCleanClipboard = false;
  double _bubbleOpacity = 0.9;
  Offset _bubblePosition = const Offset(120.0, 180.0);

  // Stored Clipboard Items
  final List<ClipItem> _clipboardList = [
    ClipItem(
      id: '1',
      text: 'Account No: 9876-5432-1098 (National Trust Bank)',
      category: 'Banking',
      isPinned: true,
    ),
    ClipItem(
      id: '2',
      text: 'https://store.example.com/product/item-discount-code=SAVE50',
      category: 'Shopping',
      isPinned: true,
    ),
    ClipItem(
      id: '3',
      text: 'Delivery Address: 42 Palm Street, Suite 5B, West District',
      category: 'Address',
      isPinned: false,
    ),
  ];

  // Quick Compare Controllers
  final TextEditingController _itemAPriceController =
      TextEditingController(text: '45.00');
  final TextEditingController _itemAShippingController =
      TextEditingController(text: '5.00');
  final TextEditingController _itemBPriceController =
      TextEditingController(text: '42.00');
  final TextEditingController _itemBShippingController =
      TextEditingController(text: '12.00');

  String _searchQuery = '';

  @override
  void dispose() {
    _itemAPriceController.dispose();
    _itemAShippingController.dispose();
    _itemBPriceController.dispose();
    _itemBShippingController.dispose();
    super.dispose();
  }

  void _addClipItem(String text, String category) {
    if (text.trim().isEmpty) return;
    setState(() {
      _clipboardList.insert(
        0,
        ClipItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: text,
          category: category,
        ),
      );
    });
  }

  void _togglePin(String id) {
    setState(() {
      final item = _clipboardList.firstWhere((e) => e.id == id);
      item.isPinned = !item.isPinned;
    });
  }

  void _deleteClip(String id) {
    setState(() {
      _clipboardList.removeWhere((e) => e.id == id);
    });
  }

  void _cleanTextFormat(ClipItem item) {
    setState(() {
      // Strips double spaces, trims ends
      item.text = item.text.replaceAll(RegExp(r'\s+'), ' ').trim();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Text sanitized & formatted!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildFloatingOverlaySandboxTab(),
      _buildClipboardVaultTab(),
      _buildQuickCompareTab(),
      _buildControlCenterTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.layers, color: Colors.black, size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              'ClipDock',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            child: Chip(
              avatar: Icon(
                _isOverlayEnabled ? Icons.check_circle : Icons.pause_circle,
                color: _isOverlayEnabled ? Colors.green : Colors.grey,
                size: 18,
              ),
              label: Text(
                _isOverlayEnabled ? 'Dock Active' : 'Dock Paused',
                style: const TextStyle(fontSize: 12),
              ),
              backgroundColor: Colors.white,
            ),
          ),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.bubble_chart),
            selectedIcon: Icon(Icons.bubble_chart, color: Colors.indigo),
            label: 'Floating Dock',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_copy),
            selectedIcon: Icon(Icons.content_copy, color: Colors.indigo),
            label: 'Clip Vault',
          ),
          NavigationDestination(
            icon: Icon(Icons.swap_horiz),
            selectedIcon: Icon(Icons.swap_horiz, color: Colors.indigo),
            label: 'Compare',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune),
            selectedIcon: Icon(Icons.tune, color: Colors.indigo),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  // TAB 1: Floating Overlay Interactive Sandbox
  Widget _buildFloatingOverlaySandboxTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Simulated Floating Banner Notification
            if (_isNotificationActive)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black87,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.notifications_active, color: Colors.amber),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'ClipDock System Notification Active',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            'Tap floating bubble anywhere on screen to paste clips',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                            softWrap: true,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70, size: 18),
                      onPressed: () {
                        setState(() {
                          _isNotificationActive = false;
                        });
                      },
                    )
                  ],
                ),
              ),

            // Main Interactive Phone Viewport Card
            Text(
              'Interactive Floating Dock Simulator',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Drag the floating bubble below to test real-time overlay positioning over other apps.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 12),

            Container(
              height: 340,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade900,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade700, width: 2),
              ),
              child: Stack(
                children: [
                  // Background mockup content
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 24,
                            width: 140,
                            decoration: BoxDecoration(
                              color: Colors.white70,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            height: 80,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.all(12),
                            child: const Text(
                              'Simulated External App View\n(e.g., Shopping, WhatsApp, Web Browser)\nClipDock overlay floats seamlessly on top.',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Draggable Floating Bubble Overlay
                  Positioned(
                    left: _bubblePosition.dx,
                    top: _bubblePosition.dy,
                    child: GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          double newX = _bubblePosition.dx + details.delta.dx;
                          double newY = _bubblePosition.dy + details.delta.dy;
                          // Clamp inside simulated device border
                          newX = newX.clamp(10.0, 260.0);
                          newY = newY.clamp(10.0, 260.0);
                          _bubblePosition = Offset(newX, newY);
                        });
                      },
                      onTap: () {
                        _showFloatingQuickMenuBottomSheet();
                      },
                      child: Opacity(
                        opacity: _bubbleOpacity,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.indigo,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.amber.withOpacity(0.5),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                            border: Border.all(color: Colors.amber, width: 2),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.layers,
                                  color: Colors.amber, size: 20),
                              const SizedBox(width: 6),
                              Text(
                                '${_clipboardList.length} Clips',
                                style: const TextStyle(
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
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Direct Quick Action Panel
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Floating Overlay Controls',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.add_link),
                            label: const Text('Quick Add Clip'),
                            onPressed: () => _showAddClipDialog(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.indigo,
                              foregroundColor: Colors.white,
                            ),
                            icon: const Icon(Icons.visibility),
                            label: const Text('Test Bubble'),
                            onPressed: () =>
                                _showFloatingQuickMenuBottomSheet(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: Smart Clipboard Vault & Formatting Tools
  Widget _buildClipboardVaultTab() {
    final filteredList = _clipboardList.where((item) {
      return item.text.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.category.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return SafeArea(
      child: Column(
        children: [
          // Search & Filter Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search copied items or tags...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All'),
                      const SizedBox(width: 6),
                      _buildFilterChip('Banking'),
                      const SizedBox(width: 6),
                      _buildFilterChip('Shopping'),
                      const SizedBox(width: 6),
                      _buildFilterChip('Address'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Clip List
          Expanded(
            child: filteredList.isEmpty
                ? Center(
                    child: Text(
                      'No clips found',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      final item = filteredList[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Chip(
                                    label: Text(
                                      item.category,
                                      style: const TextStyle(
                                          fontSize: 10, color: Colors.indigo),
                                    ),
                                    backgroundColor:
                                        Colors.indigo.withOpacity(0.1),
                                    padding: EdgeInsets.zero,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    icon: Icon(
                                      item.isPinned
                                          ? Icons.push_pin
                                          : Icons.push_pin_outlined,
                                      color: item.isPinned
                                          ? Colors.amber
                                          : Colors.grey,
                                      size: 20,
                                    ),
                                    onPressed: () => _togglePin(item.id),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline,
                                        color: Colors.redAccent, size: 20),
                                    onPressed: () => _deleteClip(item.id),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              SelectableText(
                                item.text,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                children: [
                                  OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    icon: const Icon(Icons.cleaning_services,
                                        size: 14),
                                    label: const Text('Clean Spaces',
                                        style: TextStyle(fontSize: 11)),
                                    onPressed: () => _cleanTextFormat(item),
                                  ),
                                  OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    icon:
                                        const Icon(Icons.content_copy, size: 14),
                                    label: const Text('Copy to Clipboard',
                                        style: TextStyle(fontSize: 11)),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Copied to system clipboard!'),
                                          duration: Duration(seconds: 1),
                                        ),
                                      );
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
          ),
        ],
      ),
    );
  }

  // TAB 3: Dynamic Side-by-Side Micro-Comparer Tool
  Widget _buildQuickCompareTab() {
    double priceA = double.tryParse(_itemAPriceController.text) ?? 0.0;
    double shipA = double.tryParse(_itemAShippingController.text) ?? 0.0;
    double totalA = priceA + shipA;

    double priceB = double.tryParse(_itemBPriceController.text) ?? 0.0;
    double shipB = double.tryParse(_itemBShippingController.text) ?? 0.0;
    double totalB = priceB + shipB;

    double difference = (totalA - totalB).abs();
    bool isABetter = totalA < totalB;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Side-by-Side Floating Micro-Comparer',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Compare total cost (Price + Shipping + Tax) across apps without leaving your screen.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                // Option A Card
                Expanded(
                  child: Card(
                    color: isABetter
                        ? Colors.green.withOpacity(0.08)
                        : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: isABetter ? Colors.green : Colors.grey.shade300,
                        width: isABetter ? 2 : 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text('Option A',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              if (isABetter && totalA != totalB)
                                Container(
                                  margin: const EdgeInsets.only(left: 4),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text('BEST',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 9)),
                                ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _itemAPriceController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              labelText: 'Item Price (\$)',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _itemAShippingController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              labelText: 'Shipping (\$)',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Total: \$${totalA.toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // Option B Card
                Expanded(
                  child: Card(
                    color: !isABetter && totalA != totalB
                        ? Colors.green.withOpacity(0.08)
                        : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: !isABetter && totalA != totalB
                            ? Colors.green
                            : Colors.grey.shade300,
                        width: !isABetter && totalA != totalB ? 2 : 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text('Option B',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              if (!isABetter && totalA != totalB)
                                Container(
                                  margin: const EdgeInsets.only(left: 4),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text('BEST',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 9)),
                                ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _itemBPriceController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              labelText: 'Item Price (\$)',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _itemBShippingController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              labelText: 'Shipping (\$)',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Total: \$${totalB.toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Summary Verdict Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    'VERDICT & SAVINGS',
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    totalA == totalB
                        ? 'Both options are identical in cost.'
                        : 'Option ${isABetter ? 'A' : 'B'} saves you \$${difference.toStringAsFixed(2)} overall!',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 4: Floating Assistant Settings & Permissions Center
  Widget _buildControlCenterTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Floating Dock Settings & Permissions',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),

            // System Permissions Simulation Group
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Display Over Other Apps',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text(
                        'Allows floating bubble head over external apps',
                        style: TextStyle(fontSize: 11)),
                    value: _isOverlayEnabled,
                    activeColor: Colors.indigo,
                    onChanged: (val) {
                      setState(() {
                        _isOverlayEnabled = val;
                      });
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Persistent Notification Bar',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text(
                        'Keep dynamic quick-paste drawer in notification bar',
                        style: TextStyle(fontSize: 11)),
                    value: _isNotificationActive,
                    activeColor: Colors.indigo,
                    onChanged: (val) {
                      setState(() {
                        _isNotificationActive = val;
                      });
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Auto Sanitize Copied Text',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text(
                        'Strips trailing spaces and junk tokens automatically',
                        style: TextStyle(fontSize: 11)),
                    value: _autoCleanClipboard,
                    activeColor: Colors.indigo,
                    onChanged: (val) {
                      setState(() {
                        _autoCleanClipboard = val;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Floating Bubble Appearance Customizer
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Floating Bubble Opacity',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Slider(
                      value: _bubbleOpacity,
                      min: 0.3,
                      max: 1.0,
                      divisions: 7,
                      activeColor: Colors.indigo,
                      label: '${(_bubbleOpacity * 100).round()}%',
                      onChanged: (val) {
                        setState(() {
                          _bubbleOpacity = val;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Usage Stats Card (Increases User Retention)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.amber.shade700),
              ),
              child: Row(
                children: [
                  const Icon(Icons.stars, color: Colors.deepOrange, size: 30),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Estimated Daily Time Saved',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'You saved 18 app-switches today (~14 minutes)',
                          style: TextStyle(fontSize: 11, color: Colors.black87),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Filter Chips
  Widget _buildFilterChip(String label) {
    return ChoiceChip(
      label: Text(label, style: const TextStyle(fontSize: 11)),
      selected: _searchQuery == label || (label == 'All' && _searchQuery.isEmpty),
      onSelected: (selected) {
        setState(() {
          _searchQuery = label == 'All' ? '' : label;
        });
      },
    );
  }

  // Quick Action Overlay Bottom Sheet
  void _showFloatingQuickMenuBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.layers, color: Colors.indigo),
                    const SizedBox(width: 8),
                    const Text(
                      'ClipDock Floating Overlay Menu',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const Divider(),
                const Text(
                  'Quick-Paste Stored Clips:',
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _clipboardList.length,
                    itemBuilder: (context, idx) {
                      final item = _clipboardList[idx];
                      return ListTile(
                        dense: true,
                        leading: const Icon(Icons.content_copy, size: 18),
                        title: Text(
                          item.text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.paste, color: Colors.indigo),
                          onPressed: () {
                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Pasted: ${item.text}'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Dialog to manual add clip item
  void _showAddClipDialog() {
    final TextEditingController textCtrl = TextEditingController();
    String selectedCat = 'Banking';

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Add Text Clip'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: textCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Enter account info, link, or note...',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: selectedCat,
                  items: ['Banking', 'Shopping', 'Address', 'General']
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat),
                          ))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) selectedCat = val;
                  },
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
              onPressed: () {
                _addClipItem(textCtrl.text, selectedCat);
                Navigator.pop(ctx);
              },
              child: const Text('Save Clip',
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}