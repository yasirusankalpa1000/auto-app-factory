import 'package:flutter/material.dart';

void main() {
  runApp(const ClipHUDApp());
}

class ClipHUDApp extends StatelessWidget {
  const ClipHUDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClipHUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F0E17),
      ),
      home: const ClipHUDHomeScreen(),
    );
  }
}

class ClipHUDHomeScreen extends StatefulWidget {
  const ClipHUDHomeScreen({super.key});

  @override
  State<ClipHUDHomeScreen> createState() => _ClipHUDHomeScreenState();
}

class _ClipHUDHomeScreenState extends State<ClipHUDHomeScreen> {
  int _activeTabIndex = 0;
  bool _overlayServiceEnabled = true;
  bool _notificationActive = true;
  bool _autoCleanUrlEnabled = true;

  // Floating Overlay Bubble Position
  double _bubbleX = 20.0;
  double _bubbleY = 180.0;
  bool _isHudExpanded = false;

  // Clipboard & Copilot Data
  final List<String> _clipStack = [
    'https://shop.com/product/10293?utm_source=facebook&utm_medium=cpc&ref=affiliate_882',
    'Special Discount Code: SAVE20NOW',
    'LKR 14,500 - Estimated delivery by Friday',
  ];

  // Notes state
  final List<Map<String, String>> _stickyNotes = [
    {'title': 'Grocery List Snippet', 'body': 'Milk, Eggs, Wholewheat Bread, Coffee', 'color': 'amber'},
    {'title': 'Meeting Point', 'body': '3rd Floor Conference Room B @ 2:30 PM', 'color': 'teal'},
  ];

  // Comparison Tool State
  final TextEditingController _compTextA = TextEditingController(text: 'Option A: \$120.00 - Standard Shipping included with 1 Year Warranty.');
  final TextEditingController _compTextB = TextEditingController(text: 'Option B: \$115.00 - Express Shipping \$10 extra with 6 Months Warranty.');

  // URL Cleaner Input
  final TextEditingController _urlInputController = TextEditingController(
    text: 'https://store.example.lk/item/99201?utm_campaign=summer_sale&utm_source=ig&tracking_id=xyz987',
  );
  String _cleanedUrlResult = '';

  @override
  void initState() {
    super.initState();
    _cleanCurrentUrl();
  }

  void _cleanCurrentUrl() {
    String original = _urlInputController.text.trim();
    if (original.contains('?')) {
      setState(() {
        _cleanedUrlResult = original.split('?')[0];
      });
    } else {
      setState(() {
        _cleanedUrlResult = original;
      });
    }
  }

