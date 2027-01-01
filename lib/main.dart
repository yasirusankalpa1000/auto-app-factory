import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const SmartDeckApp());
}

class SmartDeckApp extends StatelessWidget {
  const SmartDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatingDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.tealAccent,
          secondary: Colors.indigoAccent,
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
      ),
      home: const DeckHomeScreen(),
    );
  }
}

class DeckHomeScreen extends StatefulWidget {
  const DeckHomeScreen({super.key});

  @override
  State<DeckHomeScreen> createState() => _DeckHomeScreenState();
}

class _DeckHomeScreenState extends State<DeckHomeScreen> {
  int _selectedTabIndex = 0;

  // Floating Overlay State Simulation
  bool _isOverlayActive = true;
  bool _isFloatingNotificationEnabled = true;
  Offset _dockPosition = const Offset(20, 160);
  bool _isDockExpanded = false;
  int _activeDockToolIndex = 0; // 0: Clipboard, 1: Privacy, 2: Speed Reader, 3: Quick Note

  // Privacy Shield Settings
  bool _isPrivacyShieldOn = false;
  double _shieldOpacity = 0.55;
  Color _shieldColor = Colors.black;

  // Clipboard Stack Items
  final List<Map<String, String>> _clipboardItems = [
    {
      'id': '1',
      'title': 'Tracking Code #8892',
      'text': 'DHL-TRK-9902-X82',
      'tag': 'Code',
      'time': '2 mins ago'
    },
    {
      'id': '2',
      'title': 'Meeting Room Link',
      'text': 'https://meet.workspace.io/room/design-sync',
      'tag': 'Link',
      'time': '12 mins ago'
    },
    {
      'id': '3',
      'title': 'Verification OTP',
      'text': '492018',
      'tag': 'OTP',
      'time': '1 hour ago'
    },
    {
      'id': '4',
      'title': 'Reference Note',
      'text': 'Update mobile dynamic overlay stack before release',
      'tag': 'Text',
      'time': '3 hours ago'
    },
  ];

  // Quick Sticky Notes
  final List<String> _stickyNotes = [
    'Review client mockups by 4 PM',
    'Send subscription API feedback to lead'
  ];
  final TextEditingController _noteController = TextEditingController();

  // Speed Reader Engine State
  String _sampleArticle =
      'FloatingDeck empowers mobile productivity by placing dynamic floating utilities over your everyday workflow. Speed read long articles, copy multiple text clips seamlessly, and guard screen privacy anywhere.';
  int _currentWordIndex = 0;
  int _wordsPerMinute = 300;
  bool _isSpeedReading = false;
  Timer? _speedTimer;

  @override
  void dispose() {
    _speedTimer?.cancel();
    _noteController.dispose();
    super.dispose();
  }

  void _toggleSpeedReader() {
    if (_isSpeedReading) {
      _speedTimer?.cancel();
      setState(() => _isSpeedReading = false);
    } else {
      List<String> words = _sampleArticle.split(' ');
      if (words.isEmpty) return;
      setState(() => _isSpeedReading = true);
      int intervalMs = (60000 / _wordsPerMinute).round();
      _speedTimer = Timer.periodic(Duration(milliseconds: intervalMs), (timer) {
        setState(() {
          if (_currentWordIndex < words.length - 1) {
            _currentWordIndex++;
          } else {
            _currentWordIndex = 0;
            _isSpeedReading = false;
            _speedTimer?.cancel();
          }
        });
      });
    }
  }

  void _addClipboardSnippet(String title, String text, String tag) {
    setState(() {
      _clipboardItems.insert(0, {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': title,
        'text': text,
        'tag': tag,
        'time': 'Just now',
      });
    });
  }

  void _showAddClipDialog() {
    final titleCtrl = TextEditingController();
    final textCtrl = TextEditingController();
    String selectedTag = 'Text';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('Add Quick Clip', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Clip Title',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: textCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Text Content',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAxisAlignment.center,
                children: ['Text', 'Link', 'OTP', 'Code'].map((tag) {
                  final isSelected = selectedTag == tag;
                  return ChoiceChip(
                    label: Text(tag, style: TextStyle(color: isSelected ? Colors.black : Colors.white)),
                    selected: isSelected,
                    selectedColor: Colors.tealAccent,
                    onSelected: (val) {
                      if (val) setDialogState(() => selectedTag = tag);
                    },
                  );
                }).toList(),
              )
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent),
              onPressed: () {
                if (textCtrl.text.isNotEmpty) {
                  _addClipboardSnippet(
                    titleCtrl.text.isEmpty ? 'Quick Clip' : titleCtrl.text,
                    textCtrl.text,
                    selectedTag,
                  );
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Save Clip', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildLiveSandboxTab(),
      _buildClipboardTab(),
      _buildPrivacyGuardTab(),
      _buildSpeedReaderTab(),
      _buildDeckSettingsTab(),
    ];

    return Scaffold(
      body: SafeArea(
        child: pages[_selectedTabIndex],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFF334155), width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedTabIndex,
          onTap: (index) => setState(() => _selectedTabIndex = index),
          backgroundColor: const Color(0xFF0F172A),
          selectedItemColor: Colors.tealAccent,
          unselectedItemColor: Colors.white70,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_customize), label: 'Live Sandbox'),
            BottomNavigationBarItem(icon: Icon(Icons.content_copy), label: 'Clips Stack'),
            BottomNavigationBarItem(icon: Icon(Icons.shield), label: 'Screen Guard'),
            BottomNavigationBarItem(icon: Icon(Icons.speed), label: 'Speed Reader'),
            BottomNavigationBarItem(icon: Icon(Icons.tune), label: 'Deck Status'),
          ],
        ),
      ),
    );
  }

  // ================= TAB 1: LIVE INTERACTIVE SANDBOX =================
  Widget _buildLiveSandboxTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'FloatingDeck Studio',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'Interactive Overlay Sandbox',
                      style: TextStyle(fontSize: 13, color: Colors.tealAccent),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _isOverlayActive ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _isOverlayActive ? Colors.green : Colors.red),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.circle,
                        size: 10,
                        color: _isOverlayActive ? Colors.greenAccent : Colors.redAccent,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _isOverlayActive ? 'OVERLAY ON' : 'OFF',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _isOverlayActive ? Colors.greenAccent : Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Live Simulator Phone Screen Frame
            Container(
              height: 480,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF475569), width: 3),
                boxShadow: const [
                  BoxShadow(color: Colors.black87, blurRadius: 16, offset: Offset(0, 8)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child: Stack(
                  children: [
                    // Simulated Screen Background (e.g., Reading a News Article)
                    SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Simulated App Bar
                            Row(
                              children: [
                                const Icon(Icons.language, color: Colors.white70, size: 20),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF0F172A),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'https://daily-tech-news.com/article/ai-future',
                                      style: TextStyle(fontSize: 11, color: Colors.white70),
                                      overflow: TextOverflow.ellipsis,
                                      softWrap: false,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'The Next Era of Mobile Multitasking & Contextual Utilities',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Mobile users frequently switch context. When reading a long article, checking prices, or retrieving OTP codes, jumping back and forth destroys efficiency. FloatingDeck solves this micro-friction by keeping multi-clipboard, screen privacy shades, and quick speed readers directly accessible via dynamic overlays.',
                              style: TextStyle(fontSize: 13, color: Colors.white70, height: 1.4),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.indigo.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.indigoAccent.withOpacity(0.5)),
                              ),
                              child: Row(
                                children: const [
                                  Icon(Icons.lightbulb, color: Colors.amber, size: 20),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Interactive Hint: Drag the floating green bubble inside this screen frame to test real overlay controls!',
                                      style: TextStyle(fontSize: 12, color: Colors.amberAccent),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Users retain high engagement when apps provide immediate practical value without interrupting their active task. Live floating widgets create seamless workflows.',
                              style: TextStyle(fontSize: 13, color: Colors.white70, height: 1.4),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Privacy Shield Filter Layer (If active)
                    if (_isPrivacyShieldOn)
                      IgnorePointer(
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          color: _shieldColor.withOpacity(_shieldOpacity),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.tealAccent),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(Icons.security, size: 16, color: Colors.tealAccent),
                                  SizedBox(width: 8),
                                  Text(
                                    'Privacy Shield Active',
                                    style: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                    // Interactive Floating Overlay Bubble & Window
                    if (_isOverlayActive)
                      Positioned(
                        left: _dockPosition.dx,
                        top: _dockPosition.dy,
                        child: GestureDetector(
                          onPanUpdate: (details) {
                            setState(() {
                              double newX = _dockPosition.dx + details.delta.dx;
                              double newY = _dockPosition.dy + details.delta.dy;
                              // Bound inside phone frame width & height
                              if (newX < 5) newX = 5;
                              if (newX > 250) newX = 250;
                              if (newY < 5) newY = 5;
                              if (newY > 380) newY = 380;
                              _dockPosition = Offset(newX, newY);
                            });
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Floating Trigger Bar / Bubble
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isDockExpanded = !_isDockExpanded;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFF0D9488), Color(0xFF4F46E5)],
                                    ),
                                    borderRadius: BorderRadius.circular(24),
                                    boxShadow: const [
                                      BoxShadow(color: Colors.black87, blurRadius: 10, offset: Offset(0, 4)),
                                    ],
                                    border: Border.all(color: Colors.white70, width: 1.5),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.widgets, color: Colors.white, size: 18),
                                      const SizedBox(width: 6),
                                      const Text(
                                        'Deck Dock',
                                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(
                                        _isDockExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // Expanded Quick Tool Floating Palette
                              if (_isDockExpanded) ...[
                                const SizedBox(height: 8),
                                Container(
                                  width: 240,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0F172A).withOpacity(0.95),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: Colors.tealAccent.withOpacity(0.6), width: 1.5),
                                    boxShadow: const [
                                      BoxShadow(color: Colors.black87, blurRadius: 12, offset: Offset(0, 6)),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Tool Selector Tabs
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          _buildDockIconButton(0, Icons.content_copy, 'Clips'),
                                          _buildDockIconButton(1, Icons.shield, 'Shield'),
                                          _buildDockIconButton(2, Icons.speed, 'Read'),
                                          _buildDockIconButton(3, Icons.edit_note, 'Notes'),
                                        ],
                                      ),
                                      const Divider(color: Color(0xFF334155), height: 16),

                                      // Active Tool Preview Pane inside Overlay
                                      if (_activeDockToolIndex == 0) ...[
                                        const Text('Multi-Clip Stack',
                                            style: TextStyle(fontSize: 11, color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                                        const SizedBox(height: 6),
                                        ..._clipboardItems.take(2).map((item) => Container(
                                              margin: const EdgeInsets.only(bottom: 6),
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF1E293B),
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      item['text']!,
                                                      style: const TextStyle(fontSize: 10, color: Colors.white),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  const Icon(Icons.copy, size: 12, color: Colors.tealAccent),
                                                ],
                                              ),
                                            )),
                                      ] else if (_activeDockToolIndex == 1) ...[
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text('Privacy Shield', style: TextStyle(fontSize: 11, color: Colors.white)),
                                            Switch(
                                              value: _isPrivacyShieldOn,
                                              activeColor: Colors.tealAccent,
                                              onChanged: (val) => setState(() => _isPrivacyShieldOn = val),
                                            ),
                                          ],
                                        ),
                                      ] else if (_activeDockToolIndex == 2) ...[
                                        const Text('RSVP Quick Reader',
                                            style: TextStyle(fontSize: 11, color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                                        const SizedBox(height: 4),
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: Colors.black,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Center(
                                            child: Text(
                                              _sampleArticle.split(' ')[_currentWordIndex],
                                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amberAccent),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        InkWell(
                                          onTap: _toggleSpeedReader,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 4),
                                            decoration: BoxDecoration(
                                              color: Colors.tealAccent,
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Center(
                                              child: Text(
                                                _isSpeedReading ? 'PAUSE' : 'START SPEED READ',
                                                style: const TextStyle(fontSize: 10, color: Colors.black, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ] else ...[
                                        const Text('Sticky Scratchpad',
                                            style: TextStyle(fontSize: 11, color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                                        const SizedBox(height: 4),
                                        Text(
                                          _stickyNotes.isNotEmpty ? _stickyNotes.first : 'No quick notes yet.',
                                          style: const TextStyle(fontSize: 10, color: Colors.white70),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Live Control Toggles
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF334155)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.layers, color: Colors.tealAccent),
                          SizedBox(width: 10),
                          Text('Enable Floating Dock System', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        ],
                      ),
                      Switch(
                        value: _isOverlayActive,
                        activeColor: Colors.tealAccent,
                        onChanged: (val) => setState(() => _isOverlayActive = val),
                      ),
                    ],
                  ),
                  const Divider(color: Color(0xFF334155)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.notifications_active, color: Colors.indigoAccent),
                          SizedBox(width: 10),
                          Text('Persistent Notification Bar Controls', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        ],
                      ),
                      Switch(
                        value: _isFloatingNotificationEnabled,
                        activeColor: Colors.indigoAccent,
                        onChanged: (val) => setState(() => _isFloatingNotificationEnabled = val),
                      ),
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

  Widget _buildDockIconButton(int index, IconData icon, String label) {
    final isSelected = _activeDockToolIndex == index;
    return InkWell(
      onTap: () => setState(() => _activeDockToolIndex = index),
      child: Column(
        children: [
          Icon(icon, size: 18, color: isSelected ? Colors.tealAccent : Colors.white70),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 9, color: isSelected ? Colors.tealAccent : Colors.white70)),
        ],
      ),
    );
  }

  // ================= TAB 2: MULTI-CLIPBOARD STACK =================
  Widget _buildClipboardTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Multi-Clipboard Stack', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text('Auto-saved snippet history for instant overlay paste', style: TextStyle(fontSize: 12, color: Colors.white70)),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: _showAddClipDialog,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add Clip', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Search Bar & Filters
            TextField(
              decoration: InputDecoration(
                hintText: 'Search stored clips or OTPs...',
                hintStyle: const TextStyle(color: Colors.white70),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              children: ['All Clips', 'Links', 'Codes', 'OTPs', 'Text'].map((filter) {
                return Chip(
                  backgroundColor: filter == 'All Clips' ? Colors.indigoAccent : const Color(0xFF1E293B),
                  label: Text(filter, style: TextStyle(color: filter == 'All Clips' ? Colors.white : Colors.white70, fontSize: 12)),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // List of Clips
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _clipboardItems.length,
              itemBuilder: (context, index) {
                final item = _clipboardItems[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF334155)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          item['tag'] == 'Link'
                              ? Icons.link
                              : item['tag'] == 'OTP'
                                  ? Icons.lock_clock
                                  : item['tag'] == 'Code'
                                      ? Icons.code
                                      : Icons.text_snippet,
                          color: Colors.tealAccent,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
                                Text(item['time']!, style: const TextStyle(fontSize: 10, color: Colors.white70)),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item['text']!,
                              style: const TextStyle(fontSize: 12, color: Colors.white70),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.copy, color: Colors.tealAccent, size: 20),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Copied "${item['title']}" to system clipboard!'),
                              duration: const Duration(seconds: 1),
                              backgroundColor: Colors.teal,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ================= TAB 3: PRIVACY SCREEN GUARD STUDIO =================
  Widget _buildPrivacyGuardTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Privacy Shield Studio', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
            const Text('Floating anti-peeping shade & eye protection screen filter', style: TextStyle(fontSize: 12, color: Colors.white70)),
            const SizedBox(height: 20),

            // Live Preview Card
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF334155)),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Sensitive Personal Data Preview', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                        SizedBox(height: 8),
                        Text('Account Balance: \$14,890.00', style: TextStyle(color: Colors.white70, fontSize: 14)),
                        Text('Private Email: user.secret@workmail.com', style: TextStyle(color: Colors.white70, fontSize: 14)),
                        SizedBox(height: 8),
                        Text('The screen guard floating filter dims unwanted angles in buses, trains, or public spots.', style: TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                  if (_isPrivacyShieldOn)
                    Container(
                      decoration: BoxDecoration(
                        color: _shieldColor.withOpacity(_shieldOpacity),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Text(
                          'SCREEN GUARD SHIELD ACTIVE',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 1.2),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Controls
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
                      const Text('Activate Shield Filter', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      Switch(
                        value: _isPrivacyShieldOn,
                        activeColor: Colors.tealAccent,
                        onChanged: (val) => setState(() => _isPrivacyShieldOn = val),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Opacity Level: ${(_shieldOpacity * 100).toInt()}%', style: const TextStyle(color: Colors.white70)),
                  Slider(
                    value: _shieldOpacity,
                    min: 0.1,
                    max: 0.95,
                    activeColor: Colors.tealAccent,
                    onChanged: (val) => setState(() => _shieldOpacity = val),
                  ),
                  const SizedBox(height: 12),
                  const Text('Filter Tint Color', style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildColorPickerChip(Colors.black, 'Stealth Black'),
                      const SizedBox(width: 8),
                      _buildColorPickerChip(Colors.amber.shade900, 'Night Reading'),
                      const SizedBox(width: 8),
                      _buildColorPickerChip(Colors.indigo.shade900, 'Deep Indigo'),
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

  Widget _buildColorPickerChip(Color color, String label) {
    final isSelected = _shieldColor.value == color.value;
    return InkWell(
      onTap: () => setState(() => _shieldColor = color),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? Colors.tealAccent : Colors.transparent, width: 2),
        ),
        child: Text(label, style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // ================= TAB 4: RSVP SPEED READER =================
  Widget _buildSpeedReaderTab() {
    List<String> words = _sampleArticle.split(' ');
    String currentWord = words.isNotEmpty && _currentWordIndex < words.length ? words[_currentWordIndex] : '';

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('RSVP Floating Speed Reader', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
            const Text('Read articles 3x faster without moving your eyes', style: TextStyle(fontSize: 12, color: Colors.white70)),
            const SizedBox(height: 20),

            // Focus Display Card
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.tealAccent.withOpacity(0.4), width: 2),
                boxShadow: const [
                  BoxShadow(color: Colors.black87, blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Center(
                child: Text(
                  currentWord,
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.tealAccent, letterSpacing: 1.1),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Controls Card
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
                      Text('Speed: $_wordsPerMinute WPM', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      ElevatedButton.icon(
                        onPressed: _toggleSpeedReader,
                        style: ElevatedButton.styleFrom(backgroundColor: _isSpeedReading ? Colors.redAccent : Colors.tealAccent),
                        icon: Icon(_isSpeedReading ? Icons.pause : Icons.play_arrow, color: Colors.black),
                        label: Text(_isSpeedReading ? 'PAUSE' : 'START READING', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  Slider(
                    value: _wordsPerMinute.toDouble(),
                    min: 150,
                    max: 700,
                    divisions: 11,
                    label: '$_wordsPerMinute WPM',
                    activeColor: Colors.tealAccent,
                    onChanged: (val) {
                      setState(() {
                        _wordsPerMinute = val.round();
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    maxLines: 3,
                    onChanged: (val) {
                      if (val.isNotEmpty) {
                        setState(() {
                          _sampleArticle = val;
                          _currentWordIndex = 0;
                        });
                      }
                    },
                    decoration: InputDecoration(
                      labelText: 'Paste custom article text here...',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: const Color(0xFF0F172A),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= TAB 5: SYSTEM PERMISSION & DECK STATUS =================
  Widget _buildDeckSettingsTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('System Overlay & Deck Status', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
            const Text('Manage device permissions and sticky notification shortcuts', style: TextStyle(fontSize: 12, color: Colors.white70)),
            const SizedBox(height: 20),

            // Status Dashboard Cards
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard('Clips Saved', '${_clipboardItems.length}', Icons.content_copy, Colors.indigoAccent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricCard('Time Saved', '28 mins', Icons.timer, Colors.tealAccent),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Permission Toggles
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF334155)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Device Permissions Simulation', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 16),
                  _buildPermissionRow('Display Over Other Apps', 'Required for floating dock & privacy shield', true),
                  const Divider(color: Color(0xFF334155)),
                  _buildPermissionRow('Foreground Notification Panel', 'Keep quick tools accessible from status bar', true),
                  const Divider(color: Color(0xFF334155)),
                  _buildPermissionRow('Auto Copy-Detect Listener', 'Detect copied links and OTPs instantly', false),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Sticky Notification Bar Simulation
            if (_isFloatingNotificationEnabled)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.indigoAccent),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.phone_android, size: 16, color: Colors.indigoAccent),
                        SizedBox(width: 8),
                        Text('PERSISTENT NOTIFICATION BAR RUNNER', style: TextStyle(fontSize: 11, color: Colors.indigoAccent, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildNotificationShortcut(Icons.content_copy, 'Clips'),
                        _buildNotificationShortcut(Icons.shield, 'Shield'),
                        _buildNotificationShortcut(Icons.speed, 'Speed Read'),
                        _buildNotificationShortcut(Icons.add, 'New Note'),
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

  Widget _buildMetricCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _buildPermissionRow(String title, String subtitle, bool isGranted) {
    return Row(
      children: [
        Icon(isGranted ? Icons.check_circle : Icons.error_outline, color: isGranted ? Colors.greenAccent : Colors.orangeAccent),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
              Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 11)),
            ],
          ),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: isGranted ? const Color(0xFF334155) : Colors.tealAccent,
            minimumSize: const Size(60, 30),
          ),
          child: Text(isGranted ? 'ACTIVE' : 'GRANT', style: TextStyle(fontSize: 10, color: isGranted ? Colors.white70 : Colors.black, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildNotificationShortcut(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: Colors.white),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white70)),
      ],
    );
  }
}