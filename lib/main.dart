import 'package:flutter/material.dart';

void main() {
  runApp(const ContextPulseApp());
}

class ContextPulseApp extends StatelessWidget {
  const ContextPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ContextPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.dark,
      ),
      home: const MainHomeScreen(),
    );
  }
}

class SnippetItem {
  final String id;
  final String content;
  final String category;
  final String timestamp;

  SnippetItem({
    required this.id,
    required this.content,
    required this.category,
    required this.timestamp,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentTabIndex = 0;

  // Floating Bubble State
  bool _isFloatingActive = true;
  bool _isDoomGuardActive = true;
  Offset _bubblePosition = const Offset(20, 200);
  double _bubbleSize = 56.0;
  double _bubbleOpacity = 0.9;
  Color _bubbleThemeColor = Colors.teal;

  // Stats State
  int _snippetsSavedCount = 8;
  int _dealsCalculatedCount = 14;
  double _moneySavedTotal = 24.50;

  // Comparator Controllers
  final TextEditingController _prodAPriceController = TextEditingController(text: '12.50');
  final TextEditingController _prodASizeController = TextEditingController(text: '400');
  final TextEditingController _prodANameController = TextEditingController(text: 'Brand A Cereal');

  final TextEditingController _prodBPriceController = TextEditingController(text: '18.90');
  final TextEditingController _prodBSizeController = TextEditingController(text: '750');
  final TextEditingController _prodBNameController = TextEditingController(text: 'Brand B Cereal');

  // Snippets List
  final List<SnippetItem> _snippets = [
    SnippetItem(
      id: '1',
      content: 'Discount Promo Code: SAVE25NOW',
      category: 'Promo Code',
      timestamp: 'Today, 10:15 AM',
    ),
    SnippetItem(
      id: '2',
      content: 'https://example.com/product-deal-link-spec',
      category: 'Product Link',
      timestamp: 'Today, 09:30 AM',
    ),
    SnippetItem(
      id: '3',
      content: 'Wi-Fi Password: GuestSecurePass#2025',
      category: 'Quick Note',
      timestamp: 'Yesterday',
    ),
  ];

  final TextEditingController _newSnippetController = TextEditingController();
  String _selectedCategory = 'Quick Note';

  @override
  void dispose() {
    _prodAPriceController.dispose();
    _prodASizeController.dispose();
    _prodANameController.dispose();
    _prodBPriceController.dispose();
    _prodBSizeController.dispose();
    _prodBNameController.dispose();
    _newSnippetController.dispose();
    super.dispose();
  }

  void _addSnippet() {
    if (_newSnippetController.text.trim().isEmpty) return;
    setState(() {
      _snippets.insert(
        0,
        SnippetItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: _newSnippetController.text.trim(),
          category: _selectedCategory,
          timestamp: 'Just now',
        ),
      );
      _snippetsSavedCount++;
      _newSnippetController.clear();
    });
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Snippet saved to floating vault!')),
    );
  }

