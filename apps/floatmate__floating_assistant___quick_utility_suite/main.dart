import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const FloatMateApp());
}

class FloatMateApp extends StatelessWidget {
  const FloatMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatMate',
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

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  // Floating Overlay State Simulator
  bool _isOverlayEnabled = true;
  Offset _bubblePosition = const Offset(20, 150);
  bool _isBubbleExpanded = false;

  // Clip History Data
  final List<Map<String, String>> _clipboardHistory = [
    {
      'type': 'Link',
      'content': 'https://flutter.dev/docs/development/ui',
      'time': 'Just now',
    },
    {
      'type': 'Phone',
      'content': '+1 (555) 234-5678',
      'time': '10 mins ago',
    },
    {
      'type': 'Email',
      'content': 'support@floatmate.app',
      'time': '1 hr ago',
    },
  ];

  // Quick Notes List
  final List<String> _quickStickyNotes = [
    '💡 Key meeting code: 893-204-11',
    '🛒 Pick up groceries after 6 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main Active Screen View
          IndexedStack(
            index: _currentIndex,
            children: [
              _buildFloatingStudioTab(),
              _buildClipboardHubTab(),
              _buildAmbientLoungeTab(),
              _buildEyeGuardTab(),
            ],
          ),

          // Draggable Floating Assistant Overlay Simulator
          if (_isOverlayEnabled) _buildDraggableFloatingBubble(),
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
        indicatorColor: Colors.indigo,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined, color: Colors.white70),
            selectedIcon: Icon(Icons.widgets, color: Colors.white),
            label: 'Studio',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_paste_outlined, color: Colors.white70),
            selectedIcon: Icon(Icons.content_paste, color: Colors.white),
            label: 'Clipboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.volume_up_outlined, color: Colors.white70),
            selectedIcon: Icon(Icons.volume_up, color: Colors.white),
            label: 'Ambient',
          ),
          NavigationDestination(
            icon: Icon(Icons.remove_red_eye_outlined, color: Colors.white70),
            selectedIcon: Icon(Icons.remove_red_eye, color: Colors.white),
            label: 'Eye Guard',
          ),
        ],
      ),
    );
  }

  // Floating Overlay Bubble Simulator
  Widget _buildDraggableFloatingBubble() {
    return Positioned(
      left: _bubblePosition.dx,
      top: _bubblePosition.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _bubblePosition += details.delta;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.indigo.withOpacity(0.95),
            borderRadius: BorderRadius.circular(_isBubbleExpanded ? 16 : 30),
            boxShadow: [
              BoxShadow(
                color: Colors.indigo.withOpacity(0.5),
                blurRadius: 12,
                spreadRadius: 2,
              )
            ],
            border: Border.all(color: Colors.white70, width: 1.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isBubbleExpanded = !_isBubbleExpanded;
                      });
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.amber,
                      radius: 20,
                      child: Icon(
                        _isBubbleExpanded ? Icons.close : Icons.flash_on,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                  ),
                  if (_isBubbleExpanded) ...[
                    const SizedBox(width: 8),
                    const Text(
                      'FloatMate Quick',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
              if (_isBubbleExpanded) ...[
                const Divider(color: Colors.white70, height: 16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildMiniOverlayAction(Icons.edit, 'Note', () {
                      _showAddNoteDialog();
                    }),
                    const SizedBox(width: 8),
                    _buildMiniOverlayAction(Icons.transform, 'Convert', () {
                      _showQuickConverterModal();
                    }),
                    const SizedBox(width: 8),
                    _buildMiniOverlayAction(Icons.notifications, 'Alert', () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('🔔 Floating Notification Demo Triggered!'),
                          duration: Duration(seconds: 2),
                          backgroundColor: Colors.teal,
                        ),
                      );
                    }),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMiniOverlayAction(
      IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: Floating Studio
  Widget _buildFloatingStudioTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'FloatMate Studio',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Smart screen overlay & micro-helper',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.green, width: 1),
                  ),
                  child: Row(
                    children: const [
                      CircleAvatar(backgroundColor: Colors.green, radius: 4),
                      SizedBox(width: 6),
                      Text(
                        'Active Overlay',
                        style: TextStyle(
                            color: Colors.green,
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Dynamic Overlay Toggle Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white70,
                    radius: 24,
                    child: Icon(Icons.layers, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Floating Assistant Bubble',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Drag bubble anywhere on screen for instant micro-tools.',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isOverlayEnabled,
                    activeColor: Colors.amber,
                    onChanged: (val) {
                      setState(() {
                        _isOverlayEnabled = val;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Floating Sticky Scratchpad Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Floating Sticky Scratchpad',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: _showAddNoteDialog,
                  icon: const Icon(Icons.add_circle, color: Colors.amber, size: 28),
                ),
              ],
            ),
            const SizedBox(height: 10),

            if (_quickStickyNotes.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    'No quick notes saved yet. Tap + to add one!',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _quickStickyNotes.length,
                itemBuilder: (context, index) {
                  final note = _quickStickyNotes[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            note,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 14),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete,
                              color: Colors.redAccent, size: 20),
                          onPressed: () {
                            setState(() {
                              _quickStickyNotes.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),

            const SizedBox(height: 24),

            // Fast Micro Utilities Grid
            const Text(
              'Instant Micro Utilities',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                _buildUtilityTile(
                  icon: Icons.transform,
                  title: 'Micro Converter',
                  subtitle: 'Currency & Units',
                  color: Colors.purple,
                  onTap: _showQuickConverterModal,
                ),
                _buildUtilityTile(
                  icon: Icons.content_copy,
                  title: 'Text Cleaner',
                  subtitle: 'Strip links & space',
                  color: Colors.teal,
                  onTap: () => setState(() => _currentIndex = 1),
                ),
                _buildUtilityTile(
                  icon: Icons.graphic_eq,
                  title: 'Focus Ambient',
                  subtitle: 'Background sounds',
                  color: Colors.orange,
                  onTap: () => setState(() => _currentIndex = 2),
                ),
                _buildUtilityTile(
                  icon: Icons.visibility,
                  title: 'Eye Rest Guard',
                  subtitle: '20-20-20 Micro Timer',
                  color: Colors.cyan,
                  onTap: () => setState(() => _currentIndex = 3),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUtilityTile({
    required IconData icon,
    required String title,
    required String subtitle,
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
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              radius: 18,
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: Smart Clipboard Hub
  Widget _buildClipboardHubTab() {
    final TextEditingController inputController = TextEditingController();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Smart Clipboard & Extractor',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Automatically extract emails, phones, and clean dynamic clips.',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Input Tester Box
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: inputController,
                    style: const TextStyle(color: Colors.white),
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Paste messy raw text here to extract data...',
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          final text = inputController.text;
                          if (text.isNotEmpty) {
                            setState(() {
                              _clipboardHistory.insert(0, {
                                'type': 'Raw Clip',
                                'content': text,
                                'time': 'Just now',
                              });
                            });
                            inputController.clear();
                          }
                        },
                        icon: const Icon(Icons.save_outlined, size: 18),
                        label: const Text('Save Clip'),
                      ),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.amber,
                        ),
                        onPressed: () {
                          final raw = inputController.text;
                          if (raw.isNotEmpty) {
                            final cleaned = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
                            inputController.text = cleaned;
                          }
                        },
                        icon: const Icon(Icons.cleaning_services, size: 18),
                        label: const Text('Clean Spaces'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Clip History & Auto Extracts',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _clipboardHistory.length,
              itemBuilder: (context, index) {
                final clip = _clipboardHistory[index];
                Color badgeColor = Colors.blue;
                if (clip['type'] == 'Phone') badgeColor = Colors.green;
                if (clip['type'] == 'Email') badgeColor = Colors.purple;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white70),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: badgeColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          clip['type'] ?? 'Text',
                          style: TextStyle(
                            color: badgeColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              clip['content'] ?? '',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 13),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              clip['time'] ?? '',
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy,
                            color: Colors.white70, size: 18),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Copied to clipboard!'),
                              duration: Duration(seconds: 1),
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

  // TAB 3: Ambient Focus Lounge
  Widget _buildAmbientLoungeTab() {
    return const AmbientFocusLoungeView();
  }

  // TAB 4: Eye Rest Guard
  Widget _buildEyeGuardTab() {
    return const EyeGuardView();
  }

  // Dialogs & Modals
  void _showAddNoteDialog() {
    final TextEditingController noteCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Add Floating Sticky Note',
            style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: noteCtrl,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Type your fast reminder...',
            hintStyle: TextStyle(color: Colors.white70),
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            onPressed: () {
              if (noteCtrl.text.isNotEmpty) {
                setState(() {
                  _quickStickyNotes.insert(0, noteCtrl.text);
                });
                Navigator.pop(ctx);
              }
            },
            child: const Text('Save Note',
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showQuickConverterModal() {
    double inputVal = 100.0;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SizedBox(
          builder: (context, setModalState) {
            final usdToLkr = (inputVal * 305.50).toStringAsFixed(2);
            final eurToUsd = (inputVal * 1.08).toStringAsFixed(2);
            final kmToMiles = (inputVal * 0.621371).toStringAsFixed(2);

            return Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Floating Instant Micro Converter',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Enter Base Value',
                        labelStyle: TextStyle(color: Colors.amber),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) {
                        setModalState(() {
                          inputVal = double.tryParse(val) ?? 0.0;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildConversionRow('USD to LKR', '\$$inputVal USD = LKR $usdToLkr'),
                    _buildConversionRow('EUR to USD', '€$inputVal EUR = \$$eurToUsd USD'),
                    _buildConversionRow('Km to Miles', '$inputVal km = $kmToMiles miles'),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildConversionRow(String label, String result) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          Text(
            result,
            style: const TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

// Stateful Ambient Focus Lounge View with Audio Visualizer
class AmbientFocusLoungeView extends StatefulWidget {
  const AmbientFocusLoungeView({super.key});

  @override
  State<AmbientFocusLoungeView> createState() => _AmbientFocusLoungeViewState();
}

class _AmbientFocusLoungeViewState extends State<AmbientFocusLoungeView>
    with SingleTickerProviderStateMixin {
  bool _isPlaying = false;
  double _rainVolume = 0.8;
  double _cafeVolume = 0.4;
  double _wavesVolume = 0.2;

  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ambient Focus Lounge',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Mix subtle background soundscapes for maximum work productivity.',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Player Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4C1D95), Color(0xFF1E1B4B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.amber,
                        radius: 24,
                        child: Icon(
                          _isPlaying ? Icons.graphic_eq : Icons.music_note,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isPlaying ? 'Playing Soundscape Mix' : 'Sound Engine Paused',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const Text(
                              'Soft Rain + Coffee Shop Ambient',
                              style: TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        iconSize: 42,
                        icon: Icon(
                          _isPlaying
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_fill,
                          color: Colors.amber,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPlaying = !_isPlaying;
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Animated Visualizer Bars
                  AnimatedBuilder(
                    animation: _animController,
                    builder: (context, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(16, (index) {
                          double factor = math.sin((_animController.value * math.pi) + (index * 0.4)).abs();
                          double height = _isPlaying ? (10 + (factor * 35)) : 6.0;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 100),
                            width: 6,
                            height: height,
                            decoration: BoxDecoration(
                              color: _isPlaying ? Colors.amber : Colors.white70,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Multi-Track Sound Mixer',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            _buildSoundSlider('🌧️ Gentle Rain', _rainVolume, (val) {
              setState(() => _rainVolume = val);
            }),
            _buildSoundSlider('☕ Cozy Cafe', _cafeVolume, (val) {
              setState(() => _cafeVolume = val);
            }),
            _buildSoundSlider('🌊 Ocean Waves', _wavesVolume, (val) {
              setState(() => _wavesVolume = val);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSoundSlider(
      String label, double value, ValueChanged<double> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                '${(value * 100).toInt()}%',
                style: const TextStyle(color: Colors.amber, fontSize: 12),
              ),
            ],
          ),
          Slider(
            value: value,
            activeColor: Colors.amber,
            inactiveColor: Colors.white70,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

// Stateful Eye Guard View with 20-20-20 Rule Helper
class EyeGuardView extends StatefulWidget {
  const EyeGuardView({super.key});

  @override
  State<EyeGuardView> createState() => _EyeGuardViewState();
}

class _EyeGuardViewState extends State<EyeGuardView> {
  int _blinkCount = 0;
  bool _isBreakTimerActive = false;
  int _secondsRemaining = 20;

  void _start20SecondRest() {
    setState(() {
      _isBreakTimerActive = true;
      _secondsRemaining = 20;
    });

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      if (_secondsRemaining > 1) {
        setState(() {
          _secondsRemaining--;
        });
        return true;
      } else {
        setState(() {
          _isBreakTimerActive = false;
          _secondsRemaining = 20;
        });
        return false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Eye Strain Guard (20-20-20)',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Every 20 minutes, look 20 feet away for 20 seconds to prevent digital eye fatigue.',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Active Eye Guard Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F766E), Color(0xFF134E4A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(Icons.remove_red_eye, color: Colors.tealAccent, size: 50),
                  const SizedBox(height: 10),
                  Text(
                    _isBreakTimerActive
                        ? 'Look at an object 20 feet away!'
                        : 'Ready for Eye Micro-Break?',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isBreakTimerActive
                        ? '$_secondsRemaining SECONDS LEFT'
                        : 'Tap below to initiate 20-second eye relaxation sequence.',
                    style: TextStyle(
                      color: _isBreakTimerActive ? Colors.amber : Colors.white70,
                      fontSize: _isBreakTimerActive ? 22 : 12,
                      fontWeight: _isBreakTimerActive
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                    ),
                    onPressed: _isBreakTimerActive ? null : _start20SecondRest,
                    child: const Text(
                      'Start 20-Sec Rest Now',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Interactive Eye Focus Exercise',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Rapid Blink Counter',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Blink naturally 10 times to re-moisturize eyes.',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Blinks Logged: $_blinkCount / 10',
                          style: const TextStyle(
                            color: Colors.amber,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _blinkCount = (_blinkCount + 1) % 11;
                      });
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: CircleAvatar(
                      backgroundColor: Colors.indigo,
                      radius: 28,
                      child: const Icon(Icons.touch_app, color: Colors.white),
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
}