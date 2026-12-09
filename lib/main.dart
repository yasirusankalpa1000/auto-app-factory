import 'package:flutter/material.dart';

void main() {
  runApp(const FloatDeckApp());
}

class FloatDeckApp extends StatelessWidget {
  const FloatDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class ClipItem {
  final String id;
  final String content;
  final String category; // Link, Number, Address, Code, Note
  final DateTime timestamp;

  ClipItem({
    required this.id,
    required this.content,
    required this.category,
    required this.timestamp,
  });
}

class QuickTemplate {
  final String id;
  final String title;
  final String templateText;
  final String category;

  QuickTemplate({
    required this.id,
    required this.title,
    required this.templateText,
    required this.category,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedIndex = 0;
  bool _overlayServiceActive = true;
  bool _drawPermissionGranted = true;
  bool _notificationListenerActive = true;
  String _activeDockMode = 'Floating Bubble'; // Floating Bubble, Edge Bar, Dynamic Dock

  Offset _bubblePosition = const Offset(120, 180);
  bool _isBubbleExpanded = false;

  // Shopping Mini Calculator State
  double _originalPrice = 49.99;
  double _discountPercent = 20;
  int _splitCount = 2;

  // Clip Storage
  final List<ClipItem> _clips = [
    ClipItem(
      id: '1',
      content: 'https://store.example.com/item?id=88392&ref=social_share_tracker_xyz88',
      category: 'Link',
      timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
    ),
    ClipItem(
      id: '2',
      content: '+1 (555) 234-8901 - Delivery Driver',
      category: 'Number',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    ClipItem(
      id: '3',
      content: 'Gate 4, Blue Building, Apt 3B, 5th Avenue, Metro City',
      category: 'Address',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    ClipItem(
      id: '4',
      content: 'CONFIRMATION CODE: 948201',
      category: 'Code',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    ),
  ];

  // Quick Reply Templates
  final List<QuickTemplate> _templates = [
    QuickTemplate(
      id: 't1',
      title: 'Delivery Drop-off Note',
      templateText: 'Please leave the parcel at the front door/gate. Call me at arrival. Thank you!',
      category: 'Delivery',
    ),
    QuickTemplate(
      id: 't2',
      title: 'Item Availability Query',
      templateText: 'Hi! Is this item still available? Can you confirm the final price with shipping?',
      category: 'Shopping',
    ),
    QuickTemplate(
      id: 't3',
      title: 'Payment Confirmation Sent',
      templateText: 'Payment completed successfully! Attached is the reference receipt code.',
      category: 'Banking',
    ),
    QuickTemplate(
      id: 't4',
      title: 'Location & Landmark',
      templateText: 'My address: Apt 3B, Near Central Park West Gate. Call when nearby.',
      category: 'Navigation',
    ),
  ];

  final TextEditingController _clipInputController = TextEditingController();
  final TextEditingController _templateTitleController = TextEditingController();
  final TextEditingController _templateTextController = TextEditingController();

  void _addNewClip(String text, String category) {
    if (text.trim().isEmpty) return;
    setState(() {
      _clips.insert(
        0,
        ClipItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: text.trim(),
          category: category,
          timestamp: DateTime.now(),
        ),
      );
      _clipInputController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Snippet added to Floating Clip Vault!')),
    );
  }

  void _addNewTemplate(String title, String body, String category) {
    if (title.trim().isEmpty || body.trim().isEmpty) return;
    setState(() {
      _templates.insert(
        0,
        QuickTemplate(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title.trim(),
          templateText: body.trim(),
          category: category,
        ),
      );
      _templateTitleController.clear();
      _templateTextController.clear();
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quick Reply Template Created!')),
    );
  }

  String _cleanUrl(String original) {
    if (original.contains('?')) {
      return original.split('?')[0];
    }
    return original;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.indigo.withAlpha(50),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.layers, color: Colors.indigoAccent),
            ),
            const SizedBox(width: 12),
            const Flexible(
              child: Text(
                'FloatDeck HUD',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _overlayServiceActive ? Icons.notifications_active : Icons.notifications_off,
              color: _overlayServiceActive ? Colors.green : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _overlayServiceActive = !_overlayServiceActive;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _overlayServiceActive ? 'Floating Overlay Assistant Activated!' : 'Overlay Assistant Paused',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            _buildHudControlTab(),
            _buildClipVaultTab(),
            _buildQuickReplyTab(),
            _buildMiniToolsTab(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: const Color(0xFF1E293B),
        indicatorColor: Colors.indigo.withAlpha(100),
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard, color: Colors.indigoAccent),
            label: 'HUD Control',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_paste_outlined),
            selectedIcon: Icon(Icons.content_paste, color: Colors.indigoAccent),
            label: 'Clip Vault',
          ),
          NavigationDestination(
            icon: Icon(Icons.bolt_outlined),
            selectedIcon: Icon(Icons.bolt, color: Colors.indigoAccent),
            label: 'Quick Replies',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets, color: Colors.indigoAccent),
            label: 'Mini Tools',
          ),
        ],
      ),
    );
  }