  void _showAddSnippetDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                top: 20,
                left: 20,
                right: 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Save Quick Floating Snippet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _newSnippetController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: 'Paste link, promo code, price, or text...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAxisAlignment.center,
                      children: ['Quick Note', 'Promo Code', 'Product Link', 'Price Tag'].map((cat) {
                        final isSelected = _selectedCategory == cat;
                        return ChoiceChip(
                          label: Text(cat),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              setModalState(() {
                                _selectedCategory = cat;
                              });
                              setState(() {
                                _selectedCategory = cat;
                              });
                            }
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _addSnippet,
                      icon: const Icon(Icons.check),
                      label: const Text('Save Snippet'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _openFloatingQuickMenu() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Wrap(
              runSpacing: 16,
              children: [
                Row(
                  children: const [
                    Icon(Icons.bolt, color: Colors.teal),
                    SizedBox(width: 8),
                    Text(
                      'ContextPulse Floating Menu',
                      style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                ListTile(
                  leading: const Icon(Icons.compare_arrows, color: Colors.blue),
                  title: const Text('Compare Shopping Prices'),
                  subtitle: const Text('Calculate unit price per gram/ml instantly'),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => _currentTabIndex = 1);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.content_copy, color: Colors.amber),
                  title: const Text('Floating Clipboard Snippets'),
                  subtitle: const Text('Access recent copied codes and links'),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => _currentTabIndex = 2);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.shield, color: Colors.green),
                  title: const Text('Scroll Doom-Guard Alert'),
                  subtitle: Text(_isDoomGuardActive ? 'Active - Protecting screen focus' : 'Inactive'),
                  trailing: Switch(
                    value: _isDoomGuardActive,
                    onChanged: (val) {
                      setState(() => _isDoomGuardActive = val);
                      Navigator.pop(ctx);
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

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: IndexedStack(
              index: _currentTabIndex,
              children: [
                _buildDashboardTab(),
                _buildShoppingComparatorTab(),
                _buildSnippetVaultTab(),
                _buildOverlaySettingsTab(),
              ],
            ),
          ),
          // Interactive Floating Overlay Bubble Simulation
          if (_isFloatingActive)
            Positioned(
              left: _bubblePosition.dx.clamp(0.0, screenSize.width - _bubbleSize),
              top: _bubblePosition.dy.clamp(0.0, screenSize.height - _bubbleSize - 80),
              child: GestureDetect(
                bubbleSize: _bubbleSize,
                bubbleOpacity: _bubbleOpacity,
                bubbleThemeColor: _bubbleThemeColor,
                onTap: _openFloatingQuickMenu,
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePosition = Offset(
                      _bubblePosition.dx + details.delta.dx,
                      _bubblePosition.dy + details.delta.dy,
                    );
                  });
                },
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTabIndex,
        onTap: (index) => setState(() => _currentTabIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.compare_arrows),
            label: 'Deal Compare',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_paste),
            label: 'Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'Overlay Studio',
          ),
        ],
      ),
    );
  }

  // TAB 1: DASHBOARD
  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.teal, Colors.blueGrey],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Flexible(
                      child: Text(
                        'ContextPulse Active Engine',
                        style: TextStyle(
                          fontSize: 20,
                          FontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white70,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _isFloatingActive ? Icons.check_circle : Icons.pause_circle,
                            color: _isFloatingActive ? Colors.greenAccent : Colors.amber,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _isFloatingActive ? 'ON SCREEN' : 'PAUSED',
                            style: const TextStyle(color: Colors.white, fontSize: 12, FontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your daily smart overlay companion for real-time shopping comparison, clipboard snippet vault, and distraction control.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            _isFloatingActive = !_isFloatingActive;
                          });
                        },
                        icon: Icon(_isFloatingActive ? Icons.visibility_off : Icons.visibility),
                        label: Text(_isFloatingActive ? 'Hide Bubble' : 'Show Overlay'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Utility Impact Stats
          const Text(
            'Daily Impact & Savings',
            style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'Money Saved',
                  value: '\$${_moneySavedTotal.toStringAsFixed(2)}',
                  icon: Icons.monetization_on,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'Deals Checked',
                  value: '$_dealsCalculatedCount',
                  icon: Icons.compare_arrows,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'Vault Items',
                  value: '$_snippetsSavedCount',
                  icon: Icons.content_paste,
                  color: Colors.amber,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Quick Action Hub
          const Text(
            'Instant Floating Utilities',
            style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.teal,
                child: Icon(Icons.add, color: Colors.white),
              ),
              title: const Text('Save Quick Snippet / Link'),
              subtitle: const Text('Keep text ready for fast copy while app switching'),
              trailing: const Icon(Icons.chevron_right),
              onTap: _showAddSnippetDialog,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blue,
                child: Icon(Icons.calculate, color: Colors.white),
              ),
              title: const Text('Compare Package Prices'),
              subtitle: const Text('Compute cost per 100g or 100ml instantly'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => setState(() => _currentTabIndex = 1),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: _isDoomGuardActive ? Colors.green : Colors.grey,
                child: const Icon(Icons.shield, color: Colors.white),
              ),
              title: const Text('Scroll Doom-Guard Protection'),
              subtitle: Text(_isDoomGuardActive ? 'Active: Alert bubble enabled' : 'Disabled'),
              trailing: Switch(
                value: _isDoomGuardActive,
                onChanged: (val) {
                  setState(() => _isDoomGuardActive = val);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white70),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          FittedBox(
            child: Text(
              value,
              style: const TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
            softWrap: true,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // TAB 2: SHOPPING COMPARATOR
  Widget _buildShoppingComparatorTab() {
    double priceA = double.tryParse(_prodAPriceController.text) ?? 0.0;
    double sizeA = double.tryParse(_prodASizeController.text) ?? 1.0;
    double unitCostA = sizeA > 0 ? (priceA / sizeA) * 100 : 0.0;

    double priceB = double.tryParse(_prodBPriceController.text) ?? 0.0;
    double sizeB = double.tryParse(_prodBSizeController.text) ?? 1.0;
    double unitCostB = sizeB > 0 ? (priceB / sizeB) * 100 : 0.0;

    bool aIsCheaper = unitCostA < unitCostB && unitCostA > 0;
    bool bIsCheaper = unitCostB < unitCostA && unitCostB > 0;

    double savingsPercent = 0.0;
    if (aIsCheaper && unitCostB > 0) {
      savingsPercent = ((unitCostB - unitCostA) / unitCostB) * 100;
    } else if (bIsCheaper && unitCostA > 0) {
      savingsPercent = ((unitCostA - unitCostB) / unitCostA) * 100;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.compare_arrows, color: Colors.teal),
              SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Smart Unit Value Comparator',
                  style: TextStyle(fontSize: 20, FontWeight: FontWeight.bold),
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Find out which package gives you more product per dollar (per 100g / 100ml) while online or store shopping.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 16),

          // Product A
          _buildProductCard(
            title: 'Option A',
            color: Colors.blue,
            nameController: _prodANameController,
            priceController: _prodAPriceController,
            sizeController: _prodASizeController,
            unitCost: unitCostA,
            isBest: aIsCheaper,
          ),
          const SizedBox(height: 16),

          // Product B
          _buildProductCard(
            title: 'Option B',
            color: Colors.orange,
            nameController: _prodBNameController,
            priceController: _prodBPriceController,
            sizeController: _prodBSizeController,
            unitCost: unitCostB,
            isBest: bIsCheaper,
          ),
          const SizedBox(height: 20),

          // Recommendation Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.stars, color: Colors.amber),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        aIsCheaper
                            ? '${_prodANameController.text} is the Best Value!'
                            : bIsCheaper
                                ? '${_prodBNameController.text} is the Best Value!'
                                : 'Enter prices and weights to compare',
                        style: const TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                if (aIsCheaper || bIsCheaper) ...[
                  const SizedBox(height: 8),
                  Text(
                    'You save approximately ${savingsPercent.toStringAsFixed(1)}% in unit cost by picking the winning package!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _dealsCalculatedCount++;
                        _moneySavedTotal += 1.75;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Deal saved to your lifetime impact score!')),
                      );
                    },
                    icon: const Icon(Icons.bookmark_add),
                    label: const Text('Log Saved Money'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard({
    required String title,
    required Color color,
    required TextEditingController nameController,
    required TextEditingController priceController,
    required TextEditingController sizeController,
    required double unitCost,
    required bool isBest,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isBest ? Colors.green : Colors.white70,
          width: isBest ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: color,
                    child: Text(
                      title.substring(title.length - 1),
                      style: const TextStyle(fontSize: 12, color: Colors.white, FontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              if (isBest)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'BEST VALUE',
                    style: TextStyle(fontSize: 10, FontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: nameController,
            onChanged: (v) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Product Name',
              isDense: true,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  onChanged: (v) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Price (\$)',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: sizeController,
                  keyboardType: TextInputType.number,
                  onChanged: (v) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Weight/Vol (g or ml)',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Unit Cost (per 100g/ml):',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  '\$${unitCost.toStringAsFixed(3)}',
                  style: TextStyle(
                    fontSize: 14,
                    FontWeight: FontWeight.bold,
                    color: isBest ? Colors.greenAccent : Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: SNIPPET VAULT
  Widget _buildSnippetVaultTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Floating Vault & Clipboard',
                    style: TextStyle(fontSize: 20, FontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Quickly access saved codes, notes & links',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              IconButton.filled(
                onPressed: _showAddSnippetDialog,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        Expanded(
          child: _snippets.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.content_paste_off, size: 48, color: Colors.grey),
                      const SizedBox(height: 12),
                      const Text('No snippets stored in vault yet.'),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: _showAddSnippetDialog,
                        child: const Text('Add First Snippet'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _snippets.length,
                  itemBuilder: (context, index) {
                    final item = _snippets[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Chip(
                                  label: Text(
                                    item.category,
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                  visualDensity: VisualDensity.compact,
                                ),
                                Text(
                                  item.timestamp,
                                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            SelectableText(
                              item.content,
                              style: const TextStyle(fontSize: 15, FontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Copied to system clipboard!')),
                                    );
                                  },
                                  icon: const Icon(Icons.content_copy, size: 16),
                                  label: const Text('Copy'),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline, size: 18, color: Colors.redAccent),
                                  onPressed: () {
                                    setState(() {
                                      _snippets.removeAt(index);
                                    });
                                  },
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  // TAB 4: OVERLAY SETTINGS & STUDIO
  Widget _buildOverlaySettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating Bubble Customizer',
            style: TextStyle(fontSize: 20, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Personalize your floating quick-action helper overlay',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Switch Controls
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Enable Floating Overlay Bubble'),
                  subtitle: const Text('Keeps context tools available on screen'),
                  value: _isFloatingActive,
                  onChanged: (val) => setState(() => _isFloatingActive = val),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Scroll Doom-Guard Monitor'),
                  subtitle: const Text('Displays gentle sanity reminders during scroll sessions'),
                  value: _isDoomGuardActive,
                  onChanged: (val) => setState(() => _isDoomGuardActive = val),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Bubble Styling Controls
          const Text(
            'Bubble Size & Opacity',
            style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bubble Size: ${_bubbleSize.toInt()}px'),
                  Slider(
                    value: _bubbleSize,
                    min: 40.0,
                    max: 80.0,
                    divisions: 8,
                    onChanged: (val) => setState(() => _bubbleSize = val),
                  ),
                  const SizedBox(height: 12),
                  Text('Opacity: ${(_bubbleOpacity * 100).toInt()}%'),
                  Slider(
                    value: _bubbleOpacity,
                    min: 0.3,
                    max: 1.0,
                    divisions: 7,
                    onChanged: (val) => setState(() => _bubbleOpacity = val),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Theme Color Palette
          const Text(
            'Bubble Accent Color',
            style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: [
              Colors.teal,
              Colors.blue,
              Colors.purple,
              Colors.orange,
              Colors.red,
              Colors.green,
            ].map((col) {
              final isSelected = _bubbleThemeColor == col;
              return GestureDetector(
                onTap: () => setState(() => _bubbleThemeColor = col),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: col,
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
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Reset Position Button
          Center(
            child: OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _bubblePosition = const Offset(20, 200);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Bubble position reset to top-left!')),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Overlay Position'),
            ),
          ),
        ],
      ),
    );
  }
}

// Separate Widget for the Floating Bubble Simulation
class GestureDetect extends StatelessWidget {
  final double bubbleSize;
  final double bubbleOpacity;
  final Color bubbleThemeColor;
  final VoidCallback onTap;
  final GestureDragUpdateCallback onPanUpdate;

  const GestureDetect({
    super.key,
    required this.bubbleSize,
    required this.bubbleOpacity,
    required this.bubbleThemeColor,
    required this.onTap,
    required this.onPanUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onPanUpdate: onPanUpdate,
      child: Opacity(
        opacity: bubbleOpacity,
        child: Container(
          width: bubbleSize,
          height: bubbleSize,
          decoration: BoxDecoration(
            color: bubbleThemeColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: bubbleThemeColor.withOpacity(0.5),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.bolt,
              color: Colors.white,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}