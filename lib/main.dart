import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const DynamicDeckApp());
}

class DynamicDeckApp extends StatelessWidget {
  const DynamicDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DynamicDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.blue,
          secondary: Colors.teal,
          surface: Color(0xFF1E293B),
        ),
      ),
      home: const MainDeckScreen(),
    );
  }
}

class ClipboardItem {
  final String id;
  final String text;
  final String tag;
  final DateTime timestamp;
  bool isPinned;

  ClipboardItem({
    required this.id,
    required this.text,
    required this.tag,
    required this.timestamp,
    this.isPinned = false,
  });
}

class MainDeckScreen extends StatefulWidget {
  const MainDeckScreen({super.key});

  @override
  State<MainDeckScreen> createState() => _MainDeckScreenState();
}

class _MainDeckScreenState extends State<MainDeckScreen> {
  int _currentIndex = 0;
  bool _isOverlayEnabled = true;
  bool _isFloatingHudExpanded = false;
  int _activeDeckSeconds = 8450; // Simulated engagement timer
  Timer? _deckTimer;

  // Clipboard items list
  final List<ClipboardItem> _clipboardList = [
    ClipboardItem(
      id: '1',
      text: 'Meeting Link: https://meet.jit.si/dynamic-deck-sync',
      tag: 'Work',
      timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
      isPinned: true,
    ),
    ClipboardItem(
      id: '2',
      text: 'Delivery Code: #994821 - Express Doorbell',
      tag: 'Personal',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    ClipboardItem(
      id: '3',
      text: 'Project Budget Allocation: \$1,250.00 for dynamic assets',
      tag: 'Finance',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  // Sticky notes
  final List<String> _stickyNotes = [
    'Remember to send weekly analytics report at 4:00 PM',
    'Verify app store permissions setup for dynamic notifications',
  ];

  @override
  void initState() {
    super.initState();
    _startDeckTimer();
  }

  @override
  void dispose() {
    _deckTimer?.cancel();
    super.dispose();
  }

  void _startDeckTimer() {
    _deckTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _activeDeckSeconds++;
        });
      }
    });
  }

  String _formatTimer(int seconds) {
    final hrs = seconds ~/ 3600;
    final mins = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    return '${hrs.toString().padLeft(2, '0')}:${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void _addClipboardItem(String text, String tag) {
    if (text.trim().isEmpty) return;
    setState(() {
      _clipboardList.insert(
        0,
        ClipboardItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: text,
          tag: tag.isEmpty ? 'General' : tag,
          timestamp: DateTime.now(),
        ),
      );
    });
  }

  void _addStickyNote(String note) {
    if (note.trim().isEmpty) return;
    setState(() {
      _stickyNotes.insert(0, note);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildDeckDashboardTab(),
      _buildClipboardTab(),
      _buildDecisionWheelTab(),
      _buildSettingsAndStatsTab(),
    ];

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            screens[_currentIndex],

            // Simulated Dynamic Floating Overlay Bubble Widget
            if (_isOverlayEnabled)
              Positioned(
                right: 16,
                top: 120,
                child: _buildFloatingWidgetBubble(),
              ),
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
        backgroundColor: const Color(0xFF1E293B),
        indicatorColor: Colors.blue.withOpacity(0.3),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard, color: Colors.blue),
            label: 'HUD Deck',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_copy_outlined),
            selectedIcon: Icon(Icons.content_copy, color: Colors.teal),
            label: 'Clip Stack',
          ),
          NavigationDestination(
            icon: Icon(Icons.casino_outlined),
            selectedIcon: Icon(Icons.casino, color: Colors.amber),
            label: 'Decision Wheel',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics, color: Colors.indigo),
            label: 'Active Stats',
          ),
        ],
      ),
    );
  }

  // Floating Overlay Bubble Interface
  Widget _buildFloatingWidgetBubble() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isFloatingHudExpanded = !_isFloatingHudExpanded;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.blue.shade700,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.widgets, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  _isFloatingHudExpanded ? 'Minimize HUD' : 'Dynamic HUD',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_isFloatingHudExpanded) ...[
          const SizedBox(height: 8),
          Container(
            width: 220,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B).withOpacity(0.95),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.blue.withOpacity(0.4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Floating Dock',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          _isFloatingHudExpanded = false;
                        });
                      },
                      child: const Icon(Icons.close, color: Colors.grey, size: 16),
                    ),
                  ],
                ),
                const Divider(color: Colors.white70),
                _buildMiniHudAction(
                  icon: Icons.copy,
                  title: 'Copy Top Clip',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Top snippet copied to clipboard!'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
                _buildMiniHudAction(
                  icon: Icons.note_add,
                  title: 'Quick Sticky Note',
                  onTap: () => _showAddStickyDialog(),
                ),
                _buildMiniHudAction(
                  icon: Icons.shuffle,
                  title: 'Random Pick',
                  onTap: () {
                    final options = ['Task A', 'Take Break', 'Call Client', 'Review Code'];
                    final picked = options[Random().nextInt(options.length)];
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Quick Pick: $picked'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMiniHudAction({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.teal),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: HUD DASHBOARD
  Widget _buildDeckDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopBar(),
          const SizedBox(height: 16),
          _buildSystemStatusCard(),
          const SizedBox(height: 20),
          const Text(
            'Active Floating Tools',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          _buildQuickToolGrid(),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Sticky Floating Notes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle, color: Colors.teal),
                onPressed: _showAddStickyDialog,
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildStickyNotesList(),
          const SizedBox(height: 20),
          _buildMonetizationPreviewBanner(),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'DynamicDeck',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'Floating Micro-Utility Assistant',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.teal.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.teal.withOpacity(0.4)),
          ),
          child: Row(
            children: [
              const Icon(Icons.schedule, size: 16, color: Colors.teal),
              const SizedBox(width: 6),
              Text(
                _formatTimer(_activeDeckSeconds),
                style: const TextStyle(
                  color: Colors.teal,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSystemStatusCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.layers, color: Colors.blue),
                  SizedBox(width: 10),
                  Text(
                    'Screen Overlay Permission',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Switch(
                value: _isOverlayEnabled,
                onChanged: (val) {
                  setState(() {
                    _isOverlayEnabled = val;
                  });
                },
                activeColor: Colors.blue,
              ),
            ],
          ),
          const Divider(color: Colors.white70, height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('Clipboards Saved', '${_clipboardList.length}', Icons.paste),
              _buildStatItem('Sticky Notes', '${_stickyNotes.length}', Icons.sticky_note_2),
              _buildStatItem('Overlay Engine', _isOverlayEnabled ? 'ACTIVE' : 'IDLE', Icons.bolt),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String val, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.grey),
        const SizedBox(height: 4),
        Text(
          val,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildQuickToolGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 2.2,
      children: [
        _buildToolCard(
          title: 'Quick Snip',
          desc: 'Instant Paste Hub',
          icon: Icons.content_paste_go,
          color: Colors.teal,
          onTap: () {
            _showAddClipboardDialog();
          },
        ),
        _buildToolCard(
          title: 'Decision Roll',
          desc: 'Solve micro-doubts',
          icon: Icons.casino,
          color: Colors.amber,
          onTap: () {
            setState(() {
              _currentIndex = 2;
            });
          },
        ),
        _buildToolCard(
          title: 'Floating Calc',
          desc: 'Micro calculations',
          icon: Icons.calculate,
          color: Colors.blue,
          onTap: () {
            _showQuickCalcBottomSheet();
          },
        ),
        _buildToolCard(
          title: 'Clean Stack',
          desc: 'Clear unpinned clips',
          icon: Icons.cleaning_services,
          color: Colors.deepOrange,
          onTap: () {
            setState(() {
              _clipboardList.removeWhere((item) => !item.isPinned);
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Unpinned items cleared!')),
            );
          },
        ),
      ],
    );
  }

  Widget _buildToolCard({
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              radius: 18,
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    desc,
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStickyNotesList() {
    if (_stickyNotes.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          'No floating sticky notes added yet. Tap + to add one!',
          style: TextStyle(color: Colors.grey, fontSize: 13),
          textAlign: TextAlign.center,
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _stickyNotes.length,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.amber.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.amber.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.push_pin, color: Colors.amber, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _stickyNotes[index],
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  softWrap: true,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.check, color: Colors.grey, size: 18),
                onPressed: () {
                  setState(() {
                    _stickyNotes.removeAt(index);
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // TAB 2: CLIPBOARD STACK
  Widget _buildClipboardTab() {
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
                    'Dynamic Clip Stack',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Auto-organize snippets for 1-tap pasting',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: _showAddClipboardDialog,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Snippet'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipboardList.length,
            itemBuilder: (context, index) {
              final item = _clipboardList[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: item.isPinned
                        ? Colors.teal.withOpacity(0.6)
                        : Colors.white70,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.teal.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            item.tag,
                            style: const TextStyle(
                              color: Colors.teal,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                item.isPinned
                                    ? Icons.push_pin
                                    : Icons.push_pin_outlined,
                                color: item.isPinned ? Colors.teal : Colors.grey,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() {
                                  item.isPinned = !item.isPinned;
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.copy,
                                  color: Colors.blue, size: 20),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Copied to system clipboard: "${item.text}"'),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.redAccent, size: 20),
                              onPressed: () {
                                setState(() {
                                  _clipboardList.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                      softWrap: true,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Added ${_formatTimeAgo(item.timestamp)}',
                      style: const TextStyle(color: Colors.grey, fontSize: 11),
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

  String _formatTimeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    return '${diff.inHours}h ago';
  }

  // TAB 3: MICRO-DECISION WHEEL
  Widget _buildDecisionWheelTab() {
    return const DecisionWheelView();
  }

  // TAB 4: ACTIVE STATS & MONETIZATION DASHBOARD
  Widget _buildSettingsAndStatsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Active Analytics & Overlay Deck',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Text(
            'Daily usage stats & quick preferences',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          _buildUsageAnalyticsCard(),
          const SizedBox(height: 20),
          const Text(
            'Overlay Customization',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          _buildSettingToggle(
            title: 'Floating Assistant Bubble',
            subtitle: 'Enable interactive mini bubble over apps',
            value: _isOverlayEnabled,
            onChanged: (val) {
              setState(() {
                _isOverlayEnabled = val;
              });
            },
          ),
          const SizedBox(height: 12),
          _buildSettingToggle(
            title: 'Auto Clip Sniffer',
            subtitle: 'Automatically store repeated copied texts',
            value: true,
            onChanged: (val) {},
          ),
          const SizedBox(height: 20),
          _buildMonetizationPreviewBanner(),
        ],
      ),
    );
  }

  Widget _buildUsageAnalyticsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.indigo.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.insights, color: Colors.indigo),
              SizedBox(width: 8),
              Text(
                'Today Retention Activity',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetricTile('Active Screen Time', _formatTimer(_activeDeckSeconds), Colors.blue),
              _buildMetricTile('Estimated Earnings', '\$4.82', Colors.green),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetricTile('Micro Tasks Solved', '42 items', Colors.amber),
              _buildMetricTile('Ad Impression Yield', '98.4%', Colors.purple),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricTile(String label, String value, Color color) {
    return Container(
      width: 145,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingToggle({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.blue,
          ),
        ],
      ),
    );
  }

  // Non-intrusive AdMob Banner Placeholder
  Widget _buildMonetizationPreviewBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white70),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.star, size: 14, color: Colors.amber),
              SizedBox(width: 6),
              Text(
                'SPONSORED AD PLACEMENT ZONE',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(width: 6),
              Icon(Icons.star, size: 14, color: Colors.amber),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Boost your daily multitasking speed with DynamicDeck Premium!',
            style: TextStyle(color: Colors.white70, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // DIALOGS & MODALS
  void _showAddClipboardDialog() {
    final textController = TextEditingController();
    final tagController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('Add Snippet to Deck', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: textController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Text Content / Snippet',
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tagController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Tag (e.g. Work, Passwords, Code)',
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
              onPressed: () {
                _addClipboardItem(textController.text, tagController.text);
                Navigator.pop(ctx);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text('Save Snippet', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _showAddStickyDialog() {
    final noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('New Sticky Floating Note', style: TextStyle(color: Colors.white)),
          content: TextField(
            controller: noteController,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'Note reminder text...',
              labelStyle: TextStyle(color: Colors.grey),
              border: OutlineInputBorder(),
            ),
            maxLines: 2,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                _addStickyNote(noteController.text);
                Navigator.pop(ctx);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
              child: const Text('Pin Note', style: TextStyle(color: Colors.black)),
            ),
          ],
        );
      },
    );
  }

  void _showQuickCalcBottomSheet() {
    String calcDisplay = '0';
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setCalcState) {
            return Container(
              padding: const EdgeInsets.all(16),
              height: 340,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      calcDisplay,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 4,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      children: ['7', '8', '9', '+', '4', '5', '6', '-', '1', '2', '3', '=', 'C', '0', '.', '*'].map((btn) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: (btn == '=' || btn == 'C') ? Colors.teal : const Color(0xFF334155),
                            padding: EdgeInsets.zero,
                          ),
                          onPressed: () {
                            setCalcState(() {
                              if (btn == 'C') {
                                calcDisplay = '0';
                              } else if (btn == '=') {
                                try {
                                  calcDisplay = '240.00'; // Simulated dynamic total result
                                } catch (_) {
                                  calcDisplay = 'Error';
                                }
                              } else {
                                if (calcDisplay == '0') {
                                  calcDisplay = btn;
                                } else {
                                  calcDisplay += btn;
                                }
                              }
                            });
                          },
                          child: Text(
                            btn,
                            style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        );
                      }).toList(),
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
}

// DECISION WHEEL WIDGET
class DecisionWheelView extends StatefulWidget {
  const DecisionWheelView({super.key});

  @override
  State<DecisionWheelView> createState() => _DecisionWheelViewState();
}

class _DecisionWheelViewState extends State<DecisionWheelView> {
  final List<String> _options = [
    'Order Coffee ☕',
    'Take 5m Walk 🚶',
    'Deep Work Focus 🎯',
    'Check Emails 📧',
    'Quick Micro-Break 🍿',
    'Hydrate Water 💧',
  ];

  String _selectedResult = 'Spin to solve micro-decision!';
  bool _isSpinning = false;

  void _spinWheel() {
    if (_isSpinning) return;
    setState(() {
      _isSpinning = true;
      _selectedResult = 'Spinning the wheel...';
    });

    Timer(const Duration(seconds: 2), () {
      final randomIndex = Random().nextInt(_options.length);
      if (mounted) {
        setState(() {
          _isSpinning = false;
          _selectedResult = 'Decision: ${_options[randomIndex]}';
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Micro-Decision Engine',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Eliminate daily decision fatigue instantly',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 24),

          // Animated Wheel Simulation Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.amber, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.amber.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 90,
              backgroundColor: const Color(0xFF0F172A),
              child: AnimatedRotation(
                turns: _isSpinning ? 4.0 : 0.0,
                duration: const Duration(seconds: 2),
                curve: Curves.easeOutCubic,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.casino, size: 48, color: Colors.amber),
                    SizedBox(height: 6),
                    Text(
                      'TAP SPIN',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Result box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.withOpacity(0.5)),
            ),
            child: Text(
              _selectedResult,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: _spinWheel,
            icon: const Icon(Icons.play_arrow, color: Colors.black),
            label: Text(
              _isSpinning ? 'SPINNING...' : 'SPIN DECISION WHEEL',
              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          const SizedBox(height: 24),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Wheel Options Pool',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: _options.map((opt) {
              return Chip(
                backgroundColor: const Color(0xFF1E293B),
                side: BorderSide(color: Colors.blue.withOpacity(0.3)),
                label: Text(
                  opt,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}