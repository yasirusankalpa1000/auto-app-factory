import 'package:flutter/material.dart';

void main() {
  runApp(const BubbleStackApp());
}

class BubbleStackApp extends StatelessWidget {
  const BubbleStackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BubbleStack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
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
  bool _overlayEnabled = true;
  bool _floatingNotificationEnabled = true;
  double _bubblePositionX = 0.8;
  double _bubblePositionY = 0.25;
  
  // Smart clip items database
  final List<Map<String, String>> _clipHistory = [
    {
      'title': 'Express Shipping Tracking',
      'content': 'Package status update: #TRK-994827104. Delivered by 4 PM. Contact driver at +18005550199',
      'tag': 'Tracking',
      'time': 'Just now',
    },
    {
      'title': 'Coffee Shop Deal',
      'content': 'Special promo discount code: BREW50. Total bill \x2418.50 at Downtown Cafe, 742 Evergreen Terrace.',
      'tag': 'Offer',
      'time': '12 mins ago',
    },
    {
      'title': 'Bank Wire Info',
      'content': 'Account: 4820-1928-3301 | SWIFT: GLBUS33 | Ref: Rent Payment \x241,200.00',
      'tag': 'Finance',
      'time': '1 hour ago',
    },
  ];

  final List<Map<String, String>> _pinnedSnippets = [
    {'label': 'My Address', 'value': '452 Ocean Avenue, Suite 4B, NY', 'category': 'Location'},
    {'label': 'Tax ID / VAT', 'value': 'US-993821049-X', 'category': 'Work'},
    {'label': 'WiFi Guest Pass', 'value': 'GuestPass2025!', 'category': 'Personal'},
    {'label': 'Quick Reply', 'value': 'Thanks for reaching out! I will check and confirm in 10 minutes.', 'category': 'Chat'},
  ];

  final TextEditingController _inputController = TextEditingController();
  String _detectedType = 'Text';
  String _smartInsight = 'Paste or type anything to analyze live context!';

  void _analyzeInput(String text) {
    setState(() {
      if (text.contains(RegExp(r'\+?[0-9]{7,15}'))) {
        _detectedType = 'Phone Number';
        _smartInsight = 'Detected phone number! Ready for 1-tap direct call or direct message without saving contact.';
      } else if (text.contains('\$') || text.contains(RegExp(r'\bUSD\b|\bEUR\b|\bGBP\b'))) {
        _detectedType = 'Price / Currency';
        _smartInsight = 'Detected financial amount! Instant micro-conversion and expense logging available.';
      } else if (text.toLowerCase().contains('http') || text.toLowerCase().contains('.com')) {
        _detectedType = 'Web Link';
        _smartInsight = 'Detected link! Safe link inspection & clean URL preview available.';
      } else if (text.toLowerCase().contains('street') || text.toLowerCase().contains('avenue') || text.toLowerCase().contains('road')) {
        _detectedType = 'Address / Location';
        _smartInsight = 'Detected physical address! Ready for instant navigation route visualizer.';
      } else if (text.length > 5) {
        _detectedType = 'General Text Snippet';
        _smartInsight = 'Pasted clip parsed. Ready to pin into floating quick-bubble stack.';
      } else {
        _detectedType = 'Text';
        _smartInsight = 'Paste or type anything to analyze live context!';
      }
    });
  }

