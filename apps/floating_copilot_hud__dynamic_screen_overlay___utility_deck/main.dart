import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const FloatingCopilotApp());
}

class FloatingCopilotApp extends StatelessWidget {
  const FloatingCopilotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Floating Copilot HUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFF12181F),
        cardColor: const Color(0xFF1E2631),
      ),
      home: const CopilotMainScreen(),
    );
  }
}

class CopilotMainScreen extends StatefulWidget {
  const CopilotMainScreen({super.key});

  @override
  State<CopilotMainScreen> createState() => _CopilotMainScreenState();
}

class _CopilotMainScreenState extends State<CopilotMainScreen> {
  int _currentIndex = 0;
  bool _overlayEnabled = true;
  bool _permissionOverlay = true;
  bool _permissionNotif = true;

  // Floating Bubble position simulator
  Offset _bubblePosition = const Offset(20, 150);
  bool _isFloatingPanelOpen = false;

  // Session & Engagement Ticker
  int _sessionSeconds = 0;
  Timer? _sessionTimer;
  int _userXP = 140;

  // Clipboard & Text Transformer Data
  final TextEditingController _textInputController = TextEditingController();
  final List<String> _clipboardStack = [
    'Meeting link: https://meet.example.com/xyz-1234?ref=share_token_9982',
    'Special Price Offer: \$49.99 for annual pass!',
    'Send delivery report before 5.00 PM tomorrow.',
  ];

  // Floating Notes Data
  final List<String> _floatingNotes = [
    'Order ID: #98124 - Priority Shipping',
    'Call Manager regarding project milestone.',
  ];
  final TextEditingController _noteInputController = TextEditingController();

  // Mini Tools Data
  double _inputValue = 100.0;
  String _selectedUnit = 'USD to EUR';
  double _conversionResult = 92.0;

  // Ambient Sound Data
  String _activeAmbient = 'Off';
  bool _isSoundPlaying = false;

  @override
  void initState() {
    super.initState();
    _startSessionTimer();
  }

  @override
  void dispose() {
    _sessionTimer?.cancel();
    _textInputController.dispose();
    _noteInputController.dispose();
    super.dispose();
  }

  void _startSessionTimer() {
    _sessionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _sessionSeconds++;
        if (_sessionSeconds % 30 == 0) {
          _userXP += 10;
        }
      });
    });
  }

  String _formatSessionTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void _convertUnit(double val, String unit) {
    setState(() {
      _inputValue = val;
      _selectedUnit = unit;
      if (unit == 'USD to EUR') {
        _conversionResult = val * 0.92;
      } else if (unit == 'Km to Miles') {
        _conversionResult = val * 0.621371;
      } else if (unit == 'Kg to Lbs') {
        _conversionResult = val * 2.20462;
      } else {
        _conversionResult = val * 1.0;
      }
    });
  }

  void _transformText(String action) {
    String current = _textInputController.text;
    if (current.trim().isEmpty) return;

    String transformed = current;
    if (action == 'UPPERCASE') {
      transformed = current.toUpperCase();
    } else if (action == 'Bullet List') {
      List<String> lines = current.split('\n');
      transformed = lines.map((l) => '• ${l.trim()}').join('\n');
    } else if (action == 'Clean URLs') {
      transformed = current.replaceAll(RegExp(r'\?.*'), '');
    } else if (action == 'Emoji Booster') {
      transformed = '🔥 $current 🚀✨';
    } else if (action == 'Smart Reply') {
      transformed = 'Thanks for the update! I got it: "$current". Will proceed now 👍';
    }

    setState(() {
      _textInputController.text = transformed;
      _clipboardStack.insert(0, transformed);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Transformed & Pinned to Clipboard HUD!'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.layers, color: Colors.teal),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Floating Copilot HUD',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.teal.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                const Icon(Icons.bolt, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  '${_userXP} XP',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.amber, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
        elevation: 0,
        backgroundColor: const Color(0xFF161E27),
      ),
      body: Stack(
        children: [
          // Main Body Tab Views
          IndexedStack(
            index: _currentIndex,
            children: [
              _buildOverlayControlTab(),
              _buildTextCopilotTab(),
              _buildFloatingToolsTab(),
              _buildEngagementHubTab(),
            ],
          ),

          // Dynamic Floating Overlay Bubble Simulator
          if (_overlayEnabled)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetect(
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePosition += details.delta;
                  });
                },
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isFloatingPanelOpen = !_isFloatingPanelOpen;
                        });
                      },
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Colors.teal, Colors.blue],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.teal.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 2,
                            )
                          ],
                        ),
                        child: Icon(
                          _isFloatingPanelOpen ? Icons.close : Icons.widgets,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),

                    // Quick Floating Dropdown Menu
                    if (_isFloatingPanelOpen) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: 180,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E2631),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.teal.withOpacity(0.4)),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black87,
                              blurRadius: 8,
                            )
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Floating Quick Deck',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.teal),
                            ),
                            const Divider(height: 12),
                            _buildQuickFloatingItem(Icons.copy, 'Copy Snippet', () {
                              if (_clipboardStack.isNotEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Copied: ${_clipboardStack.first}'), duration: const Duration(seconds: 1)),
                                );
                              }
                            }),
                            _buildQuickFloatingItem(Icons.note_add, 'Quick Note', () {
                              setState(() {
                                _currentIndex = 2;
                                _isFloatingPanelOpen = false;
                              });
                            }),
                            _buildQuickFloatingItem(Icons.volume_up, 'Toggle Ambient', () {
                              setState(() {
                                _isSoundPlaying = !_isSoundPlaying;
                              });
                            }),
                          ],
                        ),
                      ),
                    ]
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF161E27),
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.touch_app),
            label: 'Overlay',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Text Copilot',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'HUD Deck',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Session Hub',
          ),
        ],
      ),
    );
  }

  Widget _buildQuickFloatingItem(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.white70),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 12, color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 1: OVERLAY CONTROL TAB ---
  Widget _buildOverlayControlTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Header Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _overlayEnabled
                      ? [const Color(0xFF104E43), const Color(0xFF1E2631)]
                      : [const Color(0xFF4A1E1E), const Color(0xFF1E2631)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _overlayEnabled ? Colors.teal : Colors.red,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        _overlayEnabled ? Icons.check_circle : Icons.pause_circle_filled,
                        color: _overlayEnabled ? Colors.greenAccent : Colors.redAccent,
                        size: 32,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _overlayEnabled ? 'Floating HUD Active' : 'Floating Overlay Paused',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              _overlayEnabled
                                  ? 'Draggable bubble simulator ready on screen.'
                                  : 'Enable floating HUD to use overlays.',
                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                              softWrap: true,
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _overlayEnabled,
                        activeColor: Colors.teal,
                        onChanged: (val) {
                          setState(() {
                            _overlayEnabled = val;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'System Overlay Permissions Simulator',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 10),

            // Permission Toggles Card
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.layers_outlined, color: Colors.teal),
                      title: const Text('Display Over Other Apps', style: TextStyle(fontSize: 14)),
                      subtitle: const Text('Allows floating copilot bubble while using social or web apps', style: TextStyle(fontSize: 11)),
                      trailing: Checkbox(
                        value: _permissionOverlay,
                        activeColor: Colors.teal,
                        onChanged: (val) {
                          setState(() {
                            _permissionOverlay = val ?? false;
                          });
                        },
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.notifications_active, color: Colors.teal),
                      title: const Text('Active Floating Notification', style: TextStyle(fontSize: 14)),
                      subtitle: const Text('Keep copilot accessible directly from status bar panel', style: TextStyle(fontSize: 11)),
                      trailing: Checkbox(
                        value: _permissionNotif,
                        activeColor: Colors.teal,
                        onChanged: (val) {
                          setState(() {
                            _permissionNotif = val ?? false;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Quick HUD Actions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildActionChip(Icons.tune, 'Recenter Floating Bubble', () {
                  setState(() {
                    _bubblePosition = const Offset(20, 150);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Bubble Position Reset!'), duration: Duration(seconds: 1)),
                  );
                }),
                _buildActionChip(Icons.bookmark, 'Saved Snippets: ${_clipboardStack.length}', () {
                  setState(() {
                    _currentIndex = 1;
                  });
                }),
                _buildActionChip(Icons.play_arrow, 'Session: ${_formatSessionTime(_sessionSeconds)}', () {
                  setState(() {
                    _currentIndex = 3;
                  });
                }),
              ],
            ),
            const SizedBox(height: 24),

            // Usage Guide Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info, color: Colors.blue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tip: Drag the teal floating action button anywhere on the screen while multitasking to access instant tools!',
                      style: const TextStyle(fontSize: 12, color: Colors.white70),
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

  Widget _buildActionChip(IconData icon, String label, VoidCallback onTap) {
    return ActionChip(
      avatar: Icon(icon, size: 16, color: Colors.teal),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      backgroundColor: const Color(0xFF1E2631),
      side: BorderSide(color: Colors.teal.withOpacity(0.3)),
      onPressed: onTap,
    );
  }

  // --- TAB 2: SMART TEXT COPILOT TAB ---
  Widget _buildTextCopilotTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Smart Text Copilot & Transformer',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 8),
            const Text(
              'Paste any text from social apps, emails, or messages to instantly clean, format, or turn into smart replies.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 12),

            // Text Input Field
            TextField(
              controller: _textInputController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Enter or paste raw text here...',
                filled: true,
                fillColor: const Color(0xFF1E2631),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.teal.withOpacity(0.4)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.teal.withOpacity(0.3)),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Quick Transformer Buttons
            const Text('Instant Transformers:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildTransformButton('UPPERCASE', Icons.text_fields),
                _buildTransformButton('Bullet List', Icons.format_list_bulleted),
                _buildTransformButton('Clean URLs', Icons.link_off),
                _buildTransformButton('Emoji Booster', Icons.sentiment_satisfied_alt),
                _buildTransformButton('Smart Reply', Icons.quickreply),
              ],
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Floating Clipboard Stack',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _clipboardStack.clear();
                    });
                  },
                  icon: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
                  label: const Text('Clear All', style: TextStyle(fontSize: 12, color: Colors.red)),
                )
              ],
            ),
            const SizedBox(height: 8),

            // Clipboard List
            if (_clipboardStack.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text('Clipboard stack is empty.', style: TextStyle(color: Colors.grey)),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _clipboardStack.length,
                itemBuilder: (context, index) {
                  final item = _clipboardStack[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      title: Text(
                        item,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.copy, size: 18, color: Colors.teal),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Copied to clipboard!'), duration: Duration(seconds: 1)),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                            onPressed: () {
                              setState(() {
                                _clipboardStack.removeAt(index);
                              });
                            },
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

  Widget _buildTransformButton(String title, IconData icon) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1E2631),
        foregroundColor: Colors.teal,
        side: BorderSide(color: Colors.teal.withOpacity(0.4)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: () => _transformText(title),
      icon: Icon(icon, size: 16),
      label: Text(title, style: const TextStyle(fontSize: 12)),
    );
  }

  // --- TAB 3: FLOATING TOOLS TAB ---
  Widget _buildFloatingToolsTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Floating Mini Utility Deck',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 12),

            // Scratchpad Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.edit_note, color: Colors.teal),
                        SizedBox(width: 8),
                        Text('Floating Scratchpad Note', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _noteInputController,
                            decoration: InputDecoration(
                              hintText: 'Type dynamic floating note...',
                              isDense: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            if (_noteInputController.text.trim().isNotEmpty) {
                              setState(() {
                                _floatingNotes.add(_noteInputController.text.trim());
                                _noteInputController.clear();
                              });
                            }
                          },
                          child: const Text('Add'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Column(
                      children: _floatingNotes.map((note) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF161E27),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.circle, size: 6, color: Colors.teal),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  note,
                                  style: const TextStyle(fontSize: 12),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _floatingNotes.remove(note);
                                  });
                                },
                                child: const Icon(Icons.delete, size: 16, color: Colors.grey),
                              )
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Mini Converter Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.swap_horiz, color: Colors.teal),
                        SizedBox(width: 8),
                        Text('Instant Floating Unit & Currency HUD', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Input Value',
                              isDense: true,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onChanged: (val) {
                              double parsed = double.tryParse(val) ?? 0.0;
                              _convertUnit(parsed, _selectedUnit);
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        DropdownButton<String>(
                          value: _selectedUnit,
                          dropdownColor: const Color(0xFF1E2631),
                          underline: Container(),
                          items: <String>['USD to EUR', 'Km to Miles', 'Kg to Lbs']
                              .map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value, style: const TextStyle(fontSize: 13)),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              _convertUnit(_inputValue, newValue);
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.teal.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Result:', style: TextStyle(fontSize: 13)),
                          Text(
                            _conversionResult.toStringAsFixed(2),
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Ambient Sound Generator Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.waves, color: Colors.teal),
                        SizedBox(width: 8),
                        Text('Background Ambient Generator', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text('Play soothing dynamic audio overlays while multitasking on mobile apps.', style: TextStyle(fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: ['Rain', 'Cyber Ambient', 'White Noise', 'Off'].map((sound) {
                        bool isSel = _activeAmbient == sound;
                        return ChoiceChip(
                          label: Text(sound, style: const TextStyle(fontSize: 12)),
                          selected: isSel,
                          selectedColor: Colors.teal,
                          onSelected: (selected) {
                            setState(() {
                              _activeAmbient = sound;
                              _isSoundPlaying = sound != 'Off';
                            });
                          },
                        );
                      }).toList(),
                    ),
                    if (_isSoundPlaying) ...[
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(Icons.volume_up, color: Colors.greenAccent, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'Playing: $_activeAmbient soundscape...',
                            style: const TextStyle(fontSize: 12, color: Colors.greenAccent),
                          ),
                        ],
                      )
                    ]
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 4: ENGAGEMENT & SESSION HUB TAB ---
  Widget _buildEngagementHubTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live Screen Retention & Engagement Hub',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 12),

            // Session Analytics Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E2631), Color(0xFF161E27)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.teal.withOpacity(0.5)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMetricItem('Active Session', _formatSessionTime(_sessionSeconds), Icons.timer),
                      _buildMetricItem('Copilot XP', '$_userXP', Icons.stars),
                      _buildMetricItem('HUD Level', '${(_userXP / 50).floor()}', Icons.military_tech),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Daily Productivity Streaks',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 10),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('Multitasking Streak', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        Text('5 Days Active 🔥', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: 0.7,
                      backgroundColor: Colors.grey.withOpacity(0.2),
                      color: Colors.teal,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Keep Floating Copilot HUD open while working to earn dynamic XP perks and unlock exclusive HUD overlays!',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                      softWrap: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Unlocked HUD Badges',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildBadgeCard('Master Multitasker', Icons.flash_on, Colors.amber),
                _buildBadgeCard('Text Copilot Pro', Icons.text_snippet, Colors.teal),
                _buildBadgeCard('Overlay Ninja', Icons.layers, Colors.purple),
                _buildBadgeCard('Soundscape Listener', Icons.headphones, Colors.blue),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.teal, size: 24),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }

  Widget _buildBadgeCard(String title, IconData icon, Color color) {
    return Container(
      width: 155,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2631),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}