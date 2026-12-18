import 'package:flutter/material.dart';

void main() {
  runApp(const FloatHudApp());
}

class FloatHudApp extends StatelessWidget {
  const FloatHudApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatHUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        primarySwatch: Colors.indigo,
        useMaterial3: true,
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

  // Global App States
  bool _overlayPermissionGranted = true;
  bool _notificationListenerActive = true;
  bool _accessibilityServiceActive = false;
  
  double _dockOpacity = 0.9;
  Color _hudAccentColor = Colors.indigo;
  String _activeNotchStyle = 'Dynamic Island';

  final List<String> _quickNotes = [
    'Wi-Fi Password: Guest2025#Pass',
    'Order ID: #FL-99421',
    'Buy milk, bread, & dark chocolate',
  ];

  final List<String> _clipboardHistory = [
    'https://flutter.dev/docs/release/breaking-changes',
    'Meeting code: 849-204-112',
    'Send payment of \$45.50 to account 98214',
  ];

  final List<String> _decisionOptions = ['Pizza', 'Burger', 'Sushi', 'Salad', 'Tacos'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopAppBar(),
            Expanded(
              child: IndexedStack(
                index: _selectedTabIndex,
                children: [
                  _buildLiveOverlaySimulatorTab(),
                  _buildFloatingToolsSuiteTab(),
                  _buildCustomizerTab(),
                  _buildPermissionsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTabIndex,
        onTap: (index) => setState(() => _selectedTabIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.touch_app),
            label: 'Live HUD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Float Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.color_lens),
            label: 'Customize',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.security),
            label: 'Services',
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: const Color(0xFF1E293B),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.bolt, color: Colors.amber, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'FloatHUD Assistant',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Always-on Multitasking Dynamic Dock',
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _overlayPermissionGranted ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _overlayPermissionGranted ? Colors.green : Colors.red,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 4,
                  backgroundColor: _overlayPermissionGranted ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 6),
                Text(
                  _overlayPermissionGranted ? 'HUD LIVE' : 'OFFLINE',
                  style: TextStyle(
                    color: _overlayPermissionGranted ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 1: LIVE OVERLAY SIMULATOR
  Offset _bubblePosition = const Offset(20, 150);
  bool _isFloatingMenuOpen = false;
  String _activeFloatingWidget = 'none';

  Widget _buildLiveOverlaySimulatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCard(
            title: 'Interactive Screen Simulator',
            subtitle: 'Drag the glowing float bubble around your screen preview. Tap it to expand micro-utilities on the fly!',
            icon: Icons.layers,
            accent: Colors.indigo,
          ),
          const SizedBox(height: 16),
          // Phone Frame Simulation
          Container(
            height: 480,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.indigo.withOpacity(0.5), width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.indigo.withOpacity(0.2),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Stack(
                children: [
                  // Simulated Background (Mock Active App like Social Media / Browser)
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: const Color(0xFF0D1117),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Colors.teal,
                              radius: 16,
                              child: Icon(Icons.person, color: Colors.white, size: 18),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Chatting with Alex...',
                                    style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                                  ),
                                  Text('Active App Screen Simulation', style: TextStyle(color: Colors.grey, fontSize: 10)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF161B22),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Hey! Can you send me that quick account number and calculate our dinner bill split of \$84.00?',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            '💡 With FloatHUD active, you don\'t need to switch apps! Just tap the floating bubble on the right to split the bill or copy quick notes.',
                            style: TextStyle(color: Colors.cyan, fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Simulated Top Dynamic Island HUD Header
                  Positioned(
                    top: 8,
                    left: 60,
                    right: 60,
                    child: Container(
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.indigo.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.bolt, color: _hudAccentColor, size: 14),
                          const SizedBox(width: 6),
                          Text(
                            'FloatHUD: Active',
                            style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 11, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 8),
                          const CircleAvatar(radius: 3, backgroundColor: Colors.green),
                        ],
                      ),
                    ),
                  ),

                  // Active Floating Mini-Window overlay if launched inside simulator
                  if (_activeFloatingWidget != 'none')
                    Positioned(
                      bottom: 40,
                      left: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B).withOpacity(0.95),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.amber, width: 1.5),
                          boxShadow: const [BoxShadow(color: Colors.black87, blurRadius: 10)],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.widgets, color: Colors.amber, size: 18),
                                    const SizedBox(width: 8),
                                    Text(
                                      _getFloatingWidgetTitle(_activeFloatingWidget),
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                  ],
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, color: Colors.grey, size: 18),
                                  onPressed: () => setState(() => _activeFloatingWidget = 'none'),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                            ),
                            const Divider(color: Colors.white70, height: 12),
                            _buildFloatingWidgetBody(_activeFloatingWidget),
                          ],
                        ),
                      ),
                    ),

                  // Floating Menu Expansion Wheel / Palette
                  if (_isFloatingMenuOpen)
                    Positioned(
                      left: (_bubblePosition.dx - 120).clamp(10.0, 200.0),
                      top: (_bubblePosition.dy - 110).clamp(40.0, 320.0),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A).withOpacity(0.95),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.amber, width: 1.5),
                          boxShadow: const [BoxShadow(color: Colors.black87, blurRadius: 12)],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _buildMenuIconButton(
                                  icon: Icons.calculate,
                                  label: 'Split Calc',
                                  color: Colors.blue,
                                  onTap: () {
                                    setState(() {
                                      _activeFloatingWidget = 'calc';
                                      _isFloatingMenuOpen = false;
                                    });
                                  },
                                ),
                                _buildMenuIconButton(
                                  icon: Icons.edit_note,
                                  label: 'Quick Note',
                                  color: Colors.amber,
                                  onTap: () {
                                    setState(() {
                                      _activeFloatingWidget = 'notes';
                                      _isFloatingMenuOpen = false;
                                    });
                                  },
                                ),
                                _buildMenuIconButton(
                                  icon: Icons.content_copy,
                                  label: 'Clip Smart',
                                  color: Colors.purple,
                                  onTap: () {
                                    setState(() {
                                      _activeFloatingWidget = 'clip';
                                      _isFloatingMenuOpen = false;
                                    });
                                  },
                                ),
                                _buildMenuIconButton(
                                  icon: Icons.casino,
                                  label: 'Decision',
                                  color: Colors.teal,
                                  onTap: () {
                                    setState(() {
                                      _activeFloatingWidget = 'decision';
                                      _isFloatingMenuOpen = false;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                  // Draggable Floating HUD Bubble
                  Positioned(
                    left: _bubblePosition.dx,
                    top: _bubblePosition.dy,
                    child: GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          _bubblePosition = Offset(
                            (_bubblePosition.dx + details.delta.dx).clamp(10.0, 280.0),
                            (_bubblePosition.dy + details.delta.dy).clamp(30.0, 400.0),
                          );
                        });
                      },
                      onTap: () {
                        setState(() {
                          _isFloatingMenuOpen = !_isFloatingMenuOpen;
                        });
                      },
                      child: Opacity(
                        opacity: _dockOpacity,
                        child: Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                _hudAccentColor,
                                Colors.amber,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.amber.withOpacity(0.5),
                                blurRadius: 10,
                                spreadRadius: 2,
                              )
                            ],
                          ),
                          child: Icon(
                            _isFloatingMenuOpen ? Icons.close : Icons.bolt,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              '👇 Try dragging the glowing bolt icon above or tap it to open dynamic overlay tools!',
              style: TextStyle(color: Colors.grey, fontSize: 12, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuIconButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            radius: 20,
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  String _getFloatingWidgetTitle(String key) {
    switch (key) {
      case 'calc':
        return 'Instant Bill & Tip Splitter';
      case 'notes':
        return 'Sticky Quick Notes';
      case 'clip':
        return 'Clipboard Smart Cleaner';
      case 'decision':
        return 'Micro Decision Picker';
      default:
        return 'Floating Tool';
    }
  }

  // Floating Mini Widgets Logic Inside Simulator
  double _billAmount = 84.0;
  int _splitPeople = 3;
  double _tipPercentage = 15.0;

  Widget _buildFloatingWidgetBody(String widgetKey) {
    if (widgetKey == 'calc') {
      double tipAmount = (_billAmount * _tipPercentage) / 100;
      double total = _billAmount + tipAmount;
      double perPerson = total / (_splitPeople > 0 ? _splitPeople : 1);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Bill Total: \$${_billAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              Text('${_splitPeople} People', style: const TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Per Person Owes:', style: TextStyle(color: Colors.white, fontSize: 12)),
                Text(
                  '\$${perPerson.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.greenAccent, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Copied \$${perPerson.toStringAsFixed(2)} to clipboard!')),
                    );
                  },
                  icon: const Icon(Icons.copy, size: 14),
                  label: const Text('Copy Share Text', style: TextStyle(fontSize: 11)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
              ),
            ],
          )
        ],
      );
    } else if (widgetKey == 'notes') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.builder(
            shrinkWrap: true,
            itemCount: _quickNotes.length,
            itemBuilder: (context, idx) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: Row(
                  children: [
                    const Icon(Icons.push_pin, color: Colors.amber, size: 14),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        _quickNotes[idx],
                        style: const TextStyle(color: Colors.white70, fontSize: 11),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.content_copy, color: Colors.grey, size: 14),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Copied: "${_quickNotes[idx]}"')),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      );
    } else if (widgetKey == 'clip') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Latest Screen Clipboard Snippet:', style: TextStyle(color: Colors.grey, fontSize: 11)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(6)),
            child: Text(
              _clipboardHistory.first,
              style: const TextStyle(color: Colors.tealAccent, fontSize: 11),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            children: [
              Chip(
                label: const Text('Extract URL', style: TextStyle(fontSize: 10)),
                backgroundColor: Colors.indigo.withOpacity(0.3),
                padding: EdgeInsets.zero,
              ),
              Chip(
                label: const Text('Strip Spaces', style: TextStyle(fontSize: 10)),
                backgroundColor: Colors.indigo.withOpacity(0.3),
                padding: EdgeInsets.zero,
              ),
            ],
          )
        ],
      );
    } else {
      // Decision Picker
      String chosen = _decisionOptions[0];
      return StatefulBuilder(
        builder: (context, setWidgetState) {
          return Column(
            children: [
              Text(
                'Random Decision Pick:',
                style: const TextStyle(color: Colors.grey, fontSize: 11),
              ),
              const SizedBox(height: 6),
              Text(
                chosen,
                style: const TextStyle(color: Colors.amber, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () {
                  setWidgetState(() {
                    _decisionOptions.shuffle();
                    chosen = _decisionOptions.first;
                  });
                },
                icon: const Icon(Icons.refresh, size: 14),
                label: const Text('Spin Choice', style: TextStyle(fontSize: 11)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
              )
            ],
          );
        },
      );
    }
  }

  // TAB 2: FLOATING TOOLS SUITE
  final TextEditingController _noteInputController = TextEditingController();
  final TextEditingController _decisionInputController = TextEditingController();

  Widget _buildFloatingToolsSuiteTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCard(
            title: 'Always-Available Floating Utilities',
            subtitle: 'Configure your active context toolkits. These micro-apps stay ready in your overlay bubble standard background task.',
            icon: Icons.widgets,
            accent: Colors.amber,
          ),
          const SizedBox(height: 20),

          // Utility 1: Quick Floating Pin Notes
          _buildSectionHeader('1. Quick Sticky Pin Notes', Icons.edit_note),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _noteInputController,
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                        decoration: const InputDecoration(
                          hintText: 'Type a micro note to pin on overlay...',
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 12),
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        if (_noteInputController.text.trim().isNotEmpty) {
                          setState(() {
                            _quickNotes.add(_noteInputController.text.trim());
                            _noteInputController.clear();
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black),
                      child: const Text('Add Pin'),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _quickNotes.length,
                  separatorBuilder: (_, __) => const Divider(color: Colors.white70),
                  itemBuilder: (context, index) {
                    return ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.push_pin, color: Colors.amber, size: 18),
                      title: Text(
                        _quickNotes[index],
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.grey, size: 18),
                        onPressed: () {
                          setState(() {
                            _quickNotes.removeAt(index);
                          });
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Utility 2: Smart Clipboard Cleaner
          _buildSectionHeader('2. Smart Clipboard Assistant', Icons.content_copy),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Recent Clipboard History',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Column(
                  children: _clipboardHistory.map((item) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white70),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.link, color: Colors.cyan, size: 16),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.copy, color: Colors.amber, size: 16),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Copied to system clipboard!')),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Utility 3: Micro Decision Picker
          _buildSectionHeader('3. Micro Decision Wheel', Icons.casino),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _decisionInputController,
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                        decoration: const InputDecoration(
                          hintText: 'Add decision option (e.g. Tacos)...',
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 12),
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        if (_decisionInputController.text.trim().isNotEmpty) {
                          setState(() {
                            _decisionOptions.add(_decisionInputController.text.trim());
                            _decisionInputController.clear();
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                      child: const Text('Add Option'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _decisionOptions.map((opt) {
                    return Chip(
                      label: Text(opt, style: const TextStyle(color: Colors.white, fontSize: 12)),
                      backgroundColor: Colors.indigo.withOpacity(0.4),
                      deleteIcon: const Icon(Icons.close, size: 14, color: Colors.grey),
                      onDeleted: () {
                        if (_decisionOptions.length > 1) {
                          setState(() {
                            _decisionOptions.remove(opt);
                          });
                        }
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: CUSTOMIZER
  Widget _buildCustomizerTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCard(
            title: 'Floating HUD Visual Designer',
            subtitle: 'Personalize the floating bubble color, dynamic notch style, transparency level, and screen edge snapping.',
            icon: Icons.color_lens,
            accent: Colors.purple,
          ),
          const SizedBox(height: 20),

          // Dock Opacity
          _buildSectionHeader('Dock Opacity & Visibility', Icons.opacity),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Bubble Opacity Level', style: TextStyle(color: Colors.white, fontSize: 13)),
                    Text(
                      '${(_dockOpacity * 100).round()}%',
                      style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Slider(
                  value: _dockOpacity,
                  min: 0.3,
                  max: 1.0,
                  activeColor: Colors.amber,
                  inactiveColor: Colors.grey.shade800,
                  onChanged: (val) => setState(() => _dockOpacity = val),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Accent Theme Color Picker
          _buildSectionHeader('HUD Accent Color Palette', Icons.palette),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildColorThemeDot(Colors.indigo),
                _buildColorThemeDot(Colors.purple),
                _buildColorThemeDot(Colors.teal),
                _buildColorThemeDot(Colors.deepOrange),
                _buildColorThemeDot(Colors.cyan),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Notch HUD Style Picker
          _buildSectionHeader('Dynamic Top Bar Style', Icons.phone_android),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: ['Dynamic Island', 'Minimal Pill', 'Full Width Floating Bar', 'Hidden Notch'].map((style) {
                bool isSelected = _activeNotchStyle == style;
                return RadioListTile<String>(
                  title: Text(style, style: const TextStyle(color: Colors.white, fontSize: 13)),
                  value: style,
                  groupValue: _activeNotchStyle,
                  activeColor: Colors.amber,
                  dense: true,
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _activeNotchStyle = val);
                    }
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorThemeDot(Color color) {
    bool isSelected = _hudAccentColor == color;
    return GestureDetector(
      onTap: () => setState(() => _hudAccentColor = color),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Colors.amber, width: 3) : null,
          boxShadow: [
            if (isSelected) BoxShadow(color: color.withOpacity(0.6), blurRadius: 10)
          ],
        ),
        child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 20) : null,
      ),
    );
  }

  // TAB 4: PERMISSIONS & SERVICE MANAGER
  Widget _buildPermissionsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCard(
            title: 'System Overlay & Services',
            subtitle: 'FloatHUD requires overlay access to stay visible over your daily social, browser, & messaging apps.',
            icon: Icons.security,
            accent: Colors.teal,
          ),
          const SizedBox(height: 20),

          _buildSectionHeader('Required System Permissions', Icons.verified_user),

          _buildPermissionToggleTile(
            title: 'Display Over Other Apps',
            subtitle: 'Allows the floating smart bubble to hover over active phone apps.',
            icon: Icons.layers,
            value: _overlayPermissionGranted,
            onChanged: (val) => setState(() => _overlayPermissionGranted = val),
          ),
          const SizedBox(height: 12),

          _buildPermissionToggleTile(
            title: 'Smart Notification Assistant Listener',
            subtitle: 'Enables micro dynamic alerts & quick reply chips inside the floating HUD.',
            icon: Icons.notifications,
            value: _notificationListenerActive,
            onChanged: (val) => setState(() => _notificationListenerActive = val),
          ),
          const SizedBox(height: 12),

          _buildPermissionToggleTile(
            title: 'Accessibility Context Service',
            subtitle: 'Detects copied text and web links automatically to offer fast context tools.',
            icon: Icons.touch_app,
            value: _accessibilityServiceActive,
            onChanged: (val) => setState(() => _accessibilityServiceActive = val),
          ),

          const SizedBox(height: 24),

          // Battery Optimization Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.bolt, color: Colors.amber, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Battery Saver Friendly',
                        style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'FloatHUD is optimized to use less than 0.5% battery per day in background listener mode.',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionToggleTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: value ? Colors.teal.withOpacity(0.2) : Colors.grey.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: value ? Colors.teal : Colors.grey, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: Colors.amber,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber, size: 18),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accent,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [accent.withOpacity(0.3), const Color(0xFF1E293B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: accent.withOpacity(0.2),
            radius: 24,
            child: Icon(icon, color: accent, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}