  void _addClip() {
    if (_inputController.text.trim().isEmpty) return;
    setState(() {
      _clipHistory.insert(0, {
        'title': 'Quick Clip ${_clipHistory.length + 1}',
        'content': _inputController.text.trim(),
        'tag': _detectedType,
        'time': 'Just now',
      });
      _inputController.clear();
      _analyzeInput('');
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Saved to Smart Floating Stack!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.bubble_chart, color: Colors.deepPurple),
            SizedBox(width: 8),
            Text(
              'BubbleStack',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            child: FilterChip(
              avatar: Icon(
                _overlayEnabled ? Icons.layers : Icons.layers_clear,
                size: 16,
                color: _overlayEnabled ? Colors.green : Colors.grey,
              ),
              label: Text(
                _overlayEnabled ? 'HUD Active' : 'HUD Off',
                style: const TextStyle(fontSize: 12),
              ),
              selected: _overlayEnabled,
              onSelected: (val) {
                setState(() {
                  _overlayEnabled = val;
                });
              },
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            IndexedStack(
              index: _currentIndex,
              children: [
                _buildSmartStackTab(),
                _buildOverlaySandboxTab(),
                _buildSnippetVaultTab(),
                _buildUtilityHubTab(),
              ],
            ),
            if (_overlayEnabled) _buildFloatingBubbleHUD(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.bolt),
            label: 'Clip Stack',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets),
            label: 'HUD Sandbox',
          ),
          NavigationDestination(
            icon: Icon(Icons.push_pin),
            label: 'Vault',
          ),
          NavigationDestination(
            icon: Icon(Icons.build),
            label: 'Tools',
          ),
        ],
      ),
    );
  }

  // Floating Overlay Simulator Widget
  Widget _buildFloatingBubbleHUD() {
    return Positioned(
      top: MediaQuery.of(context).size.height * _bubblePositionY,
      left: MediaQuery.of(context).size.width * _bubblePositionX - 30,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _bubblePositionX += details.delta.dx / MediaQuery.of(context).size.width;
            _bubblePositionY += details.delta.dy / MediaQuery.of(context).size.height;
            _bubblePositionX = _bubblePositionX.clamp(0.05, 0.85);
            _bubblePositionY = _bubblePositionY.clamp(0.05, 0.80);
          });
        },
        onTap: () {
          _showFloatingQuickMenu();
        },
        child: Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.bubble_chart, color: Colors.white, size: 28),
              Positioned(
                right: 4,
                top: 4,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Colors.amber,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFloatingQuickMenu() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Floating Assistant Dock',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _buildQuickActionButton(
                        icon: Icons.content_paste,
                        label: 'Paste & Clean',
                        color: Colors.blue,
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Clipboard text sanitized & auto-formatted!')),
                          );
                        },
                      ),
                      _buildQuickActionButton(
                        icon: Icons.monetization_on,
                        label: 'Convert Currency',
                        color: Colors.green,
                        onTap: () {
                          Navigator.pop(context);
                          _showCurrencyDialog();
                        },
                      ),
                      _buildQuickActionButton(
                        icon: Icons.chat,
                        label: 'Direct WhatsApp',
                        color: Colors.teal,
                        onTap: () {
                          Navigator.pop(context);
                          _showWhatsAppDialog();
                        },
                      ),
                      _buildQuickActionButton(
                        icon: Icons.map,
                        label: 'Route Preview',
                        color: Colors.orange,
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Opening live map route for last copied address...')),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.info_outline, color: Colors.deepPurple),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Drag the floating bubble anywhere on screen. Tap to activate quick context utilities over any app.',
                            style: TextStyle(fontSize: 12),
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color),
              softWrap: true,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: Smart Clip Processing Engine
  Widget _buildSmartStackTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner area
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
              children: const [
                Text(
                  'Smart Context Engine',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  'Type or paste multi-line text to instantly extract prices, contact numbers, tracking codes, and quick action chips.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                  softWrap: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Real-time input analyzer box
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Live Clip Input',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      Chip(
                        label: Text(
                          _detectedType,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                        backgroundColor: Colors.deepPurple.withOpacity(0.1),
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _inputController,
                    maxLines: 3,
                    onChanged: _analyzeInput,
                    decoration: const InputDecoration(
                      hintText: 'Paste copied text here (e.g. Order #8812 - Total \x2445.99, call +18005550199)...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.lightbulb, color: Colors.amber, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _smartInsight,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _addClip,
                          icon: const Icon(Icons.add),
                          label: const Text('Add to Stack'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: () {
                          _inputController.clear();
                          _analyzeInput('');
                        },
                        icon: const Icon(Icons.clear),
                        label: const Text('Clear'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Active Clip Stack',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                '${_clipHistory.length} Saved Clips',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // List of Clips
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipHistory.length,
            itemBuilder: (context, index) {
              final item = _clipHistory[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item['title'] ?? '',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item['tag'] ?? 'Text',
                              style: const TextStyle(fontSize: 11, color: Colors.blue, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['content'] ?? '',
                        style: const TextStyle(fontSize: 13, color: Colors.black87),
                        softWrap: true,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            item['time'] ?? '',
                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.copy, size: 18, color: Colors.deepPurple),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Copied to system clipboard!')),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.share, size: 18, color: Colors.blue),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Prepared clip share bundle!')),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                _clipHistory.removeAt(index);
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

  // TAB 2: Overlay Sandbox & Permissions Visualizer
  Widget _buildOverlaySandboxTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating HUD & Notification Sandbox',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Customize how your smart context assistant appears over other apps.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
            softWrap: true,
          ),
          const SizedBox(height: 16),

          // Interactive HUD Toggle Controls
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Display Above Other Apps', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Enables persistent floating bubble assistant', style: TextStyle(fontSize: 12)),
                    value: _overlayEnabled,
                    activeColor: Colors.deepPurple,
                    onChanged: (val) {
                      setState(() {
                        _overlayEnabled = val;
                      });
                    },
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text('Smart Persistent Notification Bar', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Keep quick-paste controls available in top notification panel', style: TextStyle(fontSize: 12)),
                    value: _floatingNotificationEnabled,
                    activeColor: Colors.deepPurple,
                    onChanged: (val) {
                      setState(() {
                        _floatingNotificationEnabled = val;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          const Text(
            'Floating Bubble Position Preview',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          // Simulated Phone Frame
          Container(
            height: 240,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade400, width: 2),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Text(
                    'Simulated Screen Surface\n(Drag bubble inside app boundary)',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Overlay Mode: Active',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            'Floating Notification Preview',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Simulated Floating Notification Card
          if (_floatingNotificationEnabled)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
                border: Border.all(color: Colors.deepPurple.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.deepPurple,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.bolt, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'BubbleStack Assistant • Active',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Tap to scan clipboard or convert detected currency instantly.',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _showFloatingQuickMenu();
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      backgroundColor: Colors.deepPurple.withOpacity(0.1),
                      elevation: 0,
                    ),
                    child: const Text('Open Dock', style: TextStyle(fontSize: 11, color: Colors.deepPurple)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // TAB 3: Snippet Vault
  Widget _buildSnippetVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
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
                    'Snippet Vault',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Pinned text snippets for 1-tap floating copy',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: _showAddSnippetDialog,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('New'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Pinned snippets list
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _pinnedSnippets.length,
            itemBuilder: (context, index) {
              final snippet = _pinnedSnippets[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile,
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 4: Smart Micro Utilities Hub
  Widget _buildUtilityHubTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Micro-Utilities',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'High-demand everyday tools integrated with floating clipboard context.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
            softWrap: true,
          ),
          const SizedBox(height: 16),

          // Grid of Quick Tools
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.25,
            children: [
              _buildUtilityCard(
                title: 'WhatsApp Direct',
                subtitle: 'Message without saving contact',
                icon: Icons.chat,
                color: Colors.teal,
                onTap: _showWhatsAppDialog,
              ),
              _buildUtilityCard(
                title: 'Currency Converter',
                subtitle: 'Instant price check',
                icon: Icons.monetization_on,
                color: Colors.green,
                onTap: _showCurrencyDialog,
              ),
              _buildUtilityCard(
                title: 'Text Case Cleaner',
                subtitle: 'Uppercase, Lowercase, Trim',
                icon: Icons.text_fields,
                color: Colors.blue,
                onTap: _showTextCleanerDialog,
              ),
              _buildUtilityCard(
                title: 'URL Unshortener',
                subtitle: 'Inspect unknown links safely',
                icon: Icons.link,
                color: Colors.orange,
                onTap: _showUrlSanitizerDialog,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUtilityCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
              softWrap: true,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // Dialogs and Helpers
  void _showAddSnippetDialog() {
    final titleCtrl = TextEditingController();
    final valueCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Pinned Snippet'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Snippet Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: valueCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Snippet Content',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleCtrl.text.isNotEmpty && valueCtrl.text.isNotEmpty) {
                  setState(() {
                    _pinnedSnippets.add({
                      'label': titleCtrl.text,
                      'value': valueCtrl.text,
                      'category': 'Custom',
                    });
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Save Snippet'),
            ),
          ],
        );
      },
    );
  }

  void _showWhatsAppDialog() {
    final phoneCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: const [
              Icon(Icons.chat, color: Colors.teal),
              SizedBox(width: 8),
              Text('WhatsApp Direct Chat'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Enter phone number with country code to launch chat without adding to contacts:',
                style: TextStyle(fontSize: 12),
                softWrap: true,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: '+14155552671',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Launching Direct Chat for ${phoneCtrl.text}...')),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
              child: const Text('Open Chat'),
            ),
          ],
        );
      },
    );
  }

  void _showCurrencyDialog() {
    double amount = 50.00;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Row(
                children: const [
                  Icon(Icons.monetization_on, color: Colors.green),
                  SizedBox(width: 8),
                  Text('Quick Currency Converter'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Base Amount: \x24${amount.toStringAsFixed(2)} USD', style: const TextStyle(fontWeight: FontWeight.bold)),
                  Slider(
                    value: amount,
                    min: 5,
                    max: 500,
                    divisions: 99,
                    activeColor: Colors.green,
                    onChanged: (val) {
                      setDialogState(() {
                        amount = val;
                      });
                    },
                  ),
                  const Divider(),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('EUR (€):', style: TextStyle(fontSize: 13)),
                      Text((amount * 0.92).toStringAsFixed(2), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('GBP (£):', style: TextStyle(fontSize: 13)),
                      Text((amount * 0.79).toStringAsFixed(2), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('LKR (Rs):', style: TextStyle(fontSize: 13)),
                      Text((amount * 305.50).toStringAsFixed(2), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
              actions: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showTextCleanerDialog() {
    final textCtrl = TextEditingController(text: '  Sample  COPIED  Text   With Extra   Spaces!  ');
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Text Case Cleaner'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: textCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          setDialogState(() {
                            textCtrl.text = textCtrl.text.toUpperCase();
                          });
                        },
                        child: const Text('UPPER'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          setDialogState(() {
                            textCtrl.text = textCtrl.text.toLowerCase();
                          });
                        },
                        child: const Text('lower'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          setDialogState(() {
                            textCtrl.text = textCtrl.text.replaceAll(RegExp(r'\s+'), ' ').trim();
                          });
                        },
                        child: const Text('Trim Spaces'),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Cleaned text copied!')),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text('Copy Clean Text'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showUrlSanitizerDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: const [
              Icon(Icons.shield, color: Colors.orange),
              SizedBox(width: 8),
              Text('Safe URL Inspector'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('URL Safety Status: SAFE', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
              SizedBox(height: 6),
              Text('Original: https://tinyurl.com/sample-promo-2025'),
              SizedBox(height: 4),
              Text('Destination: https://store.example.com/checkout?promo=2025', style: TextStyle(color: Colors.blue)),
              SizedBox(height: 8),
              Text('Trackers removed: 3 referral tags stripped.', style: TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Copy Clean URL'),
            ),
          ],
        );
      },
    );
  }
}