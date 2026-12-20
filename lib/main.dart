import 'package:flutter/material.dart';

void main() {
  runApp(const ClipFloatApp());
}

class ClipFloatApp extends StatelessWidget {
  const ClipFloatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClipFloat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class ClipItem {
  final String id;
  final String content;
  final String category; // 'URL', 'OTP', 'Phone', 'Snippet'
  final DateTime timestamp;
  bool isPinned;

  ClipItem({
    required this.id,
    required this.content,
    required this.category,
    required this.timestamp,
    this.isPinned = false,
  });
}

class QuickNote {
  final String id;
  final String title;
  final String body;
  final Color color;

  QuickNote({
    required this.id,
    required this.title,
    required this.body,
    required this.color,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  // Master Permissions / Overlay Toggles
  bool _overlayEnabled = true;
  bool _notificationActive = true;
  bool _autoDetectClipboard = true;
  bool _floatingCalcEnabled = false;

  // Floating Bubble Simulated Position
  Offset _bubblePosition = const Offset(280, 420);
  bool _isBubbleExpanded = false;

  // Stats & Retention Metrics
  int _timeSavedMinutes = 34;
  int _clipsProcessedToday = 19;
  int _dailyStreakDays = 7;

  // Data Store
  final List<ClipItem> _clips = [
    ClipItem(
      id: '1',
      content: 'https://flutter.dev/docs/deployment/android',
      category: 'URL',
      timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
      isPinned: true,
    ),
    ClipItem(
      id: '2',
      content: 'Your verification OTP code is 849201',
      category: 'OTP',
      timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
    ClipItem(
      id: '3',
      content: '+1 (555) 019-2834',
      category: 'Phone',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    ClipItem(
      id: '4',
      content: 'Invoice Ref #9928 - Pending Approval',
      category: 'Snippet',
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
    ),
  ];

  final List<QuickNote> _notes = [
    QuickNote(
      id: 'n1',
      title: 'Grocery Items',
      body: 'Milk, Almonds, Coffee Beans, Protein Bars',
      color: Colors.amber,
    ),
    QuickNote(
      id: 'n2',
      title: 'Meeting Pins',
      body: 'Discuss Q3 monetization & AdMob integration',
      color: Colors.teal,
    ),
  ];

  // Quick Calculator State inside overlay preview
  String _calcDisplay = '0';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main Body Tabs
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                _buildDashboardTab(),
                _buildClipboardStackerTab(),
                _buildFloatingNotesTab(),
                _buildAnalyticsRetentionTab(),
              ],
            ),
          ),

          // Floating Bubble Assistant Visual Overlay Simulator
          if (_overlayEnabled) _buildInteractiveFloatingBubble(context),

          // Heads-up Notification Simulation Bar
          if (_notificationActive) _buildHeadsUpNotificationBar(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        backgroundColor: const Color(0xFF1E293B),
        indicatorColor: Colors.indigo.shade400,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets, color: Colors.white),
            label: 'Overlay',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_paste_outlined),
            selectedIcon: Icon(Icons.content_paste, color: Colors.white),
            label: 'Clip Stack',
          ),
          NavigationDestination(
            icon: Icon(Icons.note_alt_outlined),
            selectedIcon: Icon(Icons.note_alt, color: Colors.white),
            label: 'Floating Notes',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights, color: Colors.white),
            label: 'Impact',
          ),
        ],
      ),
    );
  }

  // ==================== TAB 1: DASHBOARD & OVERLAY CONTROLS ====================
  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderBanner(),
          const SizedBox(height: 20),

          // Status & Permission Quick Switch Card
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _overlayEnabled
                              ? Colors.green.withOpacity(0.2)
                              : Colors.red.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _overlayEnabled ? Icons.layers : Icons.layers_clear,
                          color: _overlayEnabled ? Colors.greenAccent : Colors.redAccent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _overlayEnabled ? 'Overlay Active' : 'Overlay Disabled',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              _overlayEnabled
                                  ? 'Displaying over active apps'
                                  : 'Enable for continuous background support',
                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                              softWrap: true,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _overlayEnabled,
                        activeColor: Colors.tealAccent,
                        onChanged: (val) {
                          setState(() {
                            _overlayEnabled = val;
                          });
                        },
                      )
                    ],
                  ),
                  const Divider(color: Colors.white70, height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildQuickToggleChip(
                        icon: Icons.notifications_active,
                        label: 'Heads-Up Bar',
                        value: _notificationActive,
                        onChanged: (v) => setState(() => _notificationActive = v),
                      ),
                      _buildQuickToggleChip(
                        icon: Icons.content_copy,
                        label: 'Auto Detect',
                        value: _autoDetectClipboard,
                        onChanged: (v) => setState(() => _autoDetectClipboard = v),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            'Floating Utility Drawer Tools',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),

          // Grid of Quick Actions
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _buildFeatureCard(
                icon: Icons.calculate,
                title: 'Floating Calc',
                subtitle: 'Pop-up widget on screen',
                color: Colors.orangeAccent,
                onTap: () {
                  setState(() {
                    _floatingCalcEnabled = !_floatingCalcEnabled;
                    _isBubbleExpanded = true;
                  });
                },
              ),
              _buildFeatureCard(
                icon: Icons.difference_outlined,
                title: 'OTP Auto-Extractor',
                subtitle: 'Instant code copy badge',
                color: Colors.tealAccent,
                onTap: () => _simulateNewClip('Your verification code is: 593021', 'OTP'),
              ),
              _buildFeatureCard(
                icon: Icons.open_in_browser,
                title: 'Link Bubble',
                subtitle: 'Preview without browser switch',
                color: Colors.lightBlueAccent,
                onTap: () => _simulateNewClip('https://docs.flutter.dev', 'URL'),
              ),
              _buildFeatureCard(
                icon: Icons.add_task,
                title: 'Quick Scratchpad',
                subtitle: 'Instant draft memory',
                color: Colors.purpleAccent,
                onTap: _showAddNoteDialog,
              ),
            ],
          ),

          const SizedBox(height: 20),
          // Live Screen Simulator Help Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo.shade900, Colors.purple.shade900],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.indigo.shade400, width: 0.8),
            ),
            child: Row(
              children: [
                const Icon(Icons.touch_app, color: Colors.amberAccent, size: 36),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Interactive Bubble Preview',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Drag the floating circular icon anywhere on screen to test context-free micro actions!',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildHeaderBanner() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.indigo.shade600,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.bolt, color: Colors.amberAccent, size: 28),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ClipFloat Assistant',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Zero context-switch quick drawer',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade400),
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickToggleChip({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return FilterChip(
      selected: value,
      showCheckmark: false,
      avatar: Icon(
        icon,
        size: 16,
        color: value ? Colors.white : Colors.grey,
      ),
      label: Text(
        label,
        style: TextStyle(
          color: value ? Colors.white : Colors.grey,
          fontSize: 12,
        ),
      ),
      selectedColor: Colors.indigo.shade600,
      backgroundColor: const Color(0xFF0F172A),
      onSelected: onChanged,
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white70),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey, fontSize: 11),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // ==================== TAB 2: CLIPBOARD STACKER ====================
  Widget _buildClipboardStackerTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Clipboard History',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add, color: Colors.tealAccent),
                onPressed: () => _showAddClipDialog(),
                tooltip: 'Add Snippet',
              ),
              IconButton(
                icon: const Icon(Icons.delete_sweep, color: Colors.redAccent),
                onPressed: () {
                  setState(() {
                    _clips.clear();
                  });
                },
                tooltip: 'Clear All',
              ),
            ],
          ),
        ),
        Expanded(
          child: _clips.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.content_paste_off, size: 48, color: Colors.grey),
                      SizedBox(height: 12),
                      Text(
                        'Clipboard stack is empty',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _clips.length,
                  itemBuilder: (context, index) {
                    final clip = _clips[index];
                    return Card(
                      color: const Color(0xFF1E293B),
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile,
                    );
                  },
                ),
        ),
      ],
    );
  }

  // Extension helper for List item
  Widget get ListTile {
    // Return custom item card
    return Padding(
      padding: const EdgeInsets.all(0),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _clips.length,
        itemBuilder: (context, index) {
          final clip = _clips[index];
          return Card(
            color: const Color(0xFF1E293B),
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategoryBadge(clip.category),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          clip.content,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap: true,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${clip.timestamp.hour.toString().padLeft(2, '0')}:${clip.timestamp.minute.toString().padLeft(2, '0')}',
                          style: const TextStyle(color: Colors.grey, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      clip.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                      color: clip.isPinned ? Colors.amberAccent : Colors.grey,
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        clip.isPinned = !clip.isPinned;
                      });
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy, color: Colors.tealAccent, size: 20),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Copied to system clipboard!'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryBadge(String cat) {
    Color bg;
    IconData icon;
    switch (cat) {
      case 'URL':
        bg = Colors.blue;
        icon = Icons.link;
        break;
      case 'OTP':
        bg = Colors.green;
        icon = Icons.lock_clock;
        break;
      case 'Phone':
        bg = Colors.orange;
        icon = Icons.phone;
        break;
      default:
        bg = Colors.purple;
        icon = Icons.short_text;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bg.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: bg, size: 20),
    );
  }

  // ==================== TAB 3: FLOATING NOTES ====================
  Widget _buildFloatingNotesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Persistent Overlay Notes',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _showAddNoteDialog,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('New Note'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo.shade600,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
            ),
            itemCount: _notes.length,
            itemBuilder: (context, idx) {
              final note = _notes[idx];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: note.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: note.color.withOpacity(0.4)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.pin, color: note.color, size: 16),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            note.title,
                            style: TextStyle(
                              color: note.color,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text(
                        note.body,
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                        softWrap: true,
                        overflow: TextOverflow.fade,
                      ),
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

  // ==================== TAB 4: RETENTION & IMPACT METRICS ====================
  Widget _buildAnalyticsRetentionTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily Time Saved & Impact',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          // Main Metric Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade800, Colors.blue.shade900],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.around,
              children: [
                _buildMetricColumn('$_timeSavedMinutes Mins', 'Time Saved Today', Icons.timer),
                Container(height: 40, width: 1, color: Colors.white70),
                _buildMetricColumn('$_clipsProcessedToday Clips', 'Instant Auto-Pastes', Icons.copy_all),
                Container(height: 40, width: 1, color: Colors.white70),
                _buildMetricColumn('$_dailyStreakDays Days', 'Active Streak', Icons.local_fire_department),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Text(
            'Active Overlay System Diagnostics',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),

          _buildDiagnosticRow('System Floating Window Permission', 'Granted', Colors.greenAccent),
          _buildDiagnosticRow('Clipboard Reading Service', 'Active', Colors.greenAccent),
          _buildDiagnosticRow('Notification Listener Access', 'Active', Colors.greenAccent),
          _buildDiagnosticRow('Background Keep-Alive Process', 'Enabled', Colors.tealAccent),

          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Why ClipFloat keeps you faster:',
                  style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold, fontSize: 14),
                ),
                SizedBox(height: 8),
                Text(
                  '• Eliminates over 60+ daily app-switches\n'
                  '• Prevents lost work when navigating away from browser forms\n'
                  '• Instant calculations directly over messaging screens',
                  style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
                  softWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricColumn(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.amberAccent, size: 24),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildDiagnosticRow(String title, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              status,
              style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== INTERACTIVE FLOATING BUBBLE WIDGET ====================
  Widget _buildInteractiveFloatingBubble(BuildContext context) {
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
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Expanded Drawer Card Visualizer
            if (_isBubbleExpanded)
              Container(
                width: 250,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B).withOpacity(0.95),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.tealAccent.withOpacity(0.5), width: 1.5),
                  boxShadow: const [
                    BoxShadow(color: Colors.black87, blurRadius: 10),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'ClipFloat Overlay',
                          style: TextStyle(
                            color: Colors.tealAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        InkWell(
                          onTap: () => setState(() => _isBubbleExpanded = false),
                          child: const Icon(Icons.close, size: 18, color: Colors.white70),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white70),
                    
                    if (_floatingCalcEnabled) ...[
                      // Mini Calculator Overlay Tool
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Text(
                              _calcDisplay,
                              style: const TextStyle(
                                color: Colors.amberAccent,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: ['1', '2', '3', '+', '4', '5', '6', '=', 'C']
                                  .map((key) => InkWell(
                                        onTap: () => _handleCalcInput(key),
                                        child: Container(
                                          width: 36,
                                          height: 30,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: Colors.indigo.shade700,
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            key,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],

                    const Text(
                      'Pinned Clip:',
                      style: TextStyle(color: Colors.grey, fontSize: 11),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _clips.firstWhere((c) => c.isPinned, orElse: () => _clips.first).content,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              padding: const EdgeInsets.symmetric(vertical: 4),
                            ),
                            onPressed: () {
                              _timeSavedMinutes += 2;
                              _clipsProcessedToday += 1;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Auto-pasted into active view!'),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            },
                            child: const Text('Auto-Paste', style: TextStyle(fontSize: 11, color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            // Floating Main Trigger Circle Badge
            FloatingActionButton.small(
              backgroundColor: Colors.tealAccent,
              foregroundColor: Colors.black,
              onPressed: () {
                setState(() {
                  _isBubbleExpanded = !_isBubbleExpanded;
                });
              },
              child: const Icon(Icons.bolt, size: 22),
            ),
          ],
        ),
      ),
    );
  }

  void _handleCalcInput(String key) {
    setState(() {
      if (key == 'C') {
        _calcDisplay = '0';
      } else if (key == '=') {
        _calcDisplay = '42'; // Quick simulated math result
      } else {
        if (_calcDisplay == '0') {
          _calcDisplay = key;
        } else {
          _calcDisplay += key;
        }
      }
    });
  }

  // ==================== HEADS-UP NOTIFICATION SIMULATOR ====================
  Widget _buildHeadsUpNotificationBar() {
    return Positioned(
      top: 10,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B).withOpacity(0.92),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white70),
          boxShadow: const [
            BoxShadow(color: Colors.black87, blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.speed, color: Colors.tealAccent, size: 18),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'ClipFloat Active Bar: 1-Tap Copy Ready',
                style: TextStyle(color: Colors.white, fontSize: 11),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            InkWell(
              onTap: () {
                _simulateNewClip('Quick Note captured from floating bar', 'Snippet');
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade600,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '+ Capture',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== DIALOG HELPERS ====================
  void _simulateNewClip(String text, String category) {
    setState(() {
      _clips.insert(
        0,
        ClipItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: text,
          category: category,
          timestamp: DateTime.now(),
        ),
      );
      _clipsProcessedToday++;
      _timeSavedMinutes += 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Captured ($category): "$text"'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showAddClipDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Add Custom Snippet', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Enter link, phone, or snippet text...',
            hintStyle: TextStyle(color: Colors.grey),
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                _simulateNewClip(controller.text, 'Snippet');
                Navigator.pop(ctx);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            child: const Text('Save Snippet', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showAddNoteDialog() {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Add Persistent Note', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Note Title',
                hintStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: bodyCtrl,
              maxLines: 3,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Note details...',
                hintStyle: TextStyle(color: Colors.grey),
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
              if (titleCtrl.text.isNotEmpty && bodyCtrl.text.isNotEmpty) {
                setState(() {
                  _notes.add(
                    QuickNote(
                      id: DateTime.now().toString(),
                      title: titleCtrl.text,
                      body: bodyCtrl.text,
                      color: Colors.purpleAccent,
                    ),
                  );
                });
                Navigator.pop(ctx);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo.shade600),
            child: const Text('Save Note', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}