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
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
          primary: Colors.indigoAccent,
          secondary: Colors.tealAccent,
          surface: const Color(0xFF181925),
        ),
        scaffoldBackgroundColor: const Color(0xFF0F1017),
        cardTheme: CardThemeData(
          color: const Color(0xFF1F2130),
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

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;
  bool _isOverlayServiceActive = true;
  String _activeDockPreset = 'Social Seller & Shop';

  final List<Map<String, dynamic>> _snippets = [
    {
      'title': 'Banking Transfer Info',
      'category': 'Bank & Pay',
      'text': 'Account: 9874-2049-1102 | Bank: Commercial Hub | Name: Alex Turner',
      'pinned': true,
      'copies': 142,
    },
    {
      'title': 'Instant Order Confirmation',
      'category': 'Chat Replies',
      'text': 'Hi {name}! Your order #{order_id} is confirmed. Total: \$45.00. Delivery in 2 days!',
      'pinned': true,
      'copies': 98,
    },
    {
      'title': 'Delivery Address Snippet',
      'category': 'Addresses',
      'text': 'Building 4B, Metro Tech Park, Silicon Avenue, Block 7, Sector 12',
      'pinned': false,
      'copies': 34,
    },
    {
      'title': 'Product Inquiry Quick Reply',
      'category': 'Chat Replies',
      'text': 'Thanks for reaching out! Yes, this item is in stock with 1-year warranty.',
      'pinned': false,
      'copies': 67,
    },
  ];

  void _toggleOverlayService(bool val) {
    setState(() {
      _isOverlayServiceActive = val;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          val ? 'Floating Overlay Dock Activated!' : 'Overlay Dock Paused.',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: val ? Colors.green : Colors.orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showAddSnippetDialog() {
    final titleController = TextEditingController();
    final textController = TextEditingController();
    String category = 'Chat Replies';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1F2130),
          title: const Text(
            'New Floating Quick Snippet',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Snippet Title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: textController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Content / Response Text',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Chat Replies', 'Bank & Pay', 'Addresses', 'Links', 'Notes']
                      .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setDialogState(() => category = val);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const TextStyle(color: Colors.grey) != null
                  ? const Text('Cancel', style: TextStyle(color: Colors.grey))
                  : const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent),
              onPressed: () {
                if (titleController.text.isNotEmpty && textController.text.isNotEmpty) {
                  setState(() {
                    _snippets.insert(0, {
                      'title': titleController.text,
                      'category': category,
                      'text': textController.text,
                      'pinned': false,
                      'copies': 0,
                    });
                  });
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Snippet added to Floating Dock!')),
                  );
                }
              },
              child: const Text('Save Snippet', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF141520),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start != null ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: [
            Row(
              children: const [
                Icon(Icons.bubble_chart, color: Colors.indigoAccent, size: 24),
                SizedBox(width: 8),
                Text(
                  'ContextPulse',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
            const Text(
              'Floating Dock & Context Overlay Engine',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              const Text(
                'Overlay',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              Switch(
                value: _isOverlayServiceActive,
                activeColor: Colors.indigoAccent,
                onChanged: _toggleOverlayService,
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildFloatingDockSimulatorTab(),
            _buildClipboardVaultTab(),
            _buildPresetDocksTab(),
            _buildPermissionsSettingsTab(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (idx) => setState(() => _currentIndex = idx),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF141520),
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.touch_app),
            label: 'Floating Simulator',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: 'Snippet Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_customize),
            label: 'Preset Docks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.security),
            label: 'Permissions',
          ),
        ],
      ),
    );
  }

  // --- TAB 1: FLOATING DOCK SIMULATOR ---
  Widget _buildFloatingDockSimulatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Card
          Card(
            color: const Color(0xFF23263B),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _isOverlayServiceActive
                          ? Colors.indigoAccent.withOpacity(0.2)
                          : Colors.orange.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isOverlayServiceActive ? Icons.widgets : Icons.pause_circle_filled,
                      color: _isOverlayServiceActive ? Colors.indigoAccent : Colors.orange,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isOverlayServiceActive
                              ? 'Floating Dock is Active'
                              : 'Floating Dock Paused',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Active Profile: $_activeDockPreset',
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Interactive Overlay Phone Sandbox Simulator
          const Text(
            'Live Screen Overlay Preview',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Test how your floating overlay bubble floats over other apps (e.g., Social Chat, E-Commerce). Tap the bubble below to expand quick actions!',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 14),

          const InteractiveOverlaySandbox(),
          const SizedBox(height: 20),

          // Quick Widget Launcher Cards
          const Text(
            'Active Floating Tools',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildToolChip(
                icon: Icons.note_alt,
                title: 'Floating Scratchpad',
                desc: 'Quick sticky notes over apps',
                color: Colors.purpleAccent,
              ),
              _buildToolChip(
                icon: Icons.calculate,
                title: 'Quick Price Calc',
                desc: 'Floating micro calculator',
                color: Colors.tealAccent,
              ),
              _buildToolChip(
                icon: Icons.auto_awesome,
                title: 'Smart OCR Snipper',
                desc: 'Extract text from screen',
                color: Colors.amberAccent,
              ),
              _buildToolChip(
                icon: Icons.record_voice_over,
                title: 'Audio Note Bubble',
                desc: '1-Tap floating voice recorder',
                color: Colors.pinkAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToolChip({
    required IconData icon,
    required String title,
    required String desc,
    required Color color,
  }) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width / 2) - 22,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 22),
                  const Spacer(),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                desc,
                style: const TextStyle(color: Colors.grey, fontSize: 11),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- TAB 2: CLIPBOARD & SNIPPETS VAULT ---
  Widget _buildClipboardVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Smart Snippet Vault',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Auto-synced to your floating overlay menu',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: _showAddSnippetDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
                icon: const Icon(Icons.add, size: 18, color: Colors.white),
                label: const Text('Add Snippet', style: TextStyle(color: Colors.white, fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Category Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildCategoryFilterChip('All Items', true),
                _buildCategoryFilterChip('Chat Replies', false),
                _buildCategoryFilterChip('Bank & Pay', false),
                _buildCategoryFilterChip('Addresses', false),
                _buildCategoryFilterChip('Notes', false),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Snippet List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _snippets.length,
            itemBuilder: (context, index) {
              final snippet = _snippets[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.indigoAccent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              snippet['category'] as String,
                              style: const TextStyle(
                                color: Colors.indigoAccent,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: Icon(
                              snippet['pinned'] ? Icons.push_pin : Icons.push_pin_outlined,
                              color: snippet['pinned'] ? Colors.amberAccent : Colors.grey,
                              size: 18,
                            ),
                            onPressed: () {
                              setState(() {
                                snippet['pinned'] = !(snippet['pinned'] as bool);
                              });
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.grey, size: 18),
                            onPressed: () {
                              setState(() {
                                _snippets.removeAt(index);
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        snippet['title'] as String,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.all(10),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.white70),
                        ),
                        child: Text(
                          snippet['text'] as String,
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            'Used ${snippet['copies']} times',
                            style: const TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                          const Spacer(),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            ),
                            icon: const Icon(Icons.copy, size: 14, color: Colors.white),
                            label: const Text('Copy to Floating Toast', style: TextStyle(color: Colors.white, fontSize: 11)),
                            onPressed: () {
                              setState(() {
                                snippet['copies'] = (snippet['copies'] as int) + 1;
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Copied: "${snippet['title']}" to Floating Stack!'),
                                  backgroundColor: Colors.teal,
                                  duration: const Duration(seconds: 2),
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
        ],
      ),
    );
  }

  Widget _buildCategoryFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        selectedColor: Colors.indigoAccent,
        backgroundColor: const Color(0xFF1F2130),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontSize: 12,
        ),
        onSelected: (val) {},
      ),
    );
  }

  // --- TAB 3: PRESET DOCKS ---
  Widget _buildPresetDocksTab() {
    final List<Map<String, dynamic>> presets = [
      {
        'title': 'Social Seller & Shop',
        'icon': Icons.shopping_bag,
        'color': Colors.indigoAccent,
        'desc': 'Instant response templates, bank info snippets, quick price calculator, order tracking shortcuts.',
        'tools': ['Bank Info Vault', 'Instant Price Calc', 'Order Reply Snippets', 'OCR Bill Reader'],
      },
      {
        'title': 'Student & Research',
        'icon': Icons.school,
        'color': Colors.purpleAccent,
        'desc': 'Floating sticky notes, citation generator, audio lecture recorder bubble, quick wiki lookup.',
        'tools': ['Sticky Notes', 'Voice Recorder', 'PDF Quote Extractor', 'Quick Wiki Search'],
      },
      {
        'title': 'Content Creator & Gamer',
        'icon': Icons.videogame_asset,
        'color': Colors.tealAccent,
        'desc': 'Hashtag vault, floating script reminder overlay, instant counter tool, bio link copy dock.',
        'tools': ['Hashtag Vault', 'Floating Script', 'FPS/Ping Monitor', 'Quick Bio Links'],
      },
      {
        'title': 'Daily Multitasker',
        'icon': Icons.apps,
        'color': Colors.amberAccent,
        'desc': 'Unit converter overlay, smart clipboard stack, instant floating browser popup, quick app switcher.',
        'tools': ['Smart Clipboard', 'Unit Converter', 'Quick Browser', 'Mini App Launcher'],
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Preset Context Docks',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Switch overlay profiles depending on your current daily workflow',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: presets.length,
            itemBuilder: (context, idx) {
              final preset = presets[idx];
              final isCurrent = _activeDockPreset == preset['title'];

              return Card(
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: isCurrent
                      ? BorderSide(color: preset['color'] as Color, width: 2)
                      : BorderSide.none,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(preset['icon'] as IconData, color: preset['color'] as Color, size: 28),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  preset['title'] as String,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                if (isCurrent)
                                  const Text(
                                    'ACTIVE DOCK PROFILE',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isCurrent ? Colors.grey[800] : preset['color'] as Color,
                            ),
                            onPressed: () {
                              setState(() {
                                _activeDockPreset = preset['title'] as String;
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Switched to "${preset['title']}" Dock Preset!'),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Text(
                              isCurrent ? 'Active' : 'Activate',
                              style: const TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        preset['desc'] as String,
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: (preset['tools'] as List<String>)
                            .map(
                              (tool) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.06),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  tool,
                                  style: const TextStyle(fontSize: 11, color: Colors.white70),
                                ),
                              ),
                            )
                            .toList(),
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

  // --- TAB 4: PERMISSIONS & SYSTEM OVERLAY SETUP ---
  Widget _buildPermissionsSettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'System Overlay Engine',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Configure core device permissions for seamless floating assistant functionality',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 16),

          _buildPermissionTile(
            title: 'Display Over Other Apps',
            desc: 'Required to show floating assistant dock above WhatsApp, Instagram, Browsers, etc.',
            icon: Icons.layers,
            isGranted: true,
          ),
          _buildPermissionTile(
            title: 'Notification Listener & Banners',
            desc: 'Allows instant dynamic toast alerts & floating clipboard stack popups.',
            icon: Icons.notifications_active,
            isGranted: true,
          ),
          _buildPermissionTile(
            title: 'Accessibility Quick Action Helper',
            desc: 'Enables quick floating double-tap gestures to extract text or launch notes.',
            icon: Icons.accessibility_new,
            isGranted: true,
          ),
          _buildPermissionTile(
            title: 'Battery Optimization Bypass',
            desc: 'Prevents Android/iOS background killer from closing your floating overlay dock.',
            icon: Icons.battery_charging_full,
            isGranted: false,
          ),

          const SizedBox(height: 20),
          const Text(
            'Test Floating System Alert',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Card(
            color: const Color(0xFF1B1D2C),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Simulate Floating Notification Toast',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Tap below to send a system dynamic island notification simulation on top of your screen.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent),
                      icon: const Icon(Icons.bolt, color: Colors.white),
                      label: const Text('Trigger Test Dynamic Toast', style: TextStyle(color: Colors.white)),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Row(
                              children: const [
                                Icon(Icons.bubble_chart, color: Colors.indigoAccent),
                                SizedBox(width: 10),
                                Text('ContextPulse Floating Overlay Active & Ready!'),
                              ],
                            ),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: const Color(0xFF23263B),
                            duration: const Duration(seconds: 3),
                          ),
                        );
                      },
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

  Widget _buildPermissionTile({
    required String title,
    required String desc,
    required IconData icon,
    required bool isGranted,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isGranted ? Colors.green.withOpacity(0.15) : Colors.orange.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: isGranted ? Colors.green : Colors.orange, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isGranted ? Colors.green.withOpacity(0.2) : Colors.indigoAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                isGranted ? 'Granted' : 'Grant',
                style: TextStyle(
                  color: isGranted ? Colors.green : Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- INTERACTIVE OVERLAY SANDBOX WIDGET ---
class InteractiveOverlaySandbox extends StatefulWidget {
  const InteractiveOverlaySandbox({super.key});

  @override
  State<InteractiveOverlaySandbox> createState() => _InteractiveOverlaySandboxState();
}

class _InteractiveOverlaySandboxState extends State<InteractiveOverlaySandbox> {
  bool _isExpanded = false;
  Offset _bubblePosition = const Offset(20, 40);
  String _activeTabApp = 'Chat App';

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 380,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF090A0F),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.indigoAccent.withOpacity(0.4), width: 1.5),
      ),
      child: Stack(
        children: [
          // Simulated App Screen Background
          Column(
            children: [
              // Simulated App Header Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                color: const Color(0xFF141622),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.tealAccent,
                      child: Text('C', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _activeTabApp,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        _buildAppTabButton('Chat App'),
                        const SizedBox(width: 4),
                        _buildAppTabButton('Shop App'),
                      ],
                    ),
                  ],
                ),
              ),

              // Simulated Content Body
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: _activeTabApp == 'Chat App'
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSimulatedChatMessage('Hey! How much for 3 items + shipping?', false),
                            const SizedBox(height: 8),
                            _buildSimulatedChatMessage('Hello! Standard shipping is \$5. Let me calculate total for you.', true),
                            const SizedBox(height: 8),
                            _buildSimulatedChatMessage('Can you send your bank details?', false),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 100,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.indigoAccent.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                child: Icon(Icons.shopping_bag_outlined, color: Colors.indigoAccent, size: 40),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Wireless Noise-Canceling Headphones',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const SizedBox(height: 4),
                            const Text('\$129.99 - In Stock', style: TextStyle(color: Colors.tealAccent, fontSize: 12)),
                          ],
                        ),
                ),
              ),
            ],
          ),

          // Draggable Floating Overlay Bubble
          Positioned(
            left: _bubblePosition.dx,
            top: _bubblePosition.dy,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _bubblePosition = Offset(
                    (_bubblePosition.dx + details.delta.dx).clamp(0.0, 260.0),
                    (_bubblePosition.dy + details.delta.dy).clamp(0.0, 300.0),
                  );
                });
              },
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.all(_isExpanded ? 12 : 10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.indigoAccent, Colors.purpleAccent],
                  ),
                  shape: _isExpanded ? BoxShape.rectangle : BoxShape.circle,
                  borderRadius: _isExpanded ? BorderRadius.circular(16) : null,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.indigoAccent.withOpacity(0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: _isExpanded
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.bubble_chart, color: Colors.white, size: 18),
                              SizedBox(width: 6),
                              Text(
                                'ContextPulse Overlay',
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ],
                          ),
                          const Divider(color: Colors.white70),
                          _buildOverlayMenuItem(
                            icon: Icons.flash_on,
                            label: 'Paste Bank Info',
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Pasted Bank Info to Chat!')),
                              );
                            },
                          ),
                          _buildOverlayMenuItem(
                            icon: Icons.calculate,
                            label: 'Calc Total (\$129.99 + \$5)',
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Total Calculated: \$134.99')),
                              );
                            },
                          ),
                          _buildOverlayMenuItem(
                            icon: Icons.note_add,
                            label: 'Quick Note Overlay',
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Sticky Note Created over screen!')),
                              );
                            },
                          ),
                        ],
                      )
                    : const Icon(Icons.bubble_chart, color: Colors.white, size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppTabButton(String name) {
    final isSel = _activeTabApp == name;
    return GestureDetector(
      onTap: () => setState(() => _activeTabApp = name),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSel ? Colors.indigoAccent : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          name,
          style: TextStyle(
            color: isSel ? Colors.white : Colors.grey,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildSimulatedChatMessage(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isMe ? Colors.indigo.withOpacity(0.4) : const Color(0xFF1E2030),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 11, color: Colors.white70),
        ),
      ),
    );
  }

  Widget _buildOverlayMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 14),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}