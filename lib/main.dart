import 'package:flutter/material.dart';

void main() {
  runApp(const BubbleDeckApp());
}

class BubbleDeckApp extends StatelessWidget {
  const BubbleDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BubbleDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.dark(
          primary: Colors.teal,
          secondary: Colors.amber,
          surface: const Color(0xFF1E293B),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // App-wide state
  bool _overlayPermissionGranted = true;
  bool _floatingDockEnabled = true;
  bool _notificationsEnabled = true;
  String _activeTheme = 'Teal Glow';

  final List<Map<String, String>> _snippets = [
    {
      'title': 'Store Discount Promo',
      'content': 'Use coupon code SAVE50 to get \$50 discount on orders over \$100!',
      'category': 'Promo',
      'time': '10 mins ago'
    },
    {
      'title': 'Meeting Location Link',
      'content': 'https://maps.example.com/location?id=88392',
      'category': 'Link',
      'time': '1 hr ago'
    },
    {
      'title': 'Quick Client Reply',
      'content': 'Thanks for reaching out! I will review the file and get back to you shortly.',
      'category': 'Template',
      'time': '3 hrs ago'
    },
  ];

  void _addSnippet(String title, String content, String category) {
    setState(() {
      _snippets.insert(0, {
        'title': title,
        'content': content,
        'category': category,
        'time': 'Just now',
      });
    });
  }

  void _deleteSnippet(int index) {
    setState(() {
      _snippets.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      FloatingDockTab(
        floatingEnabled: _floatingDockEnabled,
        onToggleFloating: (val) {
          setState(() {
            _floatingDockEnabled = val;
          });
        },
        snippets: _snippets,
      ),
      SnippetVaultTab(
        snippets: _snippets,
        onAddSnippet: _addSnippet,
        onDeleteSnippet: _deleteSnippet,
      ),
      OverlayToolsTab(
        onSaveTemplate: (title, text) {
          _addSnippet(title, text, 'Template');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Template saved to Snippet Vault!')),
          );
        },
      ),
      SettingsTab(
        overlayPermissionGranted: _overlayPermissionGranted,
        notificationsEnabled: _notificationsEnabled,
        activeTheme: _activeTheme,
        onToggleOverlay: (val) => setState(() => _overlayPermissionGranted = val),
        onToggleNotifications: (val) => setState(() => _notificationsEnabled = val),
        onThemeChanged: (val) => setState(() => _activeTheme = val),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: pages[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Floating Dock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: 'Snippet Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build),
            label: 'Overlay Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Control Hub',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// TAB 1: FLOATING DOCK INTERACTIVE SIMULATOR
// ==========================================
class FloatingDockTab extends StatefulWidget {
  final bool floatingEnabled;
  final ValueChanged<bool> onToggleFloating;
  final List<Map<String, String>> snippets;

  const FloatingDockTab({
    super.key,
    required this.floatingEnabled,
    required this.onToggleFloating,
    required this.snippets,
  });

  @override
  State<FloatingDockTab> createState() => _FloatingDockTabState();
}

class _FloatingDockTabState extends State<FloatingDockTab> {
  // Draggable bubble offsets inside phone canvas
  Offset _bubble1Pos = const Offset(20, 80);
  Offset _bubble2Pos = const Offset(220, 140);
  Offset _bubble3Pos = const Offset(40, 260);

  String _floatingOutput = 'Tap any floating bubble to open micro tool overlay!';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.teal.withOpacity(0.2),
                    radius: 24,
                    child: const Icon(Icons.layers, color: Colors.teal),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'BubbleDeck Overlay Engine',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.floatingEnabled ? 'Active • Ready to draw over apps' : 'Paused • Tap switch to activate',
                          style: TextStyle(
                            fontSize: 12,
                            color: widget.floatingEnabled ? Colors.green : Colors.orange,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: widget.floatingEnabled,
                    onChanged: widget.onToggleFloating,
                    activeColor: Colors.teal,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Floating Notification Banner Simulation
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.indigo.shade400, width: 1),
            ),
            child: Row(
              children: [
                const Icon(Icons.notifications_active, color: Colors.amber, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Active Floating Banner: Tap bubbles on preview screen below!',
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            'Live Screen Floating Canvas Simulator',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 6),
          const Text(
            'Drag floating bubbles around to test screen positions. Tap them to trigger smart overlays.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 12),

          // Interactive Canvas Container
          Container(
            height: 380,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF020617),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.teal.withOpacity(0.5), width: 2),
            ),
            child: Stack(
              children: [
                // Simulated App background content
                Positioned(
                  top: 20,
                  left: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 12, width: 140, color: Colors.white70),
                      const SizedBox(height: 8),
                      Container(height: 8, width: 220, color: Colors.white70),
                      const SizedBox(height: 6),
                      Container(height: 8, width: 180, color: Colors.white70),
                      const SizedBox(height: 20),
                      Container(
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            '[ Simulated Mobile Browser / Social Feed ]',
                            style: TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Draggable Bubble 1: Quick Note & Snippets
                Positioned(
                  left: _bubble1Pos.dx,
                  top: _bubble1Pos.dy,
                  child: GestureDetector(
                    onPanUpdate: (details) {
                      setState(() {
                        _bubble1Pos += details.delta;
                      });
                    },
                    onTap: () {
                      _showQuickNoteOverlay(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(color: Colors.black87, blurRadius: 6, offset: Offset(2, 4))
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.edit_note, color: Colors.black, size: 18),
                          SizedBox(width: 6),
                          Text(
                            'Quick Snip',
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Draggable Bubble 2: Floating Discount Calc
                Positioned(
                  left: _bubble2Pos.dx,
                  top: _bubble2Pos.dy,
                  child: GestureDetector(
                    onPanUpdate: (details) {
                      setState(() {
                        _bubble2Pos += details.delta;
                      });
                    },
                    onTap: () {
                      _showDiscountOverlay(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(color: Colors.black87, blurRadius: 6, offset: Offset(2, 4))
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.calculate, color: Colors.black, size: 18),
                          SizedBox(width: 6),
                          Text(
                            'Price Calc',
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Draggable Bubble 3: Quick Reply Templates
                Positioned(
                  left: _bubble3Pos.dx,
                  top: _bubble3Pos.dy,
                  child: GestureDetector(
                    onPanUpdate: (details) {
                      setState(() {
                        _bubble3Pos += details.delta;
                      });
                    },
                    onTap: () {
                      _showTemplatesOverlay(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.purpleAccent,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(color: Colors.black87, blurRadius: 6, offset: Offset(2, 4))
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.bolt, color: Colors.white, size: 18),
                          SizedBox(width: 6),
                          Text(
                            'Templates',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Canvas Bottom Status Strip
                Positioned(
                  bottom: 12,
                  left: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B).withOpacity(0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _floatingOutput,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11, color: Colors.tealAccent),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Active Shortcuts Quick Dock
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Quick Pin Dock Shortcuts',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAxisAlignment.start,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.copy, size: 16, color: Colors.teal),
                        label: const Text('Auto-Paste Link'),
                        backgroundColor: const Color(0xFF0F172A),
                        onPressed: () {
                          setState(() {
                            _floatingOutput = 'Auto-Paste Link Bubble Triggered!';
                          });
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.attach_money, size: 16, color: Colors.amber),
                        label: const Text('Convert \$ to Local'),
                        backgroundColor: const Color(0xFF0F172A),
                        onPressed: () {
                          setState(() {
                            _floatingOutput = 'Currency Overlay Activated: \$1.00 = LKR 305.50';
                          });
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.send, size: 16, color: Colors.purpleAccent),
                        label: const Text('Fast WhatsApp Reply'),
                        backgroundColor: const Color(0xFF0F172A),
                        onPressed: () {
                          setState(() {
                            _floatingOutput = 'Template Bubble Ready for WhatsApp Overlay!';
                          });
                        },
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

  void _showQuickNoteOverlay(BuildContext context) {
    final noteController = TextEditingController();
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Floating Quick Snip Note',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                  Icon(Icons.edit_note, color: Colors.teal),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: noteController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Type fast note or paste screen content here...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    if (noteController.text.trim().isNotEmpty) {
                      Navigator.pop(ctx);
                      setState(() {
                        _floatingOutput = 'Saved Quick Snip: "${noteController.text.trim()}"';
                      });
                    }
                  },
                  icon: const Icon(Icons.save),
                  label: const Text('Save to Floating Vault'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDiscountOverlay(BuildContext context) {
    final priceController = TextEditingController();
    final discountController = TextEditingController();
    String calculatedResult = '';

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Floating Discount & Price Calculator',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber),
                      ),
                      Icon(Icons.calculate, color: Colors.amber),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: priceController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: discountController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Discount (%)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (calculatedResult.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        calculatedResult,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
                      ),
                    ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: () {
                        double price = double.tryParse(priceController.text) ?? 0;
                        double discount = double.tryParse(discountController.text) ?? 0;
                        double finalPrice = price - (price * (discount / 100));
                        double savings = price - finalPrice;

                        setModalState(() {
                          calculatedResult =
                              'Final: \$${finalPrice.toStringAsFixed(2)} (You save \$${savings.toStringAsFixed(2)})';
                        });
                      },
                      child: const Text('Calculate Deal'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showTemplatesOverlay(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quick Reply Floating Templates',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.purpleAccent),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.chat_bubble_outline, color: Colors.purpleAccent),
                title: const Text('I am currently driving, will text back!'),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() {
                    _floatingOutput = 'Copied Quick Reply to Overlay Clipboard!';
                  });
                },
              ),
              ListTile(
                leading: const Icon(Icons.work_outline, color: Colors.purpleAccent),
                title: const Text('Please email details to my primary address.'),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() {
                    _floatingOutput = 'Copied Business Template!';
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

// ==========================================
// TAB 2: SNIPPET VAULT & CONTEXTUAL HUB
// ==========================================
class SnippetVaultTab extends StatefulWidget {
  final List<Map<String, String>> snippets;
  final Function(String, String, String) onAddSnippet;
  final Function(int) onDeleteSnippet;

  const SnippetVaultTab({
    super.key,
    required this.snippets,
    required this.onAddSnippet,
    required this.onDeleteSnippet,
  });

  @override
  State<SnippetVaultTab> createState() => _SnippetVaultTabState();
}

class _SnippetVaultTabState extends State<SnippetVaultTab> {
  String _selectedCategory = 'All';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredSnippets = widget.snippets.where((item) {
      final matchesCategory = _selectedCategory == 'All' || item['category'] == _selectedCategory;
      final matchesQuery = _searchQuery.isEmpty ||
          item['title']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item['content']!.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Smart Vault & Snippets',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    'Stored screen text, links & float templates',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              IconButton(
                style: IconButton.styleFrom(backgroundColor: Colors.teal),
                icon: const Icon(Icons.add, color: Colors.black),
                onPressed: () => _openAddSnippetDialog(context),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Search Box
          TextField(
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
              });
            },
            decoration: const InputDecoration(
              hintText: 'Search stored snippets...',
              prefixIcon: Icon(Icons.search, color: Colors.teal),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),

          // Category Chips Row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Promo', 'Link', 'Template', 'Notes'].map((cat) {
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    selected: isSelected,
                    label: Text(cat),
                    selectedColor: Colors.teal,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (bool selected) {
                      setState(() {
                        _selectedCategory = cat;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          // List of Snippets
          if (filteredSnippets.isEmpty)
            Container(
              padding: const EdgeInsets.all(30),
              alignment: Alignment.center,
              child: Column(
                children: const [
                  Icon(Icons.inventory, size: 48, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    'No snippets found in this category.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredSnippets.length,
              itemBuilder: (context, index) {
                final item = filteredSnippets[index];
                return Card(
                  color: const Color(0xFF1E293B),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: _getCategoryColor(item['category']!).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                item['category']!,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: _getCategoryColor(item['category']!),
                                ),
                              ),
                            ),
                            Text(
                              item['time']!,
                              style: const TextStyle(fontSize: 11, color: Colors.grey),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['title']!,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['content']!,
                          style: const TextStyle(fontSize: 13, color: Colors.white70),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.copy, size: 18, color: Colors.teal),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Copied "${item['title']}" to clipboard!')),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 18, color: Colors.redAccent),
                              onPressed: () {
                                widget.onDeleteSnippet(index);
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

  Color _getCategoryColor(String cat) {
    switch (cat) {
      case 'Promo':
        return Colors.amber;
      case 'Link':
        return Colors.blue;
      case 'Template':
        return Colors.purpleAccent;
      default:
        return Colors.teal;
    }
  }

  void _openAddSnippetDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final contentCtrl = TextEditingController();
    String category = 'Notes';

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('Add Custom Vault Snippet', style: TextStyle(color: Colors.white)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Snippet Title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: contentCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Content / Text / Link',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: category,
                  dropdownColor: const Color(0xFF1E293B),
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Promo', 'Link', 'Template', 'Notes']
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) category = val;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.black),
              onPressed: () {
                if (titleCtrl.text.isNotEmpty && contentCtrl.text.isNotEmpty) {
                  widget.onAddSnippet(titleCtrl.text, contentCtrl.text, category);
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Add Snippet'),
            ),
          ],
        );
      },
    );
  }
}

// ==========================================
// TAB 3: OVERLAY TOOLS & SMART CONVERTERS
// ==========================================
class OverlayToolsTab extends StatefulWidget {
  final Function(String, String) onSaveTemplate;

  const OverlayToolsTab({super.key, required this.onSaveTemplate});

  @override
  State<OverlayToolsTab> createState() => _OverlayToolsTabState();
}

class _OverlayToolsTabState extends State<OverlayToolsTab> {
  // Price & Tax Utility State
  final _amountCtrl = TextEditingController(text: '100');
  final _taxCtrl = TextEditingController(text: '15');
  double _taxResult = 115.0;

  // Currency Converter State
  final _usdCtrl = TextEditingController(text: '50');
  double _convertedLkr = 15275.0; // Simulated rate \$1 = LKR 305.50

  // Quick Template Builder State
  final _tmplTitleCtrl = TextEditingController();
  final _tmplBodyCtrl = TextEditingController();

  void _calculateTax() {
    double amt = double.tryParse(_amountCtrl.text) ?? 0;
    double tax = double.tryParse(_taxCtrl.text) ?? 0;
    setState(() {
      _taxResult = amt + (amt * (tax / 100));
    });
  }

  void _convertCurrency() {
    double usd = double.tryParse(_usdCtrl.text) ?? 0;
    setState(() {
      _convertedLkr = usd * 305.50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Floating Micro-Tools',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const Text(
            'Instant utilities designed to run as quick floating popups',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // Tool 1: Price + Sales Tax / Tip Calculator
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.receipt_long, color: Colors.amber),
                      SizedBox(width: 8),
                      Text(
                        'Tax & Tip Floating Calculator',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _amountCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Base Price (\$)',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) => _calculateTax(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _taxCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Tax/Tip (%)',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) => _calculateTax(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Total Price: \$${_taxResult.toStringAsFixed(2)}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Tool 2: Instant Currency Converter
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.currency_exchange, color: Colors.teal),
                      SizedBox(width: 8),
                      Text(
                        'Live Floating Currency Converter',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _usdCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Amount in USD (\$)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => _convertCurrency(),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.teal.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Equivalent: LKR ${_convertedLkr.toStringAsFixed(2)}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Tool 3: Quick Reply Template Builder
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.extension, color: Colors.purpleAccent),
                      SizedBox(width: 8),
                      Text(
                        'Floating Reply Template Builder',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _tmplTitleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Template Title (e.g. Sales Inquiry)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _tmplBodyCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Canned Reply Content',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purpleAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        if (_tmplTitleCtrl.text.isNotEmpty && _tmplBodyCtrl.text.isNotEmpty) {
                          widget.onSaveTemplate(_tmplTitleCtrl.text, _tmplBodyCtrl.text);
                          _tmplTitleCtrl.clear();
                          _tmplBodyCtrl.clear();
                        }
                      },
                      icon: const Icon(Icons.bookmark_add),
                      label: const Text('Save to Overlay Floating Menu'),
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

// ==========================================
// TAB 4: SETTINGS & CONTROL HUB
// ==========================================
class SettingsTab extends StatelessWidget {
  final bool overlayPermissionGranted;
  final bool notificationsEnabled;
  final String activeTheme;
  final ValueChanged<bool> onToggleOverlay;
  final ValueChanged<bool> onToggleNotifications;
  final ValueChanged<String> onThemeChanged;

  const SettingsTab({
    super.key,
    required this.overlayPermissionGranted,
    required this.notificationsEnabled,
    required this.activeTheme,
    required this.onToggleOverlay,
    required this.onToggleNotifications,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Control Hub & Permissions',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const Text(
            'Configure floating permissions & daily engagement features',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // System Overlay Permissions Box
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.security, color: Colors.teal),
                      SizedBox(width: 8),
                      Text(
                        'System Permissions',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    title: const Text('Display Over Other Apps', style: TextStyle(fontSize: 14)),
                    subtitle: const Text('Allows floating bubble dock over social apps & browsers', style: TextStyle(fontSize: 11, color: Colors.grey)),
                    value: overlayPermissionGranted,
                    activeColor: Colors.teal,
                    onChanged: onToggleOverlay,
                  ),
                  const Divider(color: Colors.white70),
                  SwitchListTile(
                    title: const Text('Floating Banner Notifications', style: TextStyle(fontSize: 14)),
                    subtitle: const Text('Show live floating snippet alerts in notification shade', style: TextStyle(fontSize: 11, color: Colors.grey)),
                    value: notificationsEnabled,
                    activeColor: Colors.teal,
                    onChanged: onToggleNotifications,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Customization Theme Picker
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.palette, color: Colors.amber),
                      SizedBox(width: 8),
                      Text(
                        'Floating Bubble Theme',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: ['Teal Glow', 'Neon Purple', 'Cyber Amber', 'Minimal Slate'].map((themeName) {
                      final isSelected = activeTheme == themeName;
                      return ChoiceChip(
                        selected: isSelected,
                        label: Text(themeName),
                        selectedColor: Colors.amber,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                        ),
                        onSelected: (selected) {
                          if (selected) onThemeChanged(themeName);
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Daily User Engagement Stats
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.auto_graph, color: Colors.purpleAccent),
                      SizedBox(width: 8),
                      Text(
                        'Daily Utility Activity',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatColumn('Floating Snips', '42'),
                      _buildStatColumn('Time Saved', '18 mins'),
                      _buildStatColumn('Active Dock', 'ON'),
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

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.tealAccent),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }
}