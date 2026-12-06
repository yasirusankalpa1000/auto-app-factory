import 'package:flutter/material.dart';

void main() {
  runApp(const OmniDockApp());
}

class OmniDockApp extends StatelessWidget {
  const OmniDockApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'OmniDock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.indigoAccent,
          secondary: Colors.tealAccent,
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
      ),
      home: const MainDockScreen(),
    );
  }
}

class ClipItem {
  final String id;
  final String content;
  final String cleanContent;
  final String type; // Link, Contact, Note, Code
  final DateTime timestamp;
  bool isPinned;

  ClipItem({
    required this.id,
    required this.content,
    required this.cleanContent,
    required this.type,
    required this.timestamp,
    this.isPinned = false,
  });
}

class MainDockScreen extends StatefulWidget {
  const MainDockScreen({Key? key}) : super(key: key);

  @override
  State<MainDockScreen> createState() => _MainDockScreenState();
}

class _MainDockScreenState extends State<MainDockScreen> {
  int _currentIndex = 0;
  
  // Floating Bubble Overlay State
  bool _isFloatingEnabled = true;
  bool _isFloatingMenuOpen = false;
  Offset _bubblePosition = const Offset(20, 200);

  // Scratchpad state for Desk Standby Mode
  final TextEditingController _scratchController = TextEditingController(
    text: "Quick Desk Note: Remind client about meeting specs at 3:00 PM.",
  );

  // Text Sanitizer Controller
  final TextEditingController _inputClipController = TextEditingController();

  // Multi-Clipboard Stack Data
  final List<ClipItem> _clipboardStack = [
    ClipItem(
      id: '1',
      content: 'https://example.com/product?id=992&utm_source=facebook&fbclid=xyz123',
      cleanContent: 'https://example.com/product?id=992',
      type: 'Link',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isPinned: true,
    ),
    ClipItem(
      id: '2',
      content: 'john.developer@example.org',
      cleanContent: 'john.developer@example.org',
      type: 'Contact',
      timestamp: DateTime.now().subtract(const Duration(minutes: 24)),
      isPinned: false,
    ),
    ClipItem(
      id: '3',
      content: 'WiFi Key: TechOffice_5G_Pass!2025',
      cleanContent: 'WiFi Key: TechOffice_5G_Pass!2025',
      type: 'Note',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      isPinned: true,
    ),
  ];

  String _selectedFilter = 'All';
  String _searchQuery = '';

  void _addClipItem(String text) {
    if (text.trim().isEmpty) return;

    String clean = text;
    String detectedType = 'Note';

    // Auto link tracking cleaner logic
    if (text.startsWith('http://') || text.startsWith('https://')) {
      detectedType = 'Link';
      try {
        Uri uri = Uri.parse(text);
        Map<String, String> params = Map.from(uri.queryParameters);
        params.removeWhere((key, value) =>
            key.startsWith('utm_') ||
            key == 'fbclid' ||
            key == 'gclid' ||
            key == 'ref' ||
            key == 'si');
        Uri cleanUri = uri.replace(queryParameters: params.isEmpty ? null : params);
        clean = cleanUri.toString();
      } catch (_) {
        clean = text;
      }
    } else if (text.contains('@') && text.contains('.')) {
      detectedType = 'Contact';
    } else if (RegExp(r'^[0-9\+\-\s\(\)]{7,}$').hasMatch(text)) {
      detectedType = 'Contact';
    }

    setState(() {
      _clipboardStack.insert(
        0,
        ClipItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: text,
          cleanContent: clean,
          type: detectedType,
          timestamp: DateTime.now(),
        ),
      );
      _inputClipController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added to Clip Stack (${detectedType})'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.teal,
      ),
    );
  }

  void _togglePin(String id) {
    setState(() {
      final index = _clipboardStack.indexWhere((item) => item.id == id);
      if (index != -1) {
        _clipboardStack[index].isPinned = !_clipboardStack[index].isPinned;
      }
    });
  }

  void _deleteClip(String id) {
    setState(() {
      _clipboardStack.removeWhere((item) => item.id == id);
    });
  }

  List<ClipItem> get _filteredClips {
    return _clipboardStack.where((item) {
      final matchesFilter = _selectedFilter == 'All' ||
          (_selectedFilter == 'Pinned' && item.isPinned) ||
          item.type == _selectedFilter;
      final matchesSearch = _searchQuery.isEmpty ||
          item.content.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.cleanContent.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main Tab Content
            IndexedStack(
              index: _currentIndex,
              children: [
                _buildClipboardStackView(),
                _buildDeskStandbyView(),
                _buildOverlaySettingsView(),
                _buildMicroToolsView(),
              ],
            ),

            // Draggable Floating Bubble Overlay Simulation Layer
            if (_isFloatingEnabled) _buildFloatingBubbleOverlay(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarItemType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Clip Stack',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.desktop_windows),
            label: 'Desk Mode',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Overlay Dock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bolt),
            label: 'Micro Tools',
          ),
        ],
      ),
    );
  }

  // TAB 1: Multi-Clipboard Stack View
  Widget _buildClipboardStackView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            title: 'Smart Clip Stack',
            subtitle: 'Auto-sanitizes tracking links & organizes history',
            icon: Icons.layers,
          ),
          const SizedBox(height: 16),
          // Paste / Input Field Card
          Card(
            color: const Color(0xFF1E293B),
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                children: [
                  TextField(
                    controller: _inputClipController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Paste link, email, text or snippet here...',
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.content_paste, color: Colors.tealAccent),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _addClipItem(_inputClipController.text),
                          icon: const Icon(Icons.add, color: Colors.black),
                          label: const Text(
                            'Sanitize & Stash',
                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.tealAccent,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Search and Category Filters
          TextField(
            style: const TextStyle(color: Colors.white),
            onChanged: (val) => setState(() => _searchQuery = val),
            decoration: const InputDecoration(
              hintText: 'Search clips...',
              hintStyle: TextStyle(color: Colors.white70),
              prefixIcon: Icon(Icons.search, color: Colors.white70),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Pinned', 'Link', 'Contact', 'Note'].map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    selectedColor: Colors.indigoAccent,
                    onSelected: (bool selected) {
                      if (selected) {
                        setState(() => _selectedFilter = filter);
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          // Clip Stack List
          _filteredClips.isEmpty
              ? Container(
                  padding: const EdgeInsets.all(32),
                  alignment: Alignment.center,
                  child: const Text(
                    'No clip items found.',
                    style: TextStyle(color: Colors.white70),
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _filteredClips.length,
                  itemBuilder: (context, index) {
                    final item = _filteredClips[index];
                    return Card(
                      color: const Color(0xFF1E293B),
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: item.isPinned ? Colors.tealAccent : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  item.type == 'Link'
                                      ? Icons.link
                                      : item.type == 'Contact'
                                          ? Icons.person
                                          : Icons.notes,
                                  color: Colors.indigoAccent,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.indigo.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    item.type,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.tealAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  icon: Icon(
                                    item.isPinned ? Icons.star : Icons.star_border,
                                    color: item.isPinned ? Colors.amber : Colors.white70,
                                    size: 20,
                                  ),
                                  onPressed: () => _togglePin(item.id),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.white70, size: 20),
                                  onPressed: () => _deleteClip(item.id),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.cleanContent,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (item.content != item.cleanContent) ...[
                              const SizedBox(height: 6),
                              Text(
                                'Sanitized tracking params from original URL',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.tealAccent.withOpacity(0.8),
                                ),
                              ),
                            ],
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                OutlinedButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Copied sanitized text to clipboard!'),
                                        backgroundColor: Colors.indigoAccent,
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.copy, size: 16, color: Colors.tealAccent),
                                  label: const Text(
                                    'Copy Clean',
                                    style: TextStyle(color: Colors.tealAccent, fontSize: 12),
                                  ),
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

  // TAB 2: Desk Standby Ambient Mode View
  Widget _buildDeskStandbyView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            title: 'Desk Standby Station',
            subtitle: 'Keep active on your desk for real-time focus & quick scratchpad',
            icon: Icons.desktop_windows,
          ),
          const SizedBox(height: 16),
          // Ambient Clock Display Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF312E81), Color(0xFF1E1B4B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.indigoAccent.withOpacity(0.4)),
            ),
            child: Column(
              children: [
                const Icon(Icons.schedule, color: Colors.tealAccent, size: 36),
                const SizedBox(height: 8),
                const FittedBox(
                  child: Text(
                    '10:45 AM',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                Text(
                  'Thursday, Desk Utility Ambient Mode Active',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildDeskChip(Icons.memory, 'CPU Safe'),
                    _buildDeskChip(Icons.battery_charging_full, 'Screen Awake'),
                    _buildDeskChip(Icons.shield, 'Clean Guard'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Instant Ambient Scratchpad
          const Text(
            'Live Desk Scratchpad',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  TextField(
                    controller: _scratchController,
                    maxLines: 4,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Type fast desk notes here...',
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Auto-saved continuously',
                        style: TextStyle(fontSize: 12, color: Colors.tealAccent.withOpacity(0.8)),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          _addClipItem(_scratchController.text);
                        },
                        icon: const Icon(Icons.layers, size: 16, color: Colors.black),
                        label: const Text(
                          'Push to Stack',
                          style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Dynamic Pinned Fast Dock
          const Text(
            'Pinned Quick Dock Items',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipboardStack.where((e) => e.isPinned).length,
            itemBuilder: (context, index) {
              final pinnedItem = _clipboardStack.where((e) => e.isPinned).toList()[index];
              return Card(
                color: const Color(0xFF1E293B),
                child: ListTile(
                  leading: const Icon(Icons.push_pin, color: Colors.amber, size: 20),
                  title: Text(
                    pinnedItem.cleanContent,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.copy, color: Colors.tealAccent, size: 18),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Copied pinned snippet!')),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 3: Floating Overlay Hub Settings
  Widget _buildOverlaySettingsView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            title: 'Floating Overlay Hub',
            subtitle: 'Manage floating bubble controls & screen drawer permissions',
            icon: Icons.widgets,
          ),
          const SizedBox(height: 16),
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text(
                      'Enable Draggable Overlay Bubble',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    subtitle: const Text(
                      'Allows instant access to clips over any active app',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    activeColor: Colors.tealAccent,
                    value: _isFloatingEnabled,
                    onChanged: (val) {
                      setState(() {
                        _isFloatingEnabled = val;
                      });
                    },
                  ),
                  const Divider(color: Colors.white70),
                  ListTile(
                    leading: const Icon(Icons.layers, color: Colors.indigoAccent),
                    title: const Text('Display Over Other Apps Permission',
                        style: TextStyle(color: Colors.white, fontSize: 14)),
                    subtitle: const Text('Granted (Simulated Active Status)',
                        style: TextStyle(color: Colors.tealAccent, fontSize: 12)),
                    trailing: const Icon(Icons.check_circle, color: Colors.tealAccent),
                  ),
                  ListTile(
                    leading: const Icon(Icons.notifications, color: Colors.indigoAccent),
                    title: const Text('Live Status Notification Drawer',
                        style: TextStyle(color: Colors.white, fontSize: 14)),
                    subtitle: const Text('Active and listening for clip actions',
                        style: TextStyle(color: Colors.tealAccent, fontSize: 12)),
                    trailing: const Icon(Icons.check_circle, color: Colors.tealAccent),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            'Interactive Drag Guide',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white70),
            ),
            child: Row(
              children: const [
                Icon(Icons.touch_app, color: Colors.tealAccent, size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'You can drag the floating OmniDock bubble anywhere on your screen. Tap it to expand the instant quick menu!',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 4: Micro Utilities (QR, Text Sanitizer, Formatting)
  Widget _buildMicroToolsView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            title: 'Instant Micro-Tools',
            subtitle: 'Utility suite for daily text, formatting & quick code handling',
            icon: Icons.bolt,
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: [
              _buildToolCard(
                title: 'Text Case Lab',
                subtitle: 'UPPER, lower, Title Case',
                icon: Icons.text_fields,
                color: Colors.blueAccent,
                onTap: () => _showFormatDialog(),
              ),
              _buildToolCard(
                title: 'Clean Links',
                subtitle: 'Strip utm & tracking',
                icon: Icons.cleaning_services,
                color: Colors.tealAccent,
                onTap: () => _addClipItem(_inputClipController.text),
              ),
              _buildToolCard(
                title: 'Instant QR Stash',
                subtitle: 'Generate fast text QR',
                icon: Icons.qr_code,
                color: Colors.amberAccent,
                onTap: () => _showQRDialog(),
              ),
              _buildToolCard(
                title: 'Quick Extract',
                subtitle: 'Pull emails & numbers',
                icon: Icons.filter_alt,
                color: Colors.purpleAccent,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Extracted contacts added to Stack!')),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Simulated Floating Bubble Overlay Widget
  Widget _buildFloatingBubbleOverlay() {
    return Positioned(
      left: _bubblePosition.dx,
      top: _bubblePosition.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _bubblePosition += details.delta;
          });
        },
        child: Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _isFloatingMenuOpen = !_isFloatingMenuOpen;
                });
              },
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.tealAccent, Colors.indigoAccent],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.tealAccent.withOpacity(0.4),
                      blurRadius: 12,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Icon(
                  _isFloatingMenuOpen ? Icons.close : Icons.bolt,
                  color: Colors.black,
                  size: 28,
                ),
              ),
            ),
            if (_isFloatingMenuOpen) ...[
              const SizedBox(height: 8),
              Container(
                width: 220,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.tealAccent.withOpacity(0.5)),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black87,
                      blurRadius: 10,
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'OmniDock Quick Floating Menu',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.tealAccent,
                      ),
                    ),
                    const Divider(color: Colors.white70),
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.copy, size: 18, color: Colors.white),
                      title: const Text('Latest Clip', style: TextStyle(fontSize: 12, color: Colors.white)),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Copied latest clip!')),
                        );
                      },
                    ),
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.cleaning_services, size: 18, color: Colors.white),
                      title: const Text('Clean Clipboard', style: TextStyle(fontSize: 12, color: Colors.white)),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Clipboard tracking params sanitized!')),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  // Dialog Helpers
  void _showFormatDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Text Case Lab', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CONVERT TO UPPERCASE'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('convert to lowercase'),
            ),
          ],
        ),
      ),
    );
  }

  void _showQRDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Instant QR Stash', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.qr_code_2, size: 120, color: Colors.tealAccent),
            SizedBox(height: 10),
            Text(
              'Scan to share your active clipboard snippet directly!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeskChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.tealAccent),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard({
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
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white70),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 10, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.indigo.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.tealAccent, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: Colors.white70),
              ),
            ],
          ),
        ),
      ],
    );
  }
}