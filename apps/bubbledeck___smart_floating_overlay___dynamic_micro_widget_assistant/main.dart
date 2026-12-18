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
        colorScheme: const ColorScheme.dark(
          primary: Colors.indigo,
          secondary: Colors.cyan,
          surface: Color(0xFF1E293B),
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

  // Global App States
  bool _overlayPermissionGranted = true;
  bool _notificationPermissionGranted = true;
  bool _isFloatingBubbleActive = true;
  double _bubbleSize = 58.0;
  Color _bubbleColor = Colors.cyan;
  
  // Interactive Floating Bubble Coordinates
  double _bubblePositionX = 20.0;
  double _bubblePositionY = 220.0;
  bool _isMenuExpanded = false;

  // Sample Snippets
  final List<Map<String, String>> _snippets = [
    {
      'title': 'Bank Account Info',
      'category': 'Finance',
      'content': 'BOC Account: 849204821 | Name: K. Perera | Branch: Colombo Main'
    },
    {
      'title': 'Home Address & PIN',
      'category': 'Personal',
      'content': 'No. 45/A, Garden Road, Nugegoda, Western Province.'
    },
    {
      'title': 'Quick WhatsApp Reply',
      'category': 'Social',
      'content': 'I am currently in a meeting. Will get back to you shortly!'
    },
    {
      'title': 'Business Email Signature',
      'category': 'Work',
      'content': 'Best regards,\nDev Team | Contact: dev@bubbledeck.app'
    },
  ];

  void _addSnippet(String title, String category, String content) {
    setState(() {
      _snippets.insert(0, {
        'title': title,
        'category': category,
        'content': content,
      });
    });
  }

  void _copyToClipboard(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied to Overlay Clipboard: "$text"'),
        backgroundColor: Colors.indigo,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildOverlayDeckTab(),
      _buildSnippetVaultTab(),
      _buildStudioCustomizerTab(),
      _buildPermissionHubTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.indigo.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.bubble_chart, color: Colors.cyan, size: 24),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'BubbleDeck Studio',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: FilterChip(
              avatar: Icon(
                _isFloatingBubbleActive ? Icons.power_settings_new : Icons.power_off,
                color: _isFloatingBubbleActive ? Colors.green : Colors.red,
                size: 16,
              ),
              label: Text(
                _isFloatingBubbleActive ? 'ACTIVE OVERLAY' : 'PAUSED',
                style: TextStyle(
                  color: _isFloatingBubbleActive ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
              selected: _isFloatingBubbleActive,
              onSelected: (bool val) {
                setState(() {
                  _isFloatingBubbleActive = val;
                });
              },
              backgroundColor: const Color(0xFF0F172A),
              selectedColor: Colors.green.withOpacity(0.15),
              side: BorderSide(
                color: _isFloatingBubbleActive ? Colors.green : Colors.red,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main Body Tab Screen
          pages[_currentIndex],

          // Interactive On-Screen Floating Bubble Simulator (Visual Proof of Concept)
          if (_isFloatingBubbleActive)
            Positioned(
              left: _bubblePositionX,
              top: _bubblePositionY,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePositionX += details.delta.dx;
                    _bubblePositionY += details.delta.dy;
                  });
                },
                onTap: () {
                  setState(() {
                    _isMenuExpanded = !_isMenuExpanded;
                  });
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Expanded Floating Tools Menu
                    if (_isMenuExpanded)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B).withOpacity(0.95),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: _bubbleColor.withOpacity(0.6), width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 10,
                              spreadRadius: 2,
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            _buildBubbleMenuItem(
                              Icons.content_copy,
                              'Quick Paste',
                              () => _copyToClipboard(_snippets.first['content']!),
                            ),
                            const SizedBox(height: 6),
                            _buildBubbleMenuItem(
                              Icons.edit_note,
                              'Floating Note',
                              () => _showQuickNoteDialog(),
                            ),
                            const SizedBox(height: 6),
                            _buildBubbleMenuItem(
                              Icons.bolt,
                              'Speed Dial',
                              () => _copyToClipboard('+94 77 123 4567'),
                            ),
                          ],
                        ),
                      ),

                    // Main Floating Bubble Button
                    Container(
                      width: _bubbleSize,
                      height: _bubbleSize,
                      decoration: BoxDecoration(
                        color: _bubbleColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _bubbleColor.withOpacity(0.5),
                            blurRadius: 12,
                            spreadRadius: 3,
                          )
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          _isMenuExpanded ? Icons.close : Icons.widgets,
                          color: Colors.black,
                          size: _bubbleSize * 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        backgroundColor: const Color(0xFF1E293B),
        indicatorColor: Colors.indigo.withOpacity(0.4),
        onDestinationSelected: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard, color: Colors.cyan),
            label: 'Deck Arena',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_paste_outlined),
            selectedIcon: Icon(Icons.content_paste, color: Colors.cyan),
            label: 'Quick Snippets',
          ),
          NavigationDestination(
            icon: Icon(Icons.color_lens_outlined),
            selectedIcon: Icon(Icons.color_lens, color: Colors.cyan),
            label: 'Studio',
          ),
          NavigationDestination(
            icon: Icon(Icons.security_outlined),
            selectedIcon: Icon(Icons.security, color: Colors.cyan),
            label: 'Guard & Rules',
          ),
        ],
      ),
    );
  }

  Widget _buildBubbleMenuItem(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.indigo.withOpacity(0.2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.cyan, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: Floating Deck Arena
  Widget _buildOverlayDeckTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.indigo, Color(0xFF1E1B4B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.touch_app, color: Colors.cyan, size: 28),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Interactive Floating Bubble Studio',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Drag the glowing cyan bubble anywhere on your screen. Tap it to access floating instant snippets, speed actions, and temporary notes over any active app.',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                    softWrap: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Active Floating Quick Widgets',
              style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 12),

            // Quick Micro-Widget Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                _buildMicroWidgetCard(
                  title: 'Smart Clipboard',
                  subtitle: 'Auto-saves copied text',
                  icon: Icons.assignment_turned_in,
                  accentColor: Colors.cyan,
                  onTap: () => _copyToClipboard('Auto-Clipboard Service Active!'),
                ),
                _buildMicroWidgetCard(
                  title: 'Instant Bank Sender',
                  subtitle: '1-Tap Copy Account',
                  icon: Icons.monetization_on,
                  accentColor: Colors.amber,
                  onTap: () => _copyToClipboard(_snippets[0]['content']!),
                ),
                _buildMicroWidgetCard(
                  title: 'Speed Floating Note',
                  subtitle: 'Scratchpad on screen',
                  icon: Icons.speaker_notes,
                  accentColor: Colors.teal,
                  onTap: () => _showQuickNoteDialog(),
                ),
                _buildMicroWidgetCard(
                  title: 'Dynamic Banner',
                  subtitle: 'Simulate Floating Alert',
                  icon: Icons.notifications_active,
                  accentColor: Colors.purple,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Simulated Dynamic Floating Notification Triggered!'),
                        backgroundColor: Colors.purple,
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Active Overlay Controls
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white70),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Floating Bubble Quick Toggles',
                    style: TextStyle(fontSize: 15, FontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    title: const Text('Show Bubble Over WhatsApp & Browser'),
                    subtitle: const Text('Persists overlay during multi-tasking'),
                    value: _overlayPermissionGranted,
                    activeColor: Colors.cyan,
                    onChanged: (val) {
                      setState(() {
                        _overlayPermissionGranted = val;
                      });
                    },
                  ),
                  const Divider(color: Colors.white70),
                  SwitchListTile(
                    title: const Text('Auto-Minimize Floating Bubble on Idle'),
                    subtitle: const Text('Fades bubble opacity when not in use'),
                    value: true,
                    activeColor: Colors.cyan,
                    onChanged: (val) {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMicroWidgetCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accentColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accentColor.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(icon, color: accentColor, size: 24),
                const Spacer(),
                Icon(Icons.arrow_forward_ios, color: Colors.grey.shade600, size: 12),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: Snippet Vault
  Widget _buildSnippetVaultTab() {
    return SafeArea(
      child: Padding(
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
                        'Floating Snippet Vault',
                        style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Tap any card to instantly paste over apps',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => _showAddSnippetDialog(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('New Snippet'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _snippets.length,
                itemBuilder: (context, index) {
                  final item = _snippets[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white70),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.indigo.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                item['category']!,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.cyan,
                                  FontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              icon: const Icon(Icons.content_copy, color: Colors.cyan, size: 20),
                              onPressed: () => _copyToClipboard(item['content']!),
                              tooltip: 'Copy Content',
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                              onPressed: () {
                                setState(() {
                                  _snippets.removeAt(index);
                                });
                              },
                              tooltip: 'Delete',
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item['title']!,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['content']!,
                          style: TextStyle(color: Colors.grey.shade300, fontSize: 13),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 3: Studio Customizer
  Widget _buildStudioCustomizerTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Floating Bubble Theme & Style Studio',
              style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Customize how your overlay assistant looks over standard apps.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Color Selection
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Bubble Glow Color', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    children: [
                      _buildColorOption(Colors.cyan),
                      _buildColorOption(Colors.indigo),
                      _buildColorOption(Colors.amber),
                      _buildColorOption(Colors.teal),
                      _buildColorOption(Colors.purple),
                      _buildColorOption(Colors.green),
                      _buildColorOption(Colors.orange),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Size Slider
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Bubble Diameter Size', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('${_bubbleSize.toInt()} px', style: const TextStyle(color: Colors.cyan, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Slider(
                    value: _bubbleSize,
                    min: 44.0,
                    max: 80.0,
                    activeColor: Colors.cyan,
                    inactiveColor: Colors.white70,
                    onChanged: (val) {
                      setState(() {
                        _bubbleSize = val;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Floating Style Presets
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Floating Overlay Dock Mode', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  RadioListTile<String>(
                    title: const Text('Dynamic Bubble Mode (Recommended)'),
                    subtitle: const Text('Floating draggable circle with micro-actions menu'),
                    value: 'bubble',
                    groupValue: 'bubble',
                    activeColor: Colors.cyan,
                    onChanged: (val) {},
                  ),
                  RadioListTile<String>(
                    title: const Text('Dynamic Island Top Bar'),
                    subtitle: const Text('Top notch bar previewing dynamic notifications'),
                    value: 'island',
                    groupValue: 'bubble',
                    activeColor: Colors.cyan,
                    onChanged: (val) {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorOption(Color color) {
    final bool isSelected = _bubbleColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          _bubbleColor = color;
        });
      },
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 6,
            )
          ],
        ),
        child: isSelected ? const Icon(Icons.check, color: Colors.black, size: 20) : null,
      ),
    );
  }

  // TAB 4: Guard & Permissions
  Widget _buildPermissionHubTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'System Access & Overlay Guard',
              style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'BubbleDeck requires system permissions to remain active floating on top of social apps & games.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            _buildPermissionCard(
              title: 'Display Over Other Apps',
              description: 'Allows floating deck bubbles to appear over active browsers, notes, and chats.',
              icon: Icons.layers,
              isGranted: _overlayPermissionGranted,
              onToggle: (val) {
                setState(() {
                  _overlayPermissionGranted = val;
                });
              },
            ),

            const SizedBox(height: 12),

            _buildPermissionCard(
              title: 'Notification Listener Access',
              description: 'Transforms regular app notifications into stylish floating dynamic bubbles.',
              icon: Icons.notifications_active,
              isGranted: _notificationPermissionGranted,
              onToggle: (val) {
                setState(() {
                  _notificationPermissionGranted = val;
                });
              },
            ),

            const SizedBox(height: 20),

            // Usage Analytics & Retention Widget
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.indigo.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Row(
                    children: const [
                      Icon(Icons.bolt, color: Colors.amber),
                      SizedBox(width: 8),
                      Text(
                        'Daily Efficiency Score',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: 0.84,
                    backgroundColor: Colors.white70,
                    color: Colors.cyan,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Saved ~42 app switches today', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      Text('84%', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.cyan)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionCard({
    required String title,
    required String description,
    required IconData icon,
    required bool isGranted,
    required Function(bool) onToggle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isGranted ? Colors.green.withOpacity(0.4) : Colors.red.withOpacity(0.4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isGranted ? Colors.green.withOpacity(0.15) : Colors.red.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: isGranted ? Colors.green : Colors.red, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                  softWrap: true,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      isGranted ? 'PERMISSION GRANTED' : 'PERMISSION REQUIRED',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: isGranted ? Colors.green : Colors.red,
                      ),
                    ),
                    const Spacer(),
                    Switch(
                      value: isGranted,
                      activeColor: Colors.cyan,
                      onChanged: onToggle,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Dialogs
  void _showAddSnippetDialog() {
    final titleController = TextEditingController();
    final categoryController = TextEditingController();
    final contentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Add New Floating Snippet',
                  style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Snippet Title (e.g., Commercial Bank Card)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(
                    labelText: 'Category (e.g., Payment, Personal, Work)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: contentController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Snippet Text Content',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
                        _addSnippet(
                          titleController.text,
                          categoryController.text.isEmpty ? 'General' : categoryController.text,
                          contentController.text,
                        );
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Save to Overlay Vault', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showQuickNoteDialog() {
    final noteController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: Row(
            children: const [
              Icon(Icons.edit_note, color: Colors.cyan),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Floating Scratchpad Note',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          content: TextField(
            controller: noteController,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Type temporary phone number, code, or quick note...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                if (noteController.text.isNotEmpty) {
                  _addSnippet('Quick Floating Note', 'Scratchpad', noteController.text);
                }
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
              child: const Text('Save Snippet', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}