  // --- TAB 1: HUD CONTROL & LIVE OVERLAY SIMULATOR ---
  Widget _buildHudControlTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Service Status Card
          Card(
            color: _overlayServiceActive ? const Color(0xFF1E293B) : const Color(0xFF27272A),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: _overlayServiceActive ? Colors.green.withAlpha(40) : Colors.grey.withAlpha(40),
                        child: Icon(
                          _overlayServiceActive ? Icons.check_circle : Icons.pause_circle,
                          color: _overlayServiceActive ? Colors.green : Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _overlayServiceActive ? 'Floating Assistant Active' : 'Assistant Suspended',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            Text(
                              _overlayServiceActive
                                  ? 'Displaying dynamic bubble over open apps'
                                  : 'Tap toggle in top right to enable HUD',
                              style: const TextStyle(color: Colors.grey, fontSize: 12),
                              softWrap: true,
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _overlayServiceActive,
                        activeColor: Colors.indigoAccent,
                        onChanged: (val) {
                          setState(() {
                            _overlayServiceActive = val;
                          });
                        },
                      ),
                    ],
                  ),
                  const Divider(height: 24, color: Colors.white70),
                  // Permissions Status row
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilterChip(
                        selected: _drawPermissionGranted,
                        label: Text(_drawPermissionGranted ? 'Display Over Apps: Allowed' : 'Display Over Apps: Needed'),
                        avatar: Icon(
                          _drawPermissionGranted ? Icons.security : Icons.warning,
                          size: 16,
                          color: _drawPermissionGranted ? Colors.green : Colors.amber,
                        ),
                        onSelected: (val) {
                          setState(() {
                            _drawPermissionGranted = val;
                          });
                        },
                      ),
                      FilterChip(
                        selected: _notificationListenerActive,
                        label: Text(_notificationListenerActive ? 'Notification Helper: Active' : 'Notification Helper: Off'),
                        avatar: Icon(
                          _notificationListenerActive ? Icons.notifications : Icons.notifications_off,
                          size: 16,
                          color: _notificationListenerActive ? Colors.green : Colors.grey,
                        ),
                        onSelected: (val) {
                          setState(() {
                            _notificationListenerActive = val;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            'HUD Mode & Appearance',
            style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Dock Mode Chooser
          Row(
            children: ['Floating Bubble', 'Edge Bar', 'Dynamic Dock'].map((mode) {
              final isSelected = _activeDockMode == mode;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(mode),
                    ),
                    selected: isSelected,
                    selectedColor: Colors.indigo,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _activeDockMode = mode;
                        });
                      }
                    },
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),

          const Text(
            'Live Screen Overlay Sandbox',
            style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Test dragging and expanding your floating helper as it appears over other apps:',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),

          // Interactive Drag Sandbox Frame
          Container(
            height: 280,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.indigo.withAlpha(100), width: 2),
            ),
            child: Stack(
              children: [
                // Simulated Background App content
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(height: 16, width: 140, color: Colors.grey),
                          const SizedBox(height: 12),
                          Container(height: 12, width: double.infinity, color: Colors.grey),
                          const SizedBox(height: 8),
                          Container(height: 12, width: 200, color: Colors.grey),
                          const SizedBox(height: 20),
                          Container(height: 80, width: double.infinity, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                ),

                // Interactive Draggable Floating Bubble Simulator
                if (_overlayServiceActive)
                  Positioned(
                    left: _bubblePosition.dx,
                    top: _bubblePosition.dy,
                    child: GestureDetectingWidget(
                      onPanUpdate: (details) {
                        setState(() {
                          double newX = _bubblePosition.dx + details.delta.dx;
                          double newY = _bubblePosition.dy + details.delta.dy;
                          // Constrain inside frame bounds
                          newX = newX.clamp(10.0, 240.0);
                          newY = newY.clamp(10.0, 200.0);
                          _bubblePosition = Offset(newX, newY);
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: _isBubbleExpanded ? 200 : 56,
                        height: _isBubbleExpanded ? 160 : 56,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.indigo.shade700,
                          borderRadius: BorderRadius.circular(_isBubbleExpanded ? 16 : 28),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.indigo.withAlpha(120),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: _isBubbleExpanded
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Flexible(
                                        child: Text(
                                          'FloatDeck Actions',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                            color: Colors.white,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _isBubbleExpanded = false;
                                          });
                                        },
                                        child: const Icon(Icons.close, size: 16, color: Colors.white),
                                      ),
                                    ],
                                  ),
                                  const Divider(color: Colors.white70, height: 12),
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    children: [
                                      ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.indigo.shade900,
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                          minimumSize: Size.zero,
                                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        icon: const Icon(Icons.content_paste, size: 12, color: Colors.white),
                                        label: const Text('Clip Stack', style: TextStyle(fontSize: 10, color: Colors.white)),
                                        onPressed: () {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('Floating Clip Stack Triggered!')),
                                          );
                                        },
                                      ),
                                      ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.indigo.shade900,
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                          minimumSize: Size.zero,
                                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        icon: const Icon(Icons.calculate, size: 12, color: Colors.white),
                                        label: const Text('Shopping Calc', style: TextStyle(fontSize: 10, color: Colors.white)),
                                        onPressed: () {
                                          setState(() {
                                            _selectedIndex = 3; // Switch to mini tools
                                          });
                                        },
                                      ),
                                      ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.indigo.shade900,
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                          minimumSize: Size.zero,
                                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        icon: const Icon(Icons.note_add, size: 12, color: Colors.white),
                                        label: const Text('Quick Note', style: TextStyle(fontSize: 10, color: Colors.white)),
                                        onPressed: () {
                                          _addNewClip('Quick overlay note created on screen', 'Note');
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            : GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isBubbleExpanded = true;
                                  });
                                },
                                child: const Center(
                                  child: Icon(Icons.touch_app, color: Colors.white, size: 28),
                                ),
                              ),
                      ),
                    ),
                  ),

                Positioned(
                  bottom: 8,
                  left: 12,
                  right: 12,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Virtual Phone Screen',
                        style: TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                      Text(
                        'Mode: $_activeDockMode',
                        style: const TextStyle(color: Colors.indigoAccent, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Dynamic Quick Actions List
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Smart Floating Shortcuts Enabled',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 12),
                  _buildShortcutRow(Icons.cleaning_services, 'URL Tracking Cleaner', 'Auto-strips referral tags from copied web links'),
                  const SizedBox(height: 8),
                  _buildShortcutRow(Icons.phone_forwarded, 'Phone Number Formatter', 'Formats numbers for instant chat app messaging'),
                  const SizedBox(height: 8),
                  _buildShortcutRow(Icons.local_offer, 'Discount Calculator Overlay', 'Floating discount helper while browsing online stores'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShortcutRow(IconData icon, String title, String subtitle) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.indigo.withAlpha(40),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.indigoAccent, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 11), softWrap: true),
            ],
          ),
        ),
      ],
    );
  }

  // --- TAB 2: SMART CLIPBOARD VAULT & WORKBENCH ---
  Widget _buildClipVaultTab() {
    return Column(
      children: [
        // Top Add Clip Bar
        Container(
          padding: const EdgeInsets.all(16),
          color: const Color(0xFF1E293B),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Quick Snippet / Note', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _clipInputController,
                      decoration: const InputDecoration(
                        hintText: 'Type address, link, code or note...',
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                    onPressed: () {
                      _addNewClip(_clipInputController.text, 'Note');
                    },
                    child: const Icon(Icons.send, color: Colors.white, size: 18),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Clips List
        Expanded(
          child: _clips.isEmpty
              ? const Center(child: Text('No saved clips in vault yet.', style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _clips.length,
                  itemBuilder: (context, index) {
                    final clip = _clips[index];
                    final bool isUrl = clip.content.startsWith('http://') || clip.content.startsWith('https://');

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Chip(
                                  labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                                  visualDensity: VisualDensity.compact,
                                  backgroundColor: Colors.indigo.withAlpha(50),
                                  label: Text(
                                    clip.category,
                                    style: const TextStyle(fontSize: 10, color: Colors.indigoAccent, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Text(
                                  '${clip.timestamp.hour.toString().padLeft(2, '0')}:${clip.timestamp.minute.toString().padLeft(2, '0')}',
                                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              clip.content,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                              softWrap: true,
                            ),
                            const SizedBox(height: 12),
                            // Action Buttons
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  ),
                                  icon: const Icon(Icons.copy, size: 14),
                                  label: const Text('Copy', style: TextStyle(fontSize: 12)),
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Copied to clipboard!')),
                                    );
                                  },
                                ),
                                if (isUrl)
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.teal.shade800,
                                      visualDensity: VisualDensity.compact,
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    ),
                                    icon: const Icon(Icons.cleaning_services, size: 14, color: Colors.white),
                                    label: const Text('Strip Tracker Tags', style: TextStyle(fontSize: 12, color: Colors.white)),
                                    onPressed: () {
                                      final cleaned = _cleanUrl(clip.content);
                                      setState(() {
                                        _clips[index] = ClipItem(
                                          id: clip.id,
                                          content: cleaned,
                                          category: clip.category,
                                          timestamp: clip.timestamp,
                                        );
                                      });
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('URL cleaned & stripped!')),
                                      );
                                    },
                                  ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline, size: 18, color: Colors.grey),
                                  onPressed: () {
                                    setState(() {
                                      _clips.removeAt(index);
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
        ),
      ],
    );
  }

  // --- TAB 3: QUICK REPLY TEMPLATE STUDIO ---
  Widget _buildQuickReplyTab() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: const Color(0xFF1E293B),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Quick Reply Presets', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('1-Tap copyable responses for delivery & chat', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                icon: const Icon(Icons.add, size: 16, color: Colors.white),
                label: const Text('Create', style: TextStyle(color: Colors.white)),
                onPressed: () => _showAddTemplateDialog(),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _templates.length,
            itemBuilder: (context, index) {
              final item = _templates[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              item.title,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Chip(
                            labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                            visualDensity: VisualDensity.compact,
                            label: Text(item.category, style: const TextStyle(fontSize: 10)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.templateText,
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                        softWrap: true,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(visualDensity: VisualDensity.compact),
                            icon: const Icon(Icons.copy, size: 14),
                            label: const Text('Copy Template'),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Copied "${item.title}" to clipboard!')),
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
    );
  }

  void _showAddTemplateDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('New Quick Reply Preset'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _templateTitleController,
                  decoration: const InputDecoration(
                    labelText: 'Title (e.g. Delivery Gate Code)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _templateTextController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Template Body Text',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
              onPressed: () {
                _addNewTemplate(
                  _templateTitleController.text,
                  _templateTextController.text,
                  'Custom',
                );
              },
              child: const Text('Save Preset', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // --- TAB 4: MINI TOOLS (DISCOUNT & SPLIT CALCULATOR) ---
  Widget _buildMiniToolsTab() {
    final double discountAmount = _originalPrice * (_discountPercent / 100);
    final double finalPrice = _originalPrice - discountAmount;
    final double perPersonPrice = finalPrice / (_splitCount > 0 ? _splitCount : 1);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: const Color(0xFF1E293B),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.amber.withAlpha(40),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.shopping_bag, color: Colors.amber),
                      ),
                      const SizedBox(width: 12),
                      const Flexible(
                        child: Text(
                          'Shopping Discount & Bill Split Overlay',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Original Price Slider / Input
                  Text('Original Item Price: \$${_originalPrice.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                  Slider(
                    value: _originalPrice,
                    min: 1.0,
                    max: 500.0,
                    divisions: 499,
                    activeColor: Colors.indigoAccent,
                    onChanged: (val) {
                      setState(() {
                        _originalPrice = val;
                      });
                    },
                  ),

                  // Discount Percentage Slider
                  Text('Discount: ${_discountPercent.toInt()}%', style: const TextStyle(fontWeight: FontWeight.w600)),
                  Slider(
                    value: _discountPercent,
                    min: 0.0,
                    max: 90.0,
                    divisions: 18,
                    activeColor: Colors.tealAccent,
                    onChanged: (val) {
                      setState(() {
                        _discountPercent = val;
                      });
                    },
                  ),

                  // Split Count
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Split Between: $_splitCount people', style: const TextStyle(fontWeight: FontWeight.w600)),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () {
                              if (_splitCount > 1) {
                                setState(() {
                                  _splitCount--;
                                });
                              }
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () {
                              setState(() {
                                _splitCount++;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),

                  const Divider(height: 24, color: Colors.white70),

                  // Calculated Result Summary Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade900.withAlpha(150),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.indigoAccent.withAlpha(80)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('You Save:', style: TextStyle(color: Colors.grey)),
                            Text('\$${discountAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Final Total Price:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            Text('\$${finalPrice.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Each Person Pays:', style: TextStyle(color: Colors.grey)),
                            Text('\$${perPersonPrice.toStringAsFixed(2)}', style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Floating Text Utilities Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Quick Text Formatter', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 8),
                  const Text('1-Tap text formatting shortcuts:', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.text_fields, size: 14),
                        label: const Text('UPPERCASE All'),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Formatted clipboard to UPPERCASE')),
                          );
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.cleaning_services, size: 14),
                        label: const Text('Remove Extra Spaces'),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Extra spaces removed!')),
                          );
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.format_list_bulleted, size: 14),
                        label: const Text('Add Bullet Points'),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Converted snippet into bullet list!')),
                          );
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
}

// Wrapper for gesture detection in sandbox
class GestureDetectingWidget extends StatelessWidget {
  final Widget child;
  final Function(DragUpdateDetails) onPanUpdate;

  const GestureDetectingWidget({
    super.key,
    required this.child,
    required this.onPanUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: onPanUpdate,
      child: child,
    );
  }
}