  void _addNewClip(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _clipStack.insert(0, text.trim());
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Added to ClipHUD Stack!'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _addStickyNote(String title, String body) {
    if (title.trim().isEmpty) return;
    setState(() {
      _stickyNotes.add({'title': title, 'body': body, 'color': 'purple'});
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Main Navigation Screen Content
          SafeArea(
            child: Column(
              children: [
                _buildTopAppBar(),
                _buildSystemPermissionBanner(),
                Expanded(
                  child: IndexedStack(
                    index: _activeTabIndex,
                    children: [
                      _buildOverlayControlTab(),
                      _buildMultiClipTab(),
                      _buildComparatorTab(),
                      _buildStickyNotesTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Simulated Interactive Floating Overlay HUD Bubble
          if (_overlayServiceEnabled)
            Positioned(
              left: _bubbleX,
              top: _bubbleY,
              child: GestureDetectWidget(
                onPanUpdate: (details) {
                  setState(() {
                    _bubbleX = (_bubbleX + details.delta.dx).clamp(10.0, screenSize.width - 70.0);
                    _bubbleY = (_bubbleY + details.delta.dy).clamp(50.0, screenSize.height - 120.0);
                  });
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isHudExpanded = !_isHudExpanded;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Colors.deepPurpleAccent, Colors.tealAccent],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.tealAccent.withOpacity(0.4),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          _isHudExpanded ? Icons.close : Icons.layers,
                          color: Colors.black,
                          size: 26,
                        ),
                      ),
                    ),
                    if (_isHudExpanded)
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        width: 220,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1B2E),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.deepPurpleAccent, width: 1.5),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black87,
                              blurRadius: 15,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'ClipHUD Copilot',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.tealAccent,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'ACTIVE',
                                    style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.black),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(color: Colors.white70, height: 16),
                            _buildHudActionButton(
                              icon: Icons.cleaning_services,
                              label: 'Clean URL Tracker',
                              onTap: () {
                                _cleanCurrentUrl();
                                setState(() {
                                  _activeTabIndex = 1;
                                  _isHudExpanded = false;
                                });
                              },
                            ),
                            _buildHudActionButton(
                              icon: Icons.compare_arrows,
                              label: 'Quick Compare',
                              onTap: () {
                                setState(() {
                                  _activeTabIndex = 2;
                                  _isHudExpanded = false;
                                });
                              },
                            ),
                            _buildHudActionButton(
                              icon: Icons.add_comment,
                              label: 'New Sticky Note',
                              onTap: () {
                                setState(() {
                                  _activeTabIndex = 3;
                                  _isHudExpanded = false;
                                });
                              },
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Stack Items: ${_clipStack.length}',
                              style: const TextStyle(fontSize: 10, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _activeTabIndex,
        onTap: (idx) => setState(() => _activeTabIndex = idx),
        backgroundColor: const Color(0xFF161524),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarViewItem(icon: Icon(Icons.tune), label: 'HUD Center'),
          BottomNavigationBarViewItem(icon: Icon(Icons.layers), label: 'Multi-Clip'),
          BottomNavigationBarViewItem(icon: Icon(Icons.compare_arrows), label: 'Compare'),
          BottomNavigationBarViewItem(icon: Icon(Icons.sticky_note_2), label: 'Sticky Notes'),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: const Color(0xFF161524),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.deepPurpleAccent.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.bolt, color: Colors.tealAccent, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'ClipHUD Overlay Copilot',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Real-time Screen & Clipboard Utility',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              _notificationActive ? Icons.notifications_active : Icons.notifications_off,
              color: _notificationActive ? Colors.tealAccent : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _notificationActive = !_notificationActive;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(_notificationActive
                      ? 'System Notification Bar Enabled'
                      : 'Notification Bar Disabled'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSystemPermissionBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFF241E38),
      child: Row(
        children: [
          const Icon(Icons.security, size: 16, color: Colors.amber),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Permissions: Display Over Apps & Notification Active',
              style: TextStyle(fontSize: 11, color: Colors.amber),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Switch(
            value: _overlayServiceEnabled,
            activeColor: Colors.tealAccent,
            onChanged: (val) {
              setState(() {
                _overlayServiceEnabled = val;
              });
            },
          ),
        ],
      ),
    );
  }

  // --- TAB 1: HUD CONTROL CENTER ---
  Widget _buildOverlayControlTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating HUD Status',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1B2E),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.circle,
                          size: 12,
                          color: _overlayServiceEnabled ? Colors.green : Colors.red,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _overlayServiceEnabled ? 'Overlay Service Running' : 'Overlay Service Paused',
                          style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _overlayServiceEnabled ? Colors.redAccent.withOpacity(0.2) : Colors.tealAccent,
                        foregroundColor: _overlayServiceEnabled ? Colors.redAccent : Colors.black,
                      ),
                      onPressed: () {
                        setState(() {
                          _overlayServiceEnabled = !_overlayServiceEnabled;
                        });
                      },
                      child: Text(_overlayServiceEnabled ? 'Disable' : 'Enable HUD'),
                    ),
                  ],
                ),
                const Divider(color: Colors.white70, height: 24),
                const Text(
                  'The ClipHUD bubble stays on top of all apps (WhatsApp, Chrome, Shopping). Drag it anywhere to quickly inspect copied links or create floating notes.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Smart Automation Settings',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1E1B2E),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Auto-Strip Tracking Parameters', style: TextStyle(fontSize: 14, color: Colors.white)),
                  subtitle: const Text('Automatically clean links copied to clipboard', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  value: _autoCleanUrlEnabled,
                  activeColor: Colors.tealAccent,
                  onChanged: (val) => setState(() => _autoCleanUrlEnabled = val),
                ),
                const Divider(color: Colors.white70, height: 1),
                SwitchListTile(
                  title: const Text('Persistent Notification Bar', style: TextStyle(fontSize: 14, color: Colors.white)),
                  subtitle: const Text('Quick actions in phone notification tray', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  value: _notificationActive,
                  activeColor: Colors.tealAccent,
                  onChanged: (val) => setState(() => _notificationActive = val),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Quick Stats & Daily Engagement',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Clips Cleaned', '48 Items', Icons.cleaning_services, Colors.tealAccent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard('Time Saved', '22 Mins', Icons.timer, Colors.amber),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- TAB 2: MULTI-CLIPBOARD & URL CLEANER ---
  Widget _buildMultiClipTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart URL Tracker Cleaner',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text(
            'Paste any link containing unwanted tracking tags (utm_source, ref, tracking_id) to get a clean, safe link instantly.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlInputController,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: InputDecoration(
              labelText: 'Paste Link with Tracking Tags',
              labelStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFF1E1B2E),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.white70),
              ),
              suffixIcon: IconButton(
                icon: const Icon(Icons.cleaning_services, color: Colors.tealAccent),
                onPressed: _cleanCurrentUrl,
              ),
            ),
            onChanged: (v) => _cleanCurrentUrl(),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.tealAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Cleaned Link Result:', style: TextStyle(fontSize: 11, color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  _cleanedUrlResult,
                  style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    ),
                    icon: const Icon(Icons.copy, size: 14),
                    label: const Text('Copy Clean Link', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    onPressed: () {
                      _addNewClip(_cleanedUrlResult);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Multi-Clip Memory Stack',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              TextButton.icon(
                icon: const Icon(Icons.delete_sweep, size: 16, color: Colors.redAccent),
                label: const Text('Clear Stack', style: TextStyle(color: Colors.redAccent, fontSize: 12)),
                onPressed: () {
                  setState(() {
                    _clipStack.clear();
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_clipStack.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1B2E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text('No clips in stack. Copy anything to populate ClipHUD!', style: TextStyle(color: Colors.grey, fontSize: 12)),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _clipStack.length,
              itemBuilder: (context, index) {
                final item = _clipStack[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1B2E),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white70),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.deepPurpleAccent.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Text('${index + 1}', style: const TextStyle(fontSize: 11, color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(fontSize: 12, color: Colors.white),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, size: 18, color: Colors.tealAccent),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Copied to clipboard!'), duration: Duration(seconds: 1)),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, size: 18, color: Colors.grey),
                        onPressed: () {
                          setState(() {
                            _clipStack.removeAt(index);
                          });
                        },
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

  // --- TAB 3: SIDE-BY-SIDE COMPARATOR ---
  Widget _buildComparatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Side-by-Side Context Comparator',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 6),
          const Text(
            'Compare two copied product quotes, specs, or messages without changing apps.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.deepPurple, borderRadius: BorderRadius.circular(6)),
                      child: const Text('Option 1', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _compTextA,
                      maxLines: 6,
                      style: const TextStyle(fontSize: 12, color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF1E1B2E),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.white70),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.teal, borderRadius: BorderRadius.circular(6)),
                      child: const Text('Option 2', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _compTextB,
                      maxLines: 6,
                      style: const TextStyle(fontSize: 12, color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF1E1B2E),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.white70),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1B2E),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.analytics, color: Colors.tealAccent, size: 18),
                    SizedBox(width: 8),
                    Text('Live Quick Insights', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.tealAccent, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Length Diff: ${(_compTextA.text.length - _compTextB.text.length).abs()} characters',
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Matching Words: High similarity detected in price tags and warranty keywords.',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- TAB 4: FLOATING STICKY NOTES ---
  Widget _buildStickyNotesTab() {
    final titleController = TextEditingController();
    final bodyController = TextEditingController();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Active Floating Sticky Notes',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  foregroundColor: Colors.black,
                ),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add Note', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      backgroundColor: const Color(0xFF1E1B2E),
                      title: const Text('New Sticky Note', style: TextStyle(color: Colors.white)),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextField(
                            controller: titleController,
                            style: const TextStyle(color: Colors.white),
                            decoration: const InputDecoration(
                              labelText: 'Title',
                              labelStyle: TextStyle(color: Colors.grey),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: bodyController,
                            maxLines: 3,
                            style: const TextStyle(color: Colors.white),
                            decoration: const InputDecoration(
                              labelText: 'Content Snippet',
                              labelStyle: TextStyle(color: Colors.grey),
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent, foregroundColor: Colors.black),
                          onPressed: () {
                            _addStickyNote(titleController.text, bodyController.text);
                            Navigator.pop(ctx);
                          },
                          child: const Text('Save Note'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Keep urgent snippets visible in floating window overlay while using social media or browsing.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.95,
            ),
            itemCount: _stickyNotes.length,
            itemBuilder: (context, index) {
              final note = _stickyNotes[index];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1B2E),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: note['color'] == 'amber' ? Colors.amber : Colors.tealAccent,
                    width: 1.2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            note['title'] ?? 'Note',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: note['color'] == 'amber' ? Colors.amber : Colors.tealAccent,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _stickyNotes.removeAt(index);
                            });
                          },
                          child: const Icon(Icons.close, size: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white70, height: 12),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          note['body'] ?? '',
                          style: const TextStyle(fontSize: 12, color: Colors.white70),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Icon(Icons.push_pin, size: 12, color: Colors.grey),
                        Text('Pinned to Overlay', style: TextStyle(fontSize: 9, color: Colors.grey)),
                      ],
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

  Widget _buildStatCard(String label, String value, IconData icon, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1B2E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white70),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 22),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildHudActionButton({required IconData icon, required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.tealAccent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GestureDetectWidget extends StatelessWidget {
  final Widget child;
  final Function(DragUpdateDetails) onPanUpdate;

  const GestureDetectWidget({super.key, required this.child, required this.onPanUpdate});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: onPanUpdate,
      child: child,
    );
  }
}

class BottomNavigationBarViewItem extends BottomNavigationBarItem {
  const BottomNavigationBarViewItem({required Widget icon, required String label})
      : super(icon: icon, label: label);
}