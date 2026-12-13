import 'package:flutter/material.dart';

void main() {
  runApp(const BubbleAssistApp());
}

class BubbleAssistApp extends StatelessWidget {
  const BubbleAssistApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'BubbleAssist',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  bool _isOverlayActive = true;
  double _bubbleOpacity = 0.9;
  double _bubbleSize = 56.0;

  // Floating Bubble Position in Simulation
  Offset _bubblePosition = const Offset(20, 150);

  // App State Data
  final List<Map<String, String>> _clipboardItems = [
    {
      'id': '1',
      'title': 'Meeting Zoom Link',
      'content': 'https://zoom.us/j/9876543210?pwd=samplelinkcode',
      'tag': 'Link',
      'time': '10 mins ago',
      'pinned': 'true'
    },
    {
      'id': '2',
      'title': 'Delivery Address',
      'content': 'No 45, Flower Road, Colombo 07, Apartment 4B',
      'tag': 'Address',
      'time': '1 hour ago',
      'pinned': 'false'
    },
    {
      'id': '3',
      'title': 'WiFi Password',
      'content': 'SecureHomePass2025!',
      'tag': 'Secret',
      'time': 'Yesterday',
      'pinned': 'true'
    },
  ];

  final List<Map<String, String>> _stickyNotes = [
    {
      'id': '1',
      'title': 'Groceries for dinner',
      'body': 'Olive oil, Garlic, Pasta, Fresh Basil, Cheese',
      'color': 'amber'
    },
    {
      'id': '2',
      'title': 'Call Bank',
      'body': 'Verify international transaction limit update',
      'color': 'teal'
    },
  ];

  void _addNewClip(String title, String content, String tag) {
    setState(() {
      _clipboardItems.insert(0, {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': title,
        'content': content,
        'tag': tag,
        'time': 'Just now',
        'pinned': 'false'
      });
    });
  }

  void _addStickyNote(String title, String body, String color) {
    setState(() {
      _stickyNotes.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': title,
        'body': body,
        'color': color
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      FloatingHubScreen(
        isOverlayActive: _isOverlayActive,
        onToggleOverlay: (val) => setState(() => _isOverlayActive = val),
        bubblePosition: _bubblePosition,
        onUpdatePosition: (newPos) => setState(() => _bubblePosition = newPos),
        bubbleOpacity: _bubbleOpacity,
        bubbleSize: _bubbleSize,
        clipCount: _clipboardItems.length,
        notesCount: _stickyNotes.length,
      ),
      SmartChatReplyScreen(
        onSaveToClip: (text) {
          _addNewClip('Chat Reply Draft', text, 'Chat');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Saved draft to Clipboard Vault!')),
          );
        },
      ),
      ClipboardVaultScreen(
        items: _clipboardItems,
        onAddClip: _addNewClip,
        onDeleteClip: (id) {
          setState(() {
            _clipboardItems.removeWhere((item) => item['id'] == id);
          });
        },
      ),
      FloatingToolsScreen(
        notes: _stickyNotes,
        onAddNote: _addStickyNote,
        onDeleteNote: (id) {
          setState(() {
            _stickyNotes.removeWhere((n) => n['id'] == id);
          });
        },
      ),
      SettingsPermissionScreen(
        isOverlayActive: _isOverlayActive,
        onToggleOverlay: (val) => setState(() => _isOverlayActive = val),
        opacity: _bubbleOpacity,
        onOpacityChanged: (val) => setState(() => _bubbleOpacity = val),
        size: _bubbleSize,
        onSizeChanged: (val) => setState(() => _bubbleSize = val),
      ),
    ];

    return Scaffold(
      body: Stack(
        children: [
          pages[_currentIndex],
          if (_isOverlayActive)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureOverlayBubble(
                opacity: _bubbleOpacity,
                size: _bubbleSize,
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePosition += details.delta;
                  });
                },
                onTapBubble: () => _showQuickHudBottomSheet(context),
              ),
            ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // AdMob Banner Placeholder Simulation
          Container(
            color: Colors.black87,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: const Text(
                        'Ad',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Boost Productivity with Pro Tools Premium',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                const Icon(Icons.arrow_forward, color: Colors.amber, size: 16),
              ],
            ),
          ),
          NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.layers_outlined),
                selectedIcon: Icon(Icons.layers),
                label: 'Floating HUD',
              ),
              NavigationDestination(
                icon: Icon(Icons.chat_outlined),
                selectedIcon: Icon(Icons.chat),
                label: 'AI Reply',
              ),
              NavigationDestination(
                icon: Icon(Icons.content_paste_outlined),
                selectedIcon: Icon(Icons.content_paste),
                label: 'Clip Vault',
              ),
              NavigationDestination(
                icon: Icon(Icons.widgets_outlined),
                selectedIcon: Icon(Icons.widgets),
                label: 'Micro Tools',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: 'Engine Settings',
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showQuickHudBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.widgets, color: Colors.indigo),
                        SizedBox(width: 8),
                        Text(
                          'BubbleAssist Quick HUD',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _hudQuickActionCard(
                      ctx,
                      icon: Icons.chat,
                      color: Colors.blue,
                      title: 'Smart Reply',
                      subtitle: 'Draft response',
                      onTap: () {
                        Navigator.pop(ctx);
                        setState(() => _currentIndex = 1);
                      },
                    ),
                    _hudQuickActionCard(
                      ctx,
                      icon: Icons.content_paste,
                      color: Colors.teal,
                      title: 'Quick Paste',
                      subtitle: '${_clipboardItems.length} clips ready',
                      onTap: () {
                        Navigator.pop(ctx);
                        setState(() => _currentIndex = 2);
                      },
                    ),
                    _hudQuickActionCard(
                      ctx,
                      icon: Icons.calculate,
                      color: Colors.deepOrange,
                      title: 'Split Bill',
                      subtitle: 'Micro Calculator',
                      onTap: () {
                        Navigator.pop(ctx);
                        setState(() => _currentIndex = 3);
                      },
                    ),
                    _hudQuickActionCard(
                      ctx,
                      icon: Icons.edit_note,
                      color: Colors.purple,
                      title: 'Sticky Note',
                      subtitle: '${_stickyNotes.length} saved',
                      onTap: () {
                        Navigator.pop(ctx);
                        setState(() => _currentIndex = 3);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.shield, color: Colors.indigo, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Floating HUD active above all apps. Drag bubble anywhere on screen.',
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
        );
      },
    );
  }

  Widget _hudQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final double cardWidth = (MediaQuery.of(context).size.width - 52) / 2;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: cardWidth > 120 ? cardWidth : 140,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color,
              radius: 18,
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(fontSize: 11, color: Colors.grey[700]),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class GestureOverlayBubble extends StatelessWidget {
  final double opacity;
  final double size;
  final GestureDragUpdateCallback onPanUpdate;
  final VoidCallback onTapBubble;

  const GestureOverlayBubble({
    Key? key,
    required this.opacity,
    required this.size,
    required this.onPanUpdate,
    required this.onTapBubble,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: onPanUpdate,
      onTap: onTapBubble,
      child: Opacity(
        opacity: opacity,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.indigo, Colors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.indigo.withOpacity(0.4),
                blurRadius: 10,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.widgets,
              color: Colors.white,
              size: 26,
            ),
          ),
        ),
      ),
    );
  }
}

// ================= PAGE 1: FLOATING HUB =================
class FloatingHubScreen extends StatelessWidget {
  final bool isOverlayActive;
  final ValueChanged<bool> onToggleOverlay;
  final Offset bubblePosition;
  final ValueChanged<Offset> onUpdatePosition;
  final double bubbleOpacity;
  final double bubbleSize;
  final int clipCount;
  final int notesCount;

  const FloatingHubScreen({
    Key? key,
    required this.isOverlayActive,
    required this.onToggleOverlay,
    required this.bubblePosition,
    required this.onUpdatePosition,
    required this.bubbleOpacity,
    required this.bubbleSize,
    required this.clipCount,
    required this.notesCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'BubbleAssist HUD',
                      style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Dynamic floating utility overlay engine',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                Switch(
                  value: isOverlayActive,
                  onChanged: onToggleOverlay,
                  activeColor: Colors.indigo,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Live HUD Status Box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isOverlayActive
                      ? [Colors.indigo, Colors.blue]
                      : [Colors.grey.shade700, Colors.grey.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            isOverlayActive ? Icons.sensors : Icons.sensors_off,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isOverlayActive ? 'Floating Engine ACTIVE' : 'Engine PAUSED',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white70,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          isOverlayActive ? 'On Screen' : 'Disabled',
                          style: const TextStyle(color: Colors.white, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isOverlayActive
                        ? 'Tap the interactive bubble on screen to access smart reply drafts, clip vault, sticky notes, and split bill tools anytime.'
                        : 'Toggle switch above to enable screen overlay permissions and launch the floating bubble.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                    softWrap: true,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          onUpdatePosition(const Offset(30, 200));
                        },
                        icon: const Icon(Icons.refresh, size: 16),
                        label: const Text('Reset Bubble Position'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.indigo,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              'Quick Utility Counters',
              style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    icon: Icons.content_paste,
                    color: Colors.teal,
                    title: 'Saved Clips',
                    value: '$clipCount items',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statCard(
                    icon: Icons.note_alt,
                    color: Colors.purple,
                    title: 'Sticky Notes',
                    value: '$notesCount active',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Text(
              'Floating HUD Capabilities',
              style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _featureTile(
              icon: Icons.chat_bubble_outline,
              color: Colors.blue,
              title: 'AI Smart Chat Reply Assistant',
              subtitle: 'Generate instant conversational replies (Witty, Professional, Flirty, Apologetic) directly over WhatsApp/Instagram.',
            ),
            const SizedBox(height: 10),
            _featureTile(
              icon: Icons.content_paste_go,
              color: Colors.teal,
              title: 'Instant Clipboard Tag Vault',
              subtitle: 'Store addresses, secret keys, links, and promo codes with 1-tap quick copying from floating overlay.',
            ),
            const SizedBox(height: 10),
            _featureTile(
              icon: Icons.monetization_on_outlined,
              color: Colors.deepOrange,
              title: 'Floating Bill Splitter & Tip Calc',
              subtitle: 'Quickly calculate bill shares with friends without switching away from your active payment apps.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value,
                  style: const TextStyle(fontSize: 15, FontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _featureTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.15),
            radius: 20,
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  softWrap: true,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                  softWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= PAGE 2: SMART CHAT REPLY GENERATOR =================
class SmartChatReplyScreen extends StatefulWidget {
  final ValueChanged<String> onSaveToClip;

  const SmartChatReplyScreen({Key? key, required this.onSaveToClip}) : super(key: key);

  @override
  State<SmartChatReplyScreen> createState() => _SmartChatReplyScreenState();
}

class _SmartChatReplyScreenState extends State<SmartChatReplyScreen> {
  final TextEditingController _receivedMessageController = TextEditingController(
    text: 'Hey, are we still meeting up for dinner tonight around 7 PM?',
  );

  String _selectedTone = 'Witty & Fun';
  List<String> _generatedReplies = [];

  final List<String> _tones = [
    'Witty & Fun',
    'Professional',
    'Polite Decline',
    'Flirty',
    'Apologetic',
  ];

  @override
  void initState() {
    super.initState();
    _generateReplies();
  }

  void _generateReplies() {
    final msg = _receivedMessageController.text.trim();
    if (msg.isEmpty) {
      setState(() {
        _generatedReplies = [];
      });
      return;
    }

    List<String> results = [];
    if (_selectedTone == 'Witty & Fun') {
      results = [
        'Only if food is involved! Count me in 🍔',
        '7 PM sounds good, but I reserve the right to order dessert first 🍰',
        'Running 5 mins fashionably late as per usual, see you then!',
      ];
    } else if (_selectedTone == 'Professional') {
      results = [
        'Yes, confirmed. I will meet you at 7:00 PM as scheduled.',
        'Sounds good. Please let me know if there are any changes to the location.',
        'Confirmed. Looking forward to our discussion tonight.',
      ];
    } else if (_selectedTone == 'Polite Decline') {
      results = [
        'Hey! I won\'t be able to make it tonight unfortunately. Let\'s reschedule soon!',
        'So sorry, something urgent came up tonight. Can we push to next week?',
        'Thanks for asking! I\'m super swamped today, catch up next time?',
      ];
    } else if (_selectedTone == 'Flirty') {
      results = [
        'Wouldn\'t miss it for the world 😉 see you at 7!',
        'Only if I get to pick the spot... see you soon ✨',
        'I was hoping you\'d ask! Count me in ❤️',
      ];
    } else {
      results = [
        'So sorry for the late reply! Yes, 7 PM works great for me.',
        'Apologies for the delay! I\'ll see you tonight at 7 PM.',
        'My bad on the slow text back! All good for 7 PM.',
      ];
    }

    setState(() {
      _generatedReplies = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI Smart Reply Assistant',
              style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold),
            ),
            const Text(
              'Paste incoming chat text & generate tone-perfect responses instantly.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Input field
            TextField(
              controller: _receivedMessageController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Received Chat Message',
                hintText: 'Type or paste message received from friend/colleague...',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _receivedMessageController.clear();
                    _generateReplies();
                  },
                ),
              ),
              onChanged: (v) => _generateReplies(),
            ),
            const SizedBox(height: 14),

            const Text(
              'Select Desired Tone:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),

            // Tones Scrollable Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _tones.map((tone) {
                  final isSelected = tone == _selectedTone;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: FilterChip(
                      selected: isSelected,
                      label: Text(tone),
                      selectedColor: Colors.indigo.withOpacity(0.2),
                      checkmarkColor: Colors.indigo,
                      onSelected: (bool selected) {
                        if (selected) {
                          setState(() {
                            _selectedTone = tone;
                          });
                          _generateReplies();
                        }
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Suggested Draft Replies',
                  style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.indigo),
                  onPressed: _generateReplies,
                  tooltip: 'Regenerate',
                ),
              ],
            ),
            const SizedBox(height: 10),

            if (_generatedReplies.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text('Type a message above to generate smart replies.'),
                ),
              )
            else
              Column(
                children: _generatedReplies.map((reply) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.indigo.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.indigo.withOpacity(0.15)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reply,
                          style: const TextStyle(fontSize: 14),
                          softWrap: true,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () {
                                widget.onSaveToClip(reply);
                              },
                              icon: const Icon(Icons.bookmark_add, size: 16),
                              label: const Text('Save Clip'),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Copied to clipboard: "$reply"'),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.copy, size: 16),
                              label: const Text('Copy Text'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.indigo,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}

// ================= PAGE 3: CLIPBOARD VAULT =================
class ClipboardVaultScreen extends StatefulWidget {
  final List<Map<String, String>> items;
  final Function(String title, String content, String tag) onAddClip;
  final Function(String id) onDeleteClip;

  const ClipboardVaultScreen({
    Key? key,
    required this.items,
    required this.onAddClip,
    required this.onDeleteClip,
  }) : super(key: key);

  @override
  State<ClipboardVaultScreen> createState() => _ClipboardVaultScreenState();
}

class _ClipboardVaultScreenState extends State<ClipboardVaultScreen> {
  String _searchQuery = '';
  String _selectedTagFilter = 'All';

  final List<String> _tags = ['All', 'Link', 'Address', 'Secret', 'Chat'];

  @override
  Widget build(BuildContext context) {
    final filtered = widget.items.where((item) {
      final matchesSearch = item['title']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item['content']!.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesTag = _selectedTagFilter == 'All' || item['tag'] == _selectedTagFilter;
      return matchesSearch && matchesTag;
    }).toList();

    return SafeArea(
      child: SingleChildScrollView(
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
                    Text(
                      'Clipboard Vault',
                      style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Organized quick snippets available in floating HUD',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                FloatingActionButton.small(
                  onPressed: () => _showAddClipDialog(context),
                  backgroundColor: Colors.indigo,
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Search Bar
            TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search clips...',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
            const SizedBox(height: 12),

            // Tag Filter Row
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _tags.map((tag) {
                  final isSelected = tag == _selectedTagFilter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(tag),
                      selected: isSelected,
                      selectedColor: Colors.teal.withOpacity(0.2),
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedTagFilter = tag;
                          });
                        }
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            if (filtered.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30.0),
                  child: Text('No clips found in vault.'),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                itemBuilder: (ctx, idx) {
                  final clip = filtered[idx];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    elevation: 1,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.teal.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      clip['tag'] ?? 'General',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.teal,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    clip['title'] ?? '',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.copy, size: 18, color: Colors.indigo),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Copied: ${clip['title']}'),
                                          duration: const Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                                    onPressed: () => widget.onDeleteClip(clip['id']!),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.grey.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              clip['content'] ?? '',
                              style: const TextStyle(fontSize: 13, fontFamily: 'monospace'),
                              softWrap: true,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            clip['time'] ?? '',
                            style: const TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showAddClipDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final contentCtrl = TextEditingController();
    String selectedTag = 'Link';

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Clip to Vault'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Clip Title',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: contentCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Clip Content / Text',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: selectedTag,
                    items: ['Link', 'Address', 'Secret', 'Chat']
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() => selectedTag = val);
                      }
                    },
                    decoration: const InputDecoration(
                      labelText: 'Tag Category',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleCtrl.text.isNotEmpty && contentCtrl.text.isNotEmpty) {
                      widget.onAddClip(titleCtrl.text, contentCtrl.text, selectedTag);
                      Navigator.pop(ctx);
                    }
                  },
                  child: const Text('Save Clip'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// ================= PAGE 4: FLOATING MICRO TOOLS =================
class FloatingToolsScreen extends StatefulWidget {
  final List<Map<String, String>> notes;
  final Function(String title, String body, String color) onAddNote;
  final Function(String id) onDeleteNote;

  const FloatingToolsScreen({
    Key? key,
    required this.notes,
    required this.onAddNote,
    required this.onDeleteNote,
  }) : super(key: key);

  @override
  State<FloatingToolsScreen> createState() => _FloatingToolsScreenState();
}

class _FloatingToolsScreenState extends State<FloatingToolsScreen> {
  // Split Bill State
  final TextEditingController _totalBillController = TextEditingController(text: '120.00');
  double _tipPercentage = 15.0;
  int _peopleCount = 3;

  @override
  Widget build(BuildContext context) {
    double totalBill = double.tryParse(_totalBillController.text) ?? 0.0;
    double tipAmount = totalBill * (_tipPercentage / 100);
    double grandTotal = totalBill + tipAmount;
    double perPerson = _peopleCount > 0 ? (grandTotal / _peopleCount) : grandTotal;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Floating Micro Utilities',
              style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold),
            ),
            const Text(
              'Quick split bill calculator & overlay sticky note manager',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Bill Splitter Box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepOrange.withOpacity(0.06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.deepOrange.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.calculate, color: Colors.deepOrange),
                      SizedBox(width: 8),
                      Text(
                        'Floating Bill Splitter',
                        style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _totalBillController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Total Amount (\$)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.monetization_on),
                    ),
                    onChanged: (val) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tip: ${_tipPercentage.toInt()}% (\$${tipAmount.toStringAsFixed(2)})',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'People: $_peopleCount',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Slider(
                    value: _tipPercentage,
                    min: 0,
                    max: 30,
                    divisions: 6,
                    label: '${_tipPercentage.toInt()}%',
                    activeColor: Colors.deepOrange,
                    onChanged: (v) => setState(() => _tipPercentage = v),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () {
                          if (_peopleCount > 1) {
                            setState(() => _peopleCount--);
                          }
                        },
                      ),
                      Text(
                        '$_peopleCount People',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => setState(() => _peopleCount++),
                      ),
                    ],
                  ),
                  const Divider(),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Each Person Pays:',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                        FittedBox(
                          child: Text(
                            '\$${perPerson.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          'Grand Total: \$${grandTotal.toStringAsFixed(2)}',
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Sticky Notes Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Screen Sticky Notes',
                  style: TextStyle(fontSize: 18, FontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: () => _showAddNoteDialog(context),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Add Note'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (widget.notes.isEmpty)
              const Text('No sticky notes created yet.')
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.notes.length,
                itemBuilder: (ctx, idx) {
                  final note = widget.notes[idx];
                  final isAmber = note['color'] == 'amber';
                  final cardBg = isAmber
                      ? Colors.amber.withOpacity(0.15)
                      : Colors.teal.withOpacity(0.15);
                  final borderColor = isAmber ? Colors.amber : Colors.teal;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: cardBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor.withOpacity(0.4)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.push_pin, color: borderColor, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                note['title'] ?? '',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                note['body'] ?? '',
                                style: const TextStyle(fontSize: 13),
                                softWrap: true,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                          onPressed: () => widget.onDeleteNote(note['id']!),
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

  void _showAddNoteDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    String noteColor = 'amber';

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Create Sticky Note'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Note Title',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: bodyCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Note Content',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text('Color: '),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('Amber'),
                        selected: noteColor == 'amber',
                        selectedColor: Colors.amber.withOpacity(0.3),
                        onSelected: (val) {
                          if (val) setDialogState(() => noteColor = 'amber');
                        },
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('Teal'),
                        selected: noteColor == 'teal',
                        selectedColor: Colors.teal.withOpacity(0.3),
                        onSelected: (val) {
                          if (val) setDialogState(() => noteColor = 'teal');
                        },
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleCtrl.text.isNotEmpty && bodyCtrl.text.isNotEmpty) {
                      widget.onAddNote(titleCtrl.text, bodyCtrl.text, noteColor);
                      Navigator.pop(ctx);
                    }
                  },
                  child: const Text('Save Sticky Note'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// ================= PAGE 5: ENGINE & PERMISSION SETTINGS =================
class SettingsPermissionScreen extends StatelessWidget {
  final bool isOverlayActive;
  final ValueChanged<bool> onToggleOverlay;
  final double opacity;
  final ValueChanged<double> onOpacityChanged;
  final double size;
  final ValueChanged<double> onSizeChanged;

  const SettingsPermissionScreen({
    Key? key,
    required this.isOverlayActive,
    required this.onToggleOverlay,
    required this.opacity,
    required this.onOpacityChanged,
    required this.size,
    required this.onSizeChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Engine & Permissions',
              style: TextStyle(fontSize: 22, FontWeight: FontWeight.bold),
            ),
            const Text(
              'System permissions & floating bubble customization',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // System Permissions Status
            const Text(
              'Required System Permissions',
              style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _permissionStatusCard(
              title: 'Display Over Other Apps',
              description: 'Allows dynamic bubble overlay to remain visible while using social apps.',
              isGranted: true,
            ),
            const SizedBox(height: 8),
            _permissionStatusCard(
              title: 'Clipboard Auto-Listener',
              description: 'Enables quick copy-paste history categorization in vault.',
              isGranted: true,
            ),
            const SizedBox(height: 8),
            _permissionStatusCard(
              title: 'Floating Notification Launcher',
              description: 'Quick control launcher in Android/iOS notification drawer.',
              isGranted: isOverlayActive,
            ),

            const SizedBox(height: 24),

            // Bubble Customization
            const Text(
              'Floating Bubble Customizer',
              style: TextStyle(fontSize: 16, FontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Enable Floating Overlay'),
                        Switch(
                          value: isOverlayActive,
                          onChanged: onToggleOverlay,
                          activeColor: Colors.indigo,
                        ),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Bubble Opacity'),
                        Text('${(opacity * 100).toInt()}%'),
                      ],
                    ),
                    Slider(
                      value: opacity,
                      min: 0.3,
                      max: 1.0,
                      divisions: 7,
                      activeColor: Colors.indigo,
                      onChanged: onOpacityChanged,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Bubble Size'),
                        Text('${size.toInt()} px'),
                      ],
                    ),
                    Slider(
                      value: size,
                      min: 44.0,
                      max: 76.0,
                      divisions: 8,
                      activeColor: Colors.indigo,
                      onChanged: onSizeChanged,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Monetization & AdMob Preview Info
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.amber.withOpacity(0.3)),
              ),
              child: Row(
                children: const [
                  Icon(Icons.monetization_on, color: Colors.amber),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Monetization Ready: High-retention design optimizes AdMob Banner impressions and Interstitial triggers during chat reply copying.',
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
    );
  }

  Widget _permissionStatusCard({
    required String title,
    required String description,
    required bool isGranted,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isGranted ? Colors.green.withOpacity(0.2) : Colors.amber.withOpacity(0.2),
            radius: 16,
            child: Icon(
              isGranted ? Icons.check : Icons.priority_high,
              color: isGranted ? Colors.green : Colors.amber,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  softWrap: true,
                ),
                Text(
                  description,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                  softWrap: true,
                ),
              ],
            ),
          ),
          Text(
            isGranted ? 'ACTIVE' : 'GRANT',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isGranted ? Colors.green : Colors.indigo,
            ),
          ),
        ],
      ),
    );
  }
}