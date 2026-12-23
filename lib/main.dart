import 'package:flutter/material.dart';

void main() {
  runApp(const ScreenDeckApp());
}

class ScreenDeckApp extends StatelessWidget {
  const ScreenDeckApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScreenDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.indigoAccent,
          secondary: Colors.tealAccent,
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class ClipItem {
  final String id;
  final String title;
  final String content;
  final String category;
  bool isPinned;
  final DateTime timestamp;

  ClipItem({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    this.isPinned = false,
    required this.timestamp,
  });
}

class StickyNote {
  final String id;
  String text;
  Color color;

  StickyNote({
    required this.id,
    required this.text,
    required this.color,
  });
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  bool _isOverlayEnabled = true;
  bool _isNotificationActive = true;
  int _activeSessionSeconds = 425; // Dynamic counter visual for screen engagement

  // Floating Overlay Simulator Position
  Offset _bubblePosition = const Offset(20, 150);

  // ClipStash Data
  final List<ClipItem> _clips = [
    ClipItem(
      id: '1',
      title: 'Amazon Laptop Spec',
      content: 'Core i7 16GB RAM 512GB SSD \$899.99 - Discount Code: TECH2024',
      category: 'Shopping',
      isPinned: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
    ),
    ClipItem(
      id: '2',
      title: 'Meeting Room Passcode',
      content: 'Zoom ID: 849 3021 9920 Pass: 492019',
      category: 'Codes',
      isPinned: true,
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    ClipItem(
      id: '3',
      title: 'Creamy Pasta Recipe',
      content: '250g pasta, 2 tbsp butter, 3 cloves garlic, 1 cup heavy cream, 50g parmesan',
      category: 'Recipes',
      isPinned: false,
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  // Sticky Notes Data
  final List<StickyNote> _stickyNotes = [
    StickyNote(id: '1', text: 'Call landlord about wifi bill by 5 PM', color: Colors.amber),
    StickyNote(id: '2', text: 'Compare iPhone 15 vs Galaxy S24 prices', color: Colors.teal),
  ];

  // Comparison State
  final TextEditingController _compItem1Controller = TextEditingController(
    text: 'Option A: \$450 - Includes Free Shipping, 1 Year Warranty, 24/7 Support',
  );
  final TextEditingController _compItem2Controller = TextEditingController(
    text: 'Option B: \$399 - Shipping \$25 extra, 6 Month Warranty, No free accessories',
  );

  // Quick Math / Converter State
  double _usdAmount = 100;
  final double _exchangeRate = 3.67; // Sample rate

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
                color: Colors.indigoAccent.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.layers, color: Colors.indigoAccent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ScreenDeck Hub',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    'Active Session: ${(_activeSessionSeconds ~/ 60)}m ${(_activeSessionSeconds % 60)}s',
                    style: const TextStyle(fontSize: 11, color: Colors.tealAccent),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isOverlayEnabled ? Icons.visibility : Icons.visibility_off,
              color: _isOverlayEnabled ? Colors.greenAccent : Colors.grey,
            ),
            tooltip: 'Toggle Overlay Dock',
            onPressed: () {
              setState(() {
                _isOverlayEnabled = !_isOverlayEnabled;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(_isOverlayEnabled ? 'Overlay Dock Enabled' : 'Overlay Dock Paused'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white70),
            onPressed: () => _showSettingsDialog(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Main Tab Content
            IndexedStack(
              index: _currentIndex,
              children: [
                _buildDockTab(),
                _buildClipStashTab(),
                _buildComparatorTab(),
                _buildToolsTab(),
              ],
            ),

            // Draggable Floating Overlay Dock Simulator
            if (_isOverlayEnabled)
              Positioned(
                left: _bubblePosition.dx,
                top: _bubblePosition.dy,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      _bubblePosition += details.delta;
                    });
                  },
                  child: Material(
                    elevation: 10,
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.transparent,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.indigo, Colors.teal],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.indigo.withOpacity(0.4),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.touch_app, color: Colors.white, size: 20),
                          const SizedBox(width: 8),
                          const Text(
                            'ScreenDeck Dock',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              _addNewClipDialog(context);
                            },
                            child: const CircleAvatar(
                              radius: 12,
                              backgroundColor: Colors.white70,
                              child: Icon(Icons.add, size: 16, color: Colors.white),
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
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1E293B),
          border: Border(top: BorderSide(color: Colors.white70, width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF1E293B),
          selectedItemColor: Colors.tealAccent,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.widgets),
              label: 'Floating Dock',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.content_paste),
              label: 'ClipStash',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.compare_arrows),
              label: 'Compare',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.space_dashboard),
              label: 'Quick Tools',
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 1: FLOATING DOCK CONTROL & PERMISSION HUB ---
  Widget _buildDockTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Status
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo.shade800, Colors.indigo.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.flare, size: 40, color: Colors.amber),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Active Floating Screen Dock',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Drag the floating bubble anywhere on screen. Access your clips & tools over any app!',
                        style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.9)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            'System Controls & Permissions',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),

          // Permission Cards
          Card(
            child: SwitchListTile(
              activeColor: Colors.tealAccent,
              value: _isOverlayEnabled,
              onChanged: (val) {
                setState(() {
                  _isOverlayEnabled = val;
                });
              },
              title: const Text('Display Over Other Apps', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Allows floating quick action bubble over social, shopping, and web apps.'),
              secondary: const Icon(Icons.layers, color: Colors.indigoAccent),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: SwitchListTile(
              activeColor: Colors.tealAccent,
              value: _isNotificationActive,
              onChanged: (val) {
                setState(() {
                  _isNotificationActive = val;
                });
              },
              title: const Text('Persistent Quick Notification Bar', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Pin clipboard shortcuts to mobile notification shade for instant access.'),
              secondary: const Icon(Icons.notifications_active, color: Colors.tealAccent),
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            'Floating Action Bar Customizer',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          // Shortcut Badges
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: [
              _buildShortcutChip(Icons.content_paste, 'Instant Paste', Colors.blue),
              _buildShortcutChip(Icons.compare_arrows, 'Quick Compare', Colors.purple),
              _buildShortcutChip(Icons.sticky_note_2, 'Floating Note', Colors.amber),
              _buildShortcutChip(Icons.calculate, 'Unit Convert', Colors.green),
              _buildShortcutChip(Icons.share, 'Multi-Share', Colors.orange),
            ],
          ),

          const SizedBox(height: 24),
          // User Engagement Stat Box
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
                const Row(
                  children: [
                    Icon(Icons.bolt, color: Colors.amber, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Daily Screen Productivity Metrics',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMetricStat('18 Clips', 'Saved Today', Colors.tealAccent),
                    _buildMetricStat('14 Swaps', 'Saved App-Switches', Colors.indigoAccent),
                    _buildMetricStat('4.8/5', 'Efficiency Score', Colors.amberAccent),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShortcutChip(IconData icon, String label, Color color) {
    return Chip(
      avatar: Icon(icon, size: 16, color: Colors.white),
      label: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      backgroundColor: color.withOpacity(0.2),
      side: BorderSide(color: color.withOpacity(0.5)),
    );
  }

  Widget _buildMetricStat(String value, String label, Color accentColor) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: accentColor),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }

  // --- TAB 2: CLIPSTASH MATRIX ---
  Widget _buildClipStashTab() {
    return Column(
      children: [
        // Search & Add Bar
        Container(
          padding: const EdgeInsets.all(16),
          color: const Color(0xFF1E293B),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search clipboard items, codes, links...',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFF0F172A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterChip('All', true),
                          const SizedBox(width: 6),
                          _buildFilterChip('Shopping', false),
                          const SizedBox(width: 6),
                          _buildFilterChip('Codes', false),
                          const SizedBox(width: 6),
                          _buildFilterChip('Recipes', false),
                        ],
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent.shade700,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    onPressed: () => _addNewClipDialog(context),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add Clip', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Clip List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _clips.length,
            itemBuilder: (context, index) {
              final clip = _clips[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: clip.isPinned ? Colors.tealAccent.withOpacity(0.5) : Colors.white70,
                    width: clip.isPinned ? 1.5 : 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.indigoAccent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              clip.category,
                              style: const TextStyle(fontSize: 10, color: Colors.indigoAccent, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              clip.title,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                              overflow: TextOverflow.ellipsis,
                              softWrap: true,
                            ),
                          ),
                          IconButton(
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                            icon: Icon(
                              clip.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                              color: clip.isPinned ? Colors.amber : Colors.grey,
                              size: 18,
                            ),
                            onPressed: () {
                              setState(() {
                                clip.isPinned = !clip.isPinned;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        clip.content,
                        style: const TextStyle(fontSize: 13, color: Colors.white70),
                        softWrap: true,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Saved ${clip.timestamp.minute}m ago',
                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                          Row(
                            children: [
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                icon: const Icon(Icons.copy, size: 16, color: Colors.tealAccent),
                                tooltip: 'Copy to Clipboard',
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Copied "${clip.title}" to clipboard!'),
                                      duration: const Duration(seconds: 1),
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                icon: const Icon(Icons.delete_outline, size: 16, color: Colors.redAccent),
                                tooltip: 'Delete Clip',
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

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? Colors.indigoAccent : const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? Colors.indigoAccent : Colors.white70),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, color: isSelected ? Colors.white : Colors.grey),
      ),
    );
  }

  // --- TAB 3: SMART SIDE-BY-SIDE COMPARATOR ---
  Widget _buildComparatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal.shade900.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
            ),
            child: const Row(
              children: [
                Icon(Icons.compare_arrows, color: Colors.tealAccent),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Paste specs, prices, recipes or notes side-by-side to compare diffs without switching apps!',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                    softWrap: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Side-by-side input fields
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Option A
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Item / Spec A', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigoAccent)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _compItem1Controller,
                      maxLines: 5,
                      style: const TextStyle(fontSize: 12),
                      decoration: InputDecoration(
                        hintText: 'Paste item A...',
                        filled: true,
                        fillColor: const Color(0xFF1E293B),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.white70),
                        ),
                      ),
                      onChanged: (val) => setState(() {}),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Option B
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Item / Spec B', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.tealAccent)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _compItem2Controller,
                      maxLines: 5,
                      style: const TextStyle(fontSize: 12),
                      decoration: InputDecoration(
                        hintText: 'Paste item B...',
                        filled: true,
                        fillColor: const Color(0xFF1E293B),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.white70),
                        ),
                      ),
                      onChanged: (val) => setState(() {}),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
          const Text('Live Delta Analysis', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 10),

          // Delta Results Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDiffRow('Word Count', '${_compItem1Controller.text.split(' ').length} words', '${_compItem2Controller.text.split(' ').length} words'),
                const Divider(color: Colors.white70, height: 16),
                _buildDiffRow('Character Length', '${_compItem1Controller.text.length} chars', '${_compItem2Controller.text.length} chars'),
                const Divider(color: Colors.white70, height: 16),
                _buildDiffRow(
                  'Price Mentioned',
                  _compItem1Controller.text.contains('\$') ? 'Contains \$' : 'No \$ detected',
                  _compItem2Controller.text.contains('\$') ? 'Contains \$' : 'No \$ detected',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiffRow(String label, String valA, String valB) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ),
        Expanded(
          flex: 2,
          child: Text(valA, style: const TextStyle(fontSize: 12, color: Colors.indigoAccent, fontWeight: FontWeight.bold)),
        ),
        Expanded(
          flex: 2,
          child: Text(valB, style: const TextStyle(fontSize: 12, color: Colors.tealAccent, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  // --- TAB 4: QUICK FLOATING TOOLS & STICKY NOTES ---
  Widget _buildToolsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating Desktop Sticky Notes',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 6),
          const Text(
            'Keep urgent micro-notes floating over your phone background.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 12),

          // Sticky Notes Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _stickyNotes.length + 1,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.3,
            ),
            itemBuilder: (context, index) {
              if (index == _stickyNotes.length) {
                // Add button card
                return InkWell(
                  onTap: () => _addStickyNoteDialog(context),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white70, style: BorderStyle.solid),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_circle_outline, color: Colors.tealAccent, size: 28),
                        SizedBox(height: 6),
                        Text('New Sticky Note', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                );
              }

              final note = _stickyNotes[index];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: note.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: note.color.withOpacity(0.6)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      note.text,
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.delete_outline, size: 16, color: Colors.redAccent),
                          onPressed: () {
                            setState(() {
                              _stickyNotes.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 24),
          const Text(
            'Instant Micro-Currency & Unit QuickPad',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          // Instant Unit Pad Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        style: const TextStyle(fontSize: 14),
                        decoration: InputDecoration(
                          labelText: 'Amount (\$ USD)',
                          labelStyle: const TextStyle(color: Colors.grey, fontSize: 12),
                          filled: true,
                          fillColor: const Color(0xFF0F172A),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        onChanged: (val) {
                          setState(() {
                            _usdAmount = double.tryParse(val) ?? 0;
                          });
                        },
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(Icons.swap_horiz, color: Colors.tealAccent),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white70),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Converted (AED/Local)', style: TextStyle(fontSize: 10, color: Colors.grey)),
                            const SizedBox(height: 4),
                            FittedBox(
                              child: Text(
                                '${(_usdAmount * _exchangeRate).toStringAsFixed(2)} AED',
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                              ),
                            ),
                          ],
                        ),
                      ),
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

  // --- DIALOGS ---
  void _addNewClipDialog(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    String category = 'General';

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('Save New Clip Snippet', style: TextStyle(color: Colors.white)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: 'Title / Label',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: contentController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Clipboard Text / Content',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent),
              child: const Text('Save Clip', style: TextStyle(color: Colors.white)),
              onPressed: () {
                if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
                  setState(() {
                    _clips.insert(
                      0,
                      ClipItem(
                        id: DateTime.now().toString(),
                        title: titleController.text,
                        content: contentController.text,
                        category: category,
                        timestamp: DateTime.now(),
                      ),
                    );
                  });
                }
                Navigator.of(ctx).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _addStickyNoteDialog(BuildContext context) {
    final textController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('Add Floating Sticky Note', style: TextStyle(color: Colors.white)),
          content: TextField(
            controller: textController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Type persistent quick note...',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent.shade700),
              child: const Text('Pin Note', style: TextStyle(color: Colors.white)),
              onPressed: () {
                if (textController.text.isNotEmpty) {
                  setState(() {
                    _stickyNotes.add(
                      StickyNote(
                        id: DateTime.now().toString(),
                        text: textController.text,
                        color: Colors.indigoAccent,
                      ),
                    );
                  });
                }
                Navigator.of(ctx).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('ScreenDeck Preferences', style: TextStyle(color: Colors.white)),
          content: const SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.security, color: Colors.tealAccent),
                  title: Text('Privacy Guard', style: TextStyle(fontSize: 13, color: Colors.white)),
                  subtitle: Text('Auto-clear sensitive password clips after 10 mins', style: TextStyle(fontSize: 11, color: Colors.grey)),
                ),
                ListTile(
                  leading: Icon(Icons.touch_app, color: Colors.indigoAccent),
                  title: Text('Dock Transparency', style: TextStyle(fontSize: 13, color: Colors.white)),
                  subtitle: Text('85% Dynamic Opacity', style: TextStyle(fontSize: 11, color: Colors.grey)),
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              child: const Text('Done'),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ],
        );
      },
    );
  }
}