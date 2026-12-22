import 'package:flutter/material.dart';

void main() {
  runApp(const OmniDockApp());
}

class OmniDockApp extends StatelessWidget {
  const OmniDockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniDock Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F0F1A),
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

  // Master Floating Service Toggles
  bool _isOverlayActive = true;
  bool _isFloatingNotifEnabled = true;
  bool _isClipboardMonitorActive = true;
  bool _isEdgeDockEnabled = true;

  // Floating Pins State
  final List<Map<String, String>> _activePins = [
    {
      'title': 'Daraz vs Lazada Price',
      'detail': 'Item A: \$12.50 | Item B: \$10.99',
      'category': 'Shopping',
      'color': 'amber',
    },
    {
      'title': 'Study Formula Pin',
      'detail': 'E = mc² | A = πr²',
      'category': 'Reference',
      'color': 'teal',
    },
    {
      'title': 'Delivery Address Quick Pin',
      'detail': 'No. 42, Main Street, Colombo 03',
      'category': 'Quick Text',
      'color': 'indigo',
    },
  ];

  // Clipboard History Data
  final List<String> _clipboardStream = [
    'https://shopping-site.com/product/88923',
    'Discount Code: PROMO2025_SAVE',
    'Bank Account: 800492019321',
    'Customer Inquiry Ref: #REF-9921',
  ];

  // Interactive Floating Bubble Positions on Canvas
  double _bubbleX = 140.0;
  double _bubbleY = 180.0;
  double _compareX = 40.0;
  double _compareY = 320.0;

  bool _isBubbleExpanded = false;

  void _addCustomPin(String title, String detail, String category, String colorName) {
    setState(() {
      _activePins.insert(0, {
        'title': title,
        'detail': detail,
        'category': category,
        'color': colorName,
      });
    });
  }

  void _removePin(int index) {
    setState(() {
      _activePins.removeAt(index);
    });
  }

  void _addClipboardPin(String text) {
    _addCustomPin('Copied Clip', text, 'Clipboard', 'blue');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Floating Clip Pin created on screen!'),
        backgroundColor: Colors.teal,
        duration: Duration(seconds: 2),
      ),
    );
  }

  Color _getCategoryColor(String colorName) {
    switch (colorName) {
      case 'amber':
        return Colors.amber;
      case 'teal':
        return Colors.teal;
      case 'indigo':
        return Colors.indigo;
      case 'blue':
        return Colors.blue;
      case 'orange':
        return Colors.orange;
      default:
        return Colors.deepPurple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF16152B),
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.widgets, color: Colors.deepPurpleAccent),
            SizedBox(width: 8),
            Text(
              'OmniDock Pro',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _isOverlayActive
                  ? Colors.green.withOpacity(0.2)
                  : Colors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _isOverlayActive ? Colors.green : Colors.red,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _isOverlayActive ? Icons.check_circle : Icons.pause_circle,
                  size: 14,
                  color: _isOverlayActive ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 4),
                Text(
                  _isOverlayActive ? 'DOCK ACTIVE' : 'PAUSED',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: _isOverlayActive ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedTabIndex,
          children: [
            _buildInteractiveCanvasTab(),
            _buildPinStudioTab(),
            _buildClipboardHubTab(),
            _buildSettingsAndPermissionsTab(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTabIndex,
        onTap: (index) => setState(() => _selectedTabIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF16152B),
        selectedItemColor: Colors.deepPurpleAccent,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Live Dock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_to_photos),
            label: 'Pin Studio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_paste_go),
            label: 'Clip Stream',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'Permissions',
          ),
        ],
      ),
    );
  }

  // TAB 1: Live Interactive Phone Canvas
  Widget _buildInteractiveCanvasTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Status
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple.shade900, const Color(0xFF2A1B54)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.deepPurpleAccent.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.touch_app, color: Colors.amber, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Interactive Floating Simulator',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Drag bubbles on simulated phone screen below to test overlays!',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12,
                        ),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Virtual Phone Display Container
          Container(
            height: 440,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF05050D),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey.shade800, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.6),
                  blurRadius: 15,
                  spreadRadius: 2,
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(21),
              child: Stack(
                children: [
                  // Simulated Background App (E.g. Online Store / Reader)
                  Positioned.fill(
                    child: Container(
                      color: const Color(0xFF12121E),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Virtual Top Bar
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                '09:41',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: const [
                                  Icon(Icons.wifi, size: 12, color: Colors.white70),
                                  SizedBox(width: 4),
                                  Icon(Icons.battery_full, size: 12, color: Colors.white70),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.search, color: Colors.grey, size: 16),
                                SizedBox(width: 8),
                                Text(
                                  'Browsing Online Market / Reading...',
                                  style: TextStyle(color: Colors.grey, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Simulated app cards
                          Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: const Row(
                              children: [
                                Icon(Icons.shopping_bag, color: Colors.blue),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Product Offer A: Wireless Headphones\nRegular Price: \$49.99',
                                    style: TextStyle(fontSize: 11, color: Colors.white70),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.teal.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: const Row(
                              children: [
                                Icon(Icons.menu_book, color: Colors.teal),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Lecture Notes Section 4.2\nKey Formula: Velocity = Distance / Time',
                                    style: TextStyle(fontSize: 11, color: Colors.white70),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Edge Dock Bar Simulator (Right edge)
                  if (_isEdgeDockEnabled)
                    Positioned(
                      right: 0,
                      top: 100,
                      child: Container(
                        width: 22,
                        height: 120,
                        decoration: const BoxDecoration(
                          color: Colors.deepPurpleAccent,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            bottomLeft: Radius.circular(12),
                          ),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Icon(Icons.chevron_left, color: Colors.white, size: 16),
                            Icon(Icons.layers, color: Colors.white, size: 14),
                            Icon(Icons.edit_note, color: Colors.white, size: 14),
                          ],
                        ),
                      ),
                    ),

                  // Draggable Price Comparison Card Overlay
                  Positioned(
                    left: _compareX,
                    top: _compareY,
                    child: GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          _compareX += details.delta.dx;
                          _compareY += details.delta.dy;
                        });
                      },
                      child: Container(
                        width: 240,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E30).withOpacity(0.92),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.amber, width: 1.5),
                          boxShadow: const [
                            BoxShadow(color: Colors.black87, blurRadius: 8),
                          ],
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
                                    Icon(Icons.pin_drop, size: 14, color: Colors.amber),
                                    SizedBox(width: 4),
                                    Text(
                                      'Price Comparator Pin',
                                      style: TextStyle(
                                        color: Colors.amber,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: Colors.black87,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Icon(Icons.open_with, size: 12, color: Colors.white),
                                ),
                              ],
                            ),
                            const Divider(color: Colors.white70, height: 8),
                            const Text(
                              'Daraz: \$12.50 vs Lazada: \$10.99',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'Best Deal: Lazada (Save \$1.51)',
                              style: TextStyle(color: Colors.greenAccent, fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Draggable Quick Action Bubble
                  Positioned(
                    left: _bubbleX,
                    top: _bubbleY,
                    child: GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          _bubbleX += details.delta.dx;
                          _bubbleY += details.delta.dy;
                        });
                      },
                      onTap: () {
                        setState(() {
                          _isBubbleExpanded = !_isBubbleExpanded;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: EdgeInsets.all(_isBubbleExpanded ? 10 : 8),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.deepPurpleAccent, Colors.purpleAccent],
                          ),
                          shape: _isBubbleExpanded ? BoxShape.rectangle : BoxShape.circle,
                          borderRadius: _isBubbleExpanded ? BorderRadius.circular(16) : null,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.deepPurple.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: _isBubbleExpanded
                            ? Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.flash_on, color: Colors.amber, size: 16),
                                      SizedBox(width: 4),
                                      Text(
                                        'Omni Quick HUD',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 4,
                                    children: [
                                      _buildMiniHudChip(Icons.copy, 'Clip'),
                                      _buildMiniHudChip(Icons.note_add, 'Note'),
                                      _buildMiniHudChip(Icons.calculate, 'Calc'),
                                      _buildMiniHudChip(Icons.close, 'Close'),
                                    ],
                                  )
                                ],
                              )
                            : const Icon(
                                Icons.widgets,
                                color: Colors.white,
                                size: 26,
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Active Screen Pins Section
          const Text(
            'Active Floating Screen Pins',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _activePins.length,
            itemBuilder: (context, index) {
              final pin = _activePins[index];
              final color = _getCategoryColor(pin['color'] ?? 'purple');

              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A192E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color.withOpacity(0.5)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.push_pin, color: color, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pin['title'] ?? '',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            pin['detail'] ?? '',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                      onPressed: () => _removePin(index),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMiniHudChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 3),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
        ],
      ),
    );
  }

  // TAB 2: Pin Studio
  Widget _buildPinStudioTab() {
    final titleController = TextEditingController();
    final detailController = TextEditingController();
    String selectedCategory = 'Shopping';
    String selectedColor = 'amber';

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating Pin Creator Studio',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Create custom overlay pins that stay visible over shopping apps or study tools.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
            softWrap: true,
          ),
          const SizedBox(height: 16),

          // Presets Quick Add Row
          const Text(
            'Quick Pin Templates',
            style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildTemplateChip(
                  'Price Compare',
                  Icons.compare,
                  Colors.amber,
                  () => _addCustomPin('Bargain Price Pin', 'Daraz: \$15 vs Seller B: \$12', 'Shopping', 'amber'),
                ),
                const SizedBox(width: 8),
                _buildTemplateChip(
                  'Quick Reference',
                  Icons.bookmark_border,
                  Colors.teal,
                  () => _addCustomPin('Study Quick Formula', 'Pythagoras: a² + b² = c²', 'Reference', 'teal'),
                ),
                const SizedBox(width: 8),
                _buildTemplateChip(
                  'Promo Code',
                  Icons.local_offer,
                  Colors.orange,
                  () => _addCustomPin('Promo Voucher', 'Code: SAVE50NOW', 'Voucher', 'orange'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Custom Pin Form
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF16152B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white70),
            ),
            child: StatefulBuilder(
              builder: (context, setFormState) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: titleController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Pin Header Title',
                        labelStyle: TextStyle(color: Colors.grey),
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.title, color: Colors.deepPurpleAccent),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: detailController,
                      maxLines: 3,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Floating Content / Data / Prices',
                        labelStyle: TextStyle(color: Colors.grey),
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.notes, color: Colors.deepPurpleAccent),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Pin Category Color:',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildColorChoice('amber', Colors.amber, selectedColor, (val) {
                          setFormState(() => selectedColor = val);
                        }),
                        _buildColorChoice('teal', Colors.teal, selectedColor, (val) {
                          setFormState(() => selectedColor = val);
                        }),
                        _buildColorChoice('indigo', Colors.indigo, selectedColor, (val) {
                          setFormState(() => selectedColor = val);
                        }),
                        _buildColorChoice('blue', Colors.blue, selectedColor, (val) {
                          setFormState(() => selectedColor = val);
                        }),
                        _buildColorChoice('orange', Colors.orange, selectedColor, (val) {
                          setFormState(() => selectedColor = val);
                        }),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurpleAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.push_pin, color: Colors.white),
                        label: const Text(
                          'Spawn Floating Pin on Screen',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: () {
                          if (titleController.text.isNotEmpty) {
                            _addCustomPin(
                              titleController.text,
                              detailController.text.isEmpty ? 'No extra details' : detailController.text,
                              selectedCategory,
                              selectedColor,
                            );
                            titleController.clear();
                            detailController.clear();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('New Pin created and docked to Overlay!'),
                                backgroundColor: Colors.deepPurpleAccent,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateChip(String label, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorChoice(String colorKey, Color color, String selectedKey, Function(String) onSelect) {
    final isSelected = colorKey == selectedKey;
    return GestureDetector(
      onTap: () => onSelect(colorKey),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
        ),
        child: isSelected ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
      ),
    );
  }

  // TAB 3: Clipboard Stream
  Widget _buildClipboardHubTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Live Clipboard Monitor Stream',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Auto-catches copied text and lets you float it instantly.',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _isClipboardMonitorActive,
                activeColor: Colors.deepPurpleAccent,
                onChanged: (val) {
                  setState(() => _isClipboardMonitorActive = val);
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipboardStream.length,
            itemBuilder: (context, index) {
              final clip = _clipboardStream[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF16152B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white70),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.content_paste, color: Colors.tealAccent, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        clip,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal.shade700,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      ),
                      icon: const Icon(Icons.picture_in_picture, size: 14, color: Colors.white),
                      label: const Text(
                        'Float',
                        style: TextStyle(color: Colors.white, fontSize: 11),
                      ),
                      onPressed: () => _addClipboardPin(clip),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 4: Settings & Permission Switchboard
  Widget _buildSettingsAndPermissionsTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dock Permissions & Controls',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Configure system overlay & notification HUD access for seamless multitasking.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
            softWrap: true,
          ),
          const SizedBox(height: 16),

          // Display Over Apps Switch Card
          _buildPermissionCard(
            title: 'Display Over Other Apps',
            subtitle: 'Allows floating pins and quick HUD to stay visible over shopping & study apps.',
            icon: Icons.layers,
            iconColor: Colors.deepPurpleAccent,
            value: _isOverlayActive,
            onChanged: (val) {
              setState(() => _isOverlayActive = val);
            },
          ),
          const SizedBox(height: 12),

          // Floating Notification HUD Switch
          _buildPermissionCard(
            title: 'Floating Notification Bubble',
            subtitle: 'Presents dynamic status popups when new text is copied or prices are saved.',
            icon: Icons.notifications_active,
            iconColor: Colors.amber,
            value: _isFloatingNotifEnabled,
            onChanged: (val) {
              setState(() => _isFloatingNotifEnabled = val);
            },
          ),
          const SizedBox(height: 12),

          // Edge Dock Panel Toggle
          _buildPermissionCard(
            title: 'Side Edge Dock Drawer',
            subtitle: 'Enables quick side-swipe handle to quickly expand pinboard anywhere.',
            icon: Icons.border_right,
            iconColor: Colors.teal,
            value: _isEdgeDockEnabled,
            onChanged: (val) {
              setState(() => _isEdgeDockEnabled = val);
            },
          ),
          const SizedBox(height: 20),

          // Phone Device Optimization Guide
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1A192E),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Row(
                  children: [
                    Icon(Icons.info, color: Colors.blueAccent, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Brand Setup Guide (Xiaomi/Samsung/Oppo)',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  '1. Open Settings -> Apps -> OmniDock Pro\n'
                  '2. Enable "Display Pop-up Windows while running in background"\n'
                  '3. Turn Off Battery Saver optimization for smooth overlay retention.',
                  style: TextStyle(color: Colors.white70, fontSize: 11, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF16152B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white70),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                  softWrap: true,
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: iconColor,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}