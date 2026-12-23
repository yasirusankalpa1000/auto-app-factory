import 'package:flutter/material.dart';

void main() {
  runApp(const FloatBrainApp());
}

class FloatBrainApp extends StatelessWidget {
  const FloatBrainApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatBrain',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        cardColor: const Color(0xFF1E293B),
        colorScheme: const ColorScheme.dark(
          primary: Colors.indigoAccent,
          secondary: Colors.tealAccent,
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    FloatingHUDTab(),
    SmartClipboardTab(),
    AmbientSoundTab(),
    OverlaySettingsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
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
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Floating HUD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_paste),
            label: 'Text Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.volume_up),
            label: 'Ambient Studio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'HUD Controls',
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 1: FLOATING HUD CANVAS (Interactive Draggable Companion Overlay)
// -----------------------------------------------------------------------------
class FloatingHUDTab extends StatefulWidget {
  const FloatingHUDTab({Key? key}) : super(key: key);

  @override
  State<FloatingHUDTab> createState() => _FloatingHUDTabState();
}

class _FloatingHUDTabState extends State<FloatingHUDTab> {
  Offset _bubblePosition = const Offset(20, 200);
  bool _isOverlayActive = true;
  String _activeQuickNote = "Remember to hydrate & take micro-breaks!";

  void _openHUDActionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome, color: Colors.tealAccent),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'FloatBrain Quick HUD Actions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.grey),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white70),
                  const SizedBox(height: 10),
                  ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: Icon(Icons.psychology, color: Colors.white),
                    ),
                    title: const Text('Impulse Buying Pause Check'),
                    subtitle: const Text('Calculate work hours required for an item'),
                    onTap: () {
                      Navigator.pop(ctx);
                      _showImpulseDialog();
                    },
                  ),
                  ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.teal,
                      child: Icon(Icons.edit_note, color: Colors.white),
                    ),
                    title: const Text('Edit Quick Floating Note'),
                    subtitle: Text(
                      _activeQuickNote,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      _showEditNoteDialog();
                    },
                  ),
                  ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.amber,
                      child: Icon(Icons.flash_on, color: Colors.white),
                    ),
                    title: const Text('Micro Screen Break'),
                    subtitle: const Text('20-20-20 Eye visual refresh technique'),
                    onTap: () {
                      Navigator.pop(ctx);
                      _showMicroBreakDialog();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showImpulseDialog() {
    final controllerPrice = TextEditingController();
    final controllerWage = TextEditingController(text: "15.00");
    double hoursNeeded = 0;

    showDialog(
      context: context,
      builder: (ctx) {
        return SizedBox(
          builder: (dialogCtx, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1E293B),
              title: const Row(
                children: [
                  Icon(Icons.monetization_on, color: Colors.amber),
                  SizedBox(width: 8),
                  Text('Impulse Pause Check'),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Before buying, see how many hours of your life this purchase costs.',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: controllerWage,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Your Hourly Earnings (\$)',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) {
                        setDialogState(() {});
                      },
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: controllerPrice,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Item Price (\$)',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) {
                        final price = double.tryParse(val) ?? 0;
                        final wage = double.tryParse(controllerWage.text) ?? 1;
                        setDialogState(() {
                          hoursNeeded = price / (wage > 0 ? wage : 1);
                        });
                      },
                    ),
                    const SizedBox(height: 15),
                    if (hoursNeeded > 0)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.amber),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Requires ~${hoursNeeded.toStringAsFixed(1)} Hours of Work!',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.amberAccent,
                                fontSize: 16,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              hoursNeeded > 5
                                  ? 'Is this purchase worth over half a working day of effort?'
                                  : 'Small purchase, but think if it adds real value.',
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogCtx),
                  child: const Text('Close'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showEditNoteDialog() {
    final noteController = TextEditingController(text: _activeQuickNote);
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('Update Floating Sticky Note'),
          content: TextField(
            controller: noteController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Enter quick reminder...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _activeQuickNote = noteController.text;
                });
                Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showMicroBreakDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Row(
            children: [
              Icon(Icons.remove_red_eye, color: Colors.tealAccent),
              SizedBox(width: 8),
              Text('20-20-20 Micro Eye Break'),
            ],
          ),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Look at an object at least 20 feet (6 meters) away for 20 seconds to relax your eye muscles.',
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15),
              Icon(Icons.nature_people, size: 48, color: Colors.tealAccent),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Done & Refreshed'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return SafeArea(
      child: Stack(
        children: [
          // Background Canvas Content
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Banner
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.indigo, Color(0xFF312E81)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 26,
                        backgroundColor: Colors.white70,
                        child: Icon(Icons.widgets, color: Colors.tealAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Floating Companion HUD',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Drag the glowing icon anywhere on your screen. Tap it to access micro tools anytime.',
                              style: TextStyle(fontSize: 12, color: Colors.white70),
                              softWrap: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Controls & HUD Info
                Card(
                  color: const Color(0xFF1E293B),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Overlay Companion Status',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                            Switch(
                              value: _isOverlayActive,
                              activeColor: Colors.tealAccent,
                              onChanged: (val) {
                                setState(() {
                                  _isOverlayActive = val;
                                });
                              },
                            ),
                          ],
                        ),
                        const Divider(color: Colors.white70),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              _isOverlayActive ? Icons.check_circle : Icons.pause_circle_filled,
                              color: _isOverlayActive ? Colors.greenAccent : Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _isOverlayActive
                                    ? 'Float HUD Active & Ready on Screen'
                                    : 'Float HUD Paused',
                                style: const TextStyle(fontSize: 13, color: Colors.white70),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Active Sticky Note Card
                Card(
                  color: const Color(0xFF1E293B),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.push_pin, color: Colors.amberAccent, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Active Floating Note',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                              ],
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit, size: 18, color: Colors.tealAccent),
                              onPressed: _showEditNoteDialog,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.black87,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.white70),
                          ),
                          child: Text(
                            _activeQuickNote,
                            style: const TextStyle(color: Colors.white, fontSize: 13),
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Quick Tip Card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.tealAccent),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Pro Tip: FloatBrain stays on top while you browse other screens, helping you clean links and control impulse buying instantly.',
                          style: TextStyle(fontSize: 12, color: Colors.white70),
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 80), // Padding for float bubble space
              ],
            ),
          ),

          // Interactive Floating Draggable Overlay Bubble Simulation
          if (_isOverlayActive)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    double newX = _bubblePosition.dx + details.delta.dx;
                    double newY = _bubblePosition.dy + details.delta.dy;
                    // Keep within boundaries
                    newX = newX.clamp(10.0, screenSize.width - 70.0);
                    newY = newY.clamp(20.0, screenSize.height - 140.0);
                    _bubblePosition = Offset(newX, newY);
                  });
                },
                onTap: _openHUDActionSheet,
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Colors.tealAccent, Colors.indigoAccent],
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
                  child: const Center(
                    child: Icon(
                      Icons.auto_awesome,
                      color: Color(0xFF0F172A),
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 2: SMART TEXT & CLIPBOARD PARSER (Instant micro utility tools)
// -----------------------------------------------------------------------------
class SmartClipboardTab extends StatefulWidget {
  const SmartClipboardTab({Key? key}) : super(key: key);

  @override
  State<SmartClipboardTab> createState() => _SmartClipboardTabState();
}

class _SmartClipboardTabState extends State<SmartClipboardTab> {
  final TextEditingController _textController = TextEditingController(
    text: "Check out this product: https://example.com/item?utm_source=social&utm_medium=ad&id=99281. Call support at +1 (800) 555-0199 or email support@example.com for price \$49.99",
  );

  String _cleanUrl = "";
  List<String> _foundPhones = [];
  List<String> _foundEmails = [];
  int _wordCount = 0;
  double _estimatedReadTimeMinutes = 0;

  @override
  void initState() {
    super.initState();
    _analyzeText();
  }

  void _analyzeText() {
    final text = _textController.text;

    // Extract word count & read time
    final words = text.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    _wordCount = words.length;
    _estimatedReadTimeMinutes = _wordCount / 200;

    // Clean tracking URL simulation
    RegExp urlReg = RegExp(r'https?://[^\s]+');
    final match = urlReg.firstMatch(text);
    if (match != null) {
      String rawUrl = match.group(0) ?? "";
      if (rawUrl.contains('?')) {
        _cleanUrl = rawUrl.split('?')[0];
      } else {
        _cleanUrl = rawUrl;
      }
    } else {
      _cleanUrl = "No URL detected";
    }

    // Phone regex
    RegExp phoneReg = RegExp(r'\+?\d[\d\s\-\(\)]{7,}\d');
    _foundPhones = phoneReg.allMatches(text).map((m) => m.group(0)!).toList();

    // Email regex
    RegExp emailReg = RegExp(r'[a-zA-Z0-9.\_%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}');
    _foundEmails = emailReg.allMatches(text).map((m) => m.group(0)!).toList();

    setState(() {});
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
              'Smart Clipboard & Text Parser',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 4),
            const Text(
              'Paste any text to strip tracking link parameters, extract contacts & prices instantly.',
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
            const SizedBox(height: 16),

            // Input TextField
            TextField(
              controller: _textController,
              maxLines: 4,
              onChanged: (_) => _analyzeText(),
              decoration: InputDecoration(
                hintText: 'Paste text or URL here...',
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.cleaning_services, color: Colors.tealAccent),
                  onPressed: () {
                    _textController.clear();
                    _analyzeText();
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Quick Stats Chips
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAxisAlignment.center,
              children: [
                Chip(
                  avatar: const Icon(Icons.short_text, size: 16, color: Colors.tealAccent),
                  label: Text('$_wordCount Words'),
                  backgroundColor: const Color(0xFF1E293B),
                ),
                Chip(
                  avatar: const Icon(Icons.schedule, size: 16, color: Colors.amberAccent),
                  label: Text('${_estimatedReadTimeMinutes.toStringAsFixed(1)} min read'),
                  backgroundColor: const Color(0xFF1E293B),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Cleaned URL Box
            Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.link_off, color: Colors.tealAccent, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Clean Link (Tracking Tags Removed)',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _cleanUrl,
                        style: const TextStyle(color: Colors.tealAccent, fontSize: 12),
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Extracted Phone Numbers & Emails
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: const Color(0xFF1E293B),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.phone, color: Colors.indigoAccent, size: 18),
                              SizedBox(width: 6),
                              Text('Phones', style: TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          _foundPhones.isEmpty
                              ? const Text('None', style: TextStyle(color: Colors.white70, fontSize: 12))
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _foundPhones
                                      .map((p) => Text(p, style: const TextStyle(fontSize: 11, color: Colors.white70)))
                                      .toList(),
                                ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Card(
                    color: const Color(0xFF1E293B),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.email, color: Colors.purpleAccent, size: 18),
                              SizedBox(width: 6),
                              Text('Emails', style: TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          _foundEmails.isEmpty
                              ? const Text('None', style: TextStyle(color: Colors.white70, fontSize: 12))
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _foundEmails
                                      .map((e) => Text(e, style: const TextStyle(fontSize: 11, color: Colors.white70), overflow: TextOverflow.ellipsis))
                                      .toList(),
                                ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 3: AMBIENT SOUND & FOCUS STUDIO (High session duration engagement)
// -----------------------------------------------------------------------------
class AmbientSoundTab extends StatefulWidget {
  const AmbientSoundTab({Key? key}) : super(key: key);

  @override
  State<AmbientSoundTab> createState() => _AmbientSoundTabState();
}

class _AmbientSoundTabState extends State<AmbientSoundTab> {
  bool _isPlaying = false;
  String _activeTrack = "Deep Space & Forest Rain";
  double _volume = 0.7;

  final List<Map<String, dynamic>> _soundTracks = [
    {"title": "Deep Space & Forest Rain", "icon": Icons.water_drop, "color": Colors.blue},
    {"title": "Cozy Coffee Shop Ambience", "icon": Icons.coffee, "color": Colors.amber},
    {"title": "Ocean Waves & Soft Wind", "icon": Icons.waves, "color": Colors.teal},
    {"title": "White Noise Focus Stream", "icon": Icons.graphic_eq, "color": Colors.purple},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ambient Soundscape Studio',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 4),
            const Text(
              'Keep FloatBrain running in background while listening to focus audio to stay engaged.',
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
            const SizedBox(height: 20),

            // Sound Player Main Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E1B4B), Color(0xFF312E81)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    _activeTrack,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.tealAccent,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),

                  // Equalizer Graphic Simulation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(12, (index) {
                      double height = _isPlaying
                          ? (15 + ((index * 7) % 25)).toDouble()
                          : 8.0;
                      return AnimatedContainer(
                        duration: Duration(milliseconds: 300 + (index * 50)),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: 6,
                        height: height,
                        decoration: BoxDecoration(
                          color: _isPlaying ? Colors.tealAccent : Colors.white70,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 20),

                  // Play/Pause Button
                  IconButton(
                    iconSize: 54,
                    icon: Icon(
                      _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                      color: Colors.tealAccent,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPlaying = !_isPlaying;
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  // Volume Slider
                  Row(
                    children: [
                      const Icon(Icons.volume_down, color: Colors.white70, size: 20),
                      Expanded(
                        child: Slider(
                          value: _volume,
                          activeColor: Colors.tealAccent,
                          inactiveColor: Colors.white70,
                          onChanged: (val) {
                            setState(() {
                              _volume = val;
                            });
                          },
                        ),
                      ),
                      const Icon(Icons.volume_up, color: Colors.white70, size: 20),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Soundscape Library',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),

            // Track Selection Cards
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _soundTracks.length,
              itemBuilder: (ctx, index) {
                final item = _soundTracks[index];
                bool isSelected = _activeTrack == item["title"];

                return Card(
                  color: isSelected ? const Color(0xFF334155) : const Color(0xFF1E293B),
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: isSelected
                        ? const BorderSide(color: Colors.tealAccent, width: 1.5)
                        : BorderSide.none,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: (item["color"] as Color).withOpacity(0.2),
                      child: Icon(item["icon"] as IconData, color: item["color"] as Color),
                    ),
                    title: Text(
                      item["title"] as String,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    trailing: isSelected && _isPlaying
                        ? const Icon(Icons.equalizer, color: Colors.tealAccent)
                        : const Icon(Icons.play_arrow, color: Colors.grey),
                    onTap: () {
                      setState(() {
                        _activeTrack = item["title"] as String;
                        _isPlaying = true;
                      });
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// TAB 4: OVERLAY PERMISSIONS & HUD SETTINGS
// -----------------------------------------------------------------------------
class OverlaySettingsTab extends StatefulWidget {
  const OverlaySettingsTab({Key? key}) : super(key: key);

  @override
  State<OverlaySettingsTab> createState() => _OverlaySettingsTabState();
}

class _OverlaySettingsTabState extends State<OverlaySettingsTab> {
  bool _drawOverAppsPerm = true;
  bool _notificationBannerPerm = true;
  bool _autoClipboardDetect = false;
  bool _shakeToLaunch = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'HUD Overlay & System Settings',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 4),
            const Text(
              'Configure permissions and behavior for floating companion features.',
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
            const SizedBox(height: 16),

            // Settings List
            Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  SwitchListTile(
                    activeColor: Colors.tealAccent,
                    title: const Text('Display Over Apps Permission'),
                    subtitle: const Text('Allows floating HUD bubble to stay visible over other apps'),
                    secondary: const Icon(Icons.layers, color: Colors.tealAccent),
                    value: _drawOverAppsPerm,
                    onChanged: (val) {
                      setState(() {
                        _drawOverAppsPerm = val;
                      });
                    },
                  ),
                  const Divider(color: Colors.white70, height: 1),
                  SwitchListTile(
                    activeColor: Colors.tealAccent,
                    title: const Text('Floating Banner Notifications'),
                    subtitle: const Text('Show quick micro-break reminders in system drawer'),
                    secondary: const Icon(Icons.notifications, color: Colors.indigoAccent),
                    value: _notificationBannerPerm,
                    onChanged: (val) {
                      setState(() {
                        _notificationBannerPerm = val;
                      });
                    },
                  ),
                  const Divider(color: Colors.white70, height: 1),
                  SwitchListTile(
                    activeColor: Colors.tealAccent,
                    title: const Text('Auto Clipboard Auto-Clean'),
                    subtitle: const Text('Automatically strip UTM parameters when links are copied'),
                    secondary: const Icon(Icons.cleaning_services, color: Colors.amberAccent),
                    value: _autoClipboardDetect,
                    onChanged: (val) {
                      setState(() {
                        _autoClipboardDetect = val;
                      });
                    },
                  ),
                  const Divider(color: Colors.white70, height: 1),
                  SwitchListTile(
                    activeColor: Colors.tealAccent,
                    title: const Text('Shake Phone to Summon HUD'),
                    subtitle: const Text('Quick gesture to bring floating companion to center screen'),
                    secondary: const Icon(Icons.vibration, color: Colors.purpleAccent),
                    value: _shakeToLaunch,
                    onChanged: (val) {
                      setState(() {
                        _shakeToLaunch = val;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Floating Theme Picker
            const Text(
              'Floating Bubble Aesthetic',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                _buildThemeChip('Neon Cyber', Colors.tealAccent, true),
                const SizedBox(width: 8),
                _buildThemeChip('Sunset Gold', Colors.amberAccent, false),
                const SizedBox(width: 8),
                _buildThemeChip('Deep Ocean', Colors.blueAccent, false),
              ],
            ),

            const SizedBox(height: 20),

            // App Info Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white70),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FloatBrain Engine v1.0',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Designed for everyday micro-decisions, screen wellness, link parsing, and ambient daily focus.',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeChip(String label, Color color, bool isSelected) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isSelected ? color : Colors.white70),
        ),
        child: Column(
          children: [
            CircleAvatar(radius: 10, backgroundColor: color),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: Colors.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}