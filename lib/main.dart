import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const FloatingOSApp());
}

class FloatingOSApp extends StatelessWidget {
  const FloatingOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatingOS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.grey[100],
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

class _MainHomeScreenState extends State<MainHomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;

  // Floating Overlay Bubble State
  bool _isOverlayEnabled = true;
  bool _showFloatingNotification = false;
  String _notificationMessage = "FloatingOS Active: Tap dynamic bubble anytime!";
  Offset _bubblePosition = const Offset(120, 240);

  // Clipboard & Text Formatter state
  final TextEditingController _textController = TextEditingController(
    text: "Welcome to FloatingOS! Clean up your formatted text, remove extra spaces, convert case, or create instant markdown lists in seconds.",
  );
  String _textStats = "";

  // Ambient Audio Player state
  bool _isPlayingAmbient = false;
  String _currentSoundTrack = "Rainfall & Calm Waves";
  double _ambientVolume = 0.7;
  late AnimationController _waveController;

  // Decision Wheel State
  final List<String> _wheelItems = [
    "Pizza",
    "Burger",
    "Salad",
    "Sushi",
    "Tacos",
    "Pasta"
  ];
  final TextEditingController _newItemController = TextEditingController();
  double _wheelRotation = 0.0;
  bool _isSpinning = false;
  String _selectedWheelResult = "Tap SPIN to decide!";

  // Scratchpad Notes State
  final List<Map<String, String>> _notesList = [
    {"title": "Meeting Code", "body": "Passcode: 98421 - Room B", "color": "blue"},
    {"title": "Shopping Quick-List", "body": "Almond milk, Coffee beans, Oat cereal", "color": "teal"},
  ];
  final TextEditingController _noteTitleController = TextEditingController();
  final TextEditingController _noteBodyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _updateTextStats();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _textController.dispose();
    _newItemController.dispose();
    _noteTitleController.dispose();
    _noteBodyController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  void _updateTextStats() {
    final text = _textController.text;
    final words = text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;
    final chars = text.length;
    final lines = text.isEmpty ? 0 : text.split('\n').length;
    setState(() {
      _textStats = "Words: $words | Chars: $chars | Lines: $lines";
    });
  }

  void _triggerFloatingNotification(String msg) {
    setState(() {
      _notificationMessage = msg;
      _showFloatingNotification = true;
    });
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _showFloatingNotification = false;
        });
      }
    });
  }

  void _spinWheel() {
    if (_isSpinning || _wheelItems.isEmpty) return;
    setState(() {
      _isSpinning = true;
      _selectedWheelResult = "Spinning...";
    });

    final random = math.Random();
    final double extraSpins = (random.nextInt(5) + 5) * 2 * math.pi;
    final double targetAngle = _wheelRotation + extraSpins + random.nextDouble() * 2 * math.pi;

    final double startAngle = _wheelRotation;
    final int durationMs = 3000;
    final int startTime = DateTime.now().millisecondsSinceEpoch;

    void animate() {
      final now = DateTime.now().millisecondsSinceEpoch;
      final elapsed = now - startTime;
      final progress = (elapsed / durationMs).clamp(0.0, 1.0);
      final curvedProgress = Curves.decelerate.transform(progress);

      setState(() {
        _wheelRotation = startAngle + (targetAngle - startAngle) * curvedProgress;
      });

      if (progress < 1.0) {
        Future.delayed(const Duration(milliseconds: 16), animate);
      } else {
        final double normalizedAngle = _wheelRotation % (2 * math.pi);
        final double segmentAngle = (2 * math.pi) / _wheelItems.length;
        final int selectedIndex = ((2 * math.pi - normalizedAngle) / segmentAngle).floor() % _wheelItems.length;

        setState(() {
          _isSpinning = false;
          _selectedWheelResult = "Selected: ${_wheelItems[selectedIndex]}";
        });
        _triggerFloatingNotification("Decision: ${_wheelItems[selectedIndex]}");
      }
    }

    animate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.layers, color: Colors.indigo),
            SizedBox(width: 8),
            Text(
              "FloatingOS",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isOverlayEnabled ? Icons.widgets : Icons.widgets_outlined,
              color: _isOverlayEnabled ? Colors.indigo : Colors.grey,
            ),
            tooltip: "Toggle Overlay Mode",
            onPressed: () {
              setState(() {
                _isOverlayEnabled = !_isOverlayEnabled;
              });
              _triggerFloatingNotification(
                _isOverlayEnabled ? "Floating HUD Enabled!" : "Floating HUD Hidden",
              );
            },
          ),
          IconButton(
            icon: Icon(
              _isPlayingAmbient ? Icons.volume_up : Icons.volume_off,
              color: _isPlayingAmbient ? Colors.teal : Colors.grey,
            ),
            tooltip: "Ambient Audio Engine",
            onPressed: () {
              setState(() {
                _isPlayingAmbient = !_isPlayingAmbient;
              });
              _triggerFloatingNotification(
                _isPlayingAmbient ? "Ambient Sound Playing" : "Ambient Sound Muted",
              );
            },
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Stack(
        children: [
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                _buildHUDStudioTab(),
                _buildClipboardStudioTab(),
                _buildAmbientHubTab(),
                _buildDecisionScratchTab(),
              ],
            ),
          ),
          // Floating Top Notification Simulator
          if (_showFloatingNotification)
            Positioned(
              top: 10,
              left: 16,
              right: 16,
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(16),
                color: Colors.indigo,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.notifications_active, color: Colors.amber),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _notificationMessage,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _showFloatingNotification = false;
                          });
                        },
                        child: const Icon(Icons.check, color: Colors.white70, size: 20),
                      )
                    ],
                  ),
                ),
              ),
            ),
          // Simulated Floating Screen Overlay Widget
          if (_isOverlayEnabled)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetect(
                onPanUpdate: (details) {
                  setState(() {
                    _bubblePosition += details.delta;
                  });
                },
                onTap: () {
                  _triggerFloatingNotification("Floating Quick-Assistant Active!");
                },
                child: Material(
                  elevation: 10,
                  shape: const CircleBorder(),
                  color: Colors.indigo,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.indigo, Colors.blue.shade400],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Center(
                      child: Icon(Icons.touch_app, color: Colors.white, size: 28),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.phone_android),
            label: "Floating HUD",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: "Smart Clips",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: "Ambient Sound",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb),
            label: "Scratch & Spin",
          ),
        ],
      ),
    );
  }

  // TAB 1: Floating HUD Overlay Studio
  Widget _buildHUDStudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCard(
            title: "Dynamic Floating Overlay Engine",
            subtitle: "Simulate system-wide floating bubbles, persistent notification HUDs, and screen utility context shortcuts.",
            icon: Icons.layers,
            color: Colors.indigo,
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "Floating Assistant Bubble",
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Switch(
                        value: _isOverlayEnabled,
                        onChanged: (val) {
                          setState(() {
                            _isOverlayEnabled = val;
                          });
                          _triggerFloatingNotification(
                            val ? "Floating Head Displayed" : "Floating Head Hidden",
                          );
                        },
                      ),
                    ],
                  ),
                  const Text(
                    "Drag the floating blue bubble anywhere on the screen! Tap it to launch quick screen actions without leaving your active app.",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          _triggerFloatingNotification("Quick Clip Stashed to Overlay!");
                        },
                        icon: const Icon(Icons.copy, size: 16),
                        label: const Text("Push Clipboard HUD"),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          _triggerFloatingNotification("Ambient Sound Controls Floating");
                        },
                        icon: const Icon(Icons.music_note, size: 16),
                        label: const Text("Audio HUD Bubble"),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            _bubblePosition = const Offset(140, 260);
                          });
                        },
                        icon: const Icon(Icons.refresh, size: 16),
                        label: const Text("Reset Position"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "Quick Screen Utility Chips",
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildUtilityChip("Instant Regex Cleaner", Icons.cleaning_services, Colors.teal, () {
                _triggerFloatingNotification("Regex Cleaner Active");
              }),
              _buildUtilityChip("Micro Currency Scratch", Icons.monetization_on, Colors.amber, () {
                _triggerFloatingNotification("Currency Bar Loaded: \$1 = LKR 300.5");
              }),
              _buildUtilityChip("Screen Color Picker", Icons.palette, Colors.purple, () {
                _triggerFloatingNotification("Color Sampled: #3F51B5");
              }),
              _buildUtilityChip("Live Word Counter", Icons.text_fields, Colors.blue, () {
                _triggerFloatingNotification("Live Buffer: 142 Words");
              }),
            ],
          ),
          const SizedBox(height: 20),
          _buildPhonePreviewWidget(),
        ],
      ),
    );
  }

  Widget _buildPhonePreviewWidget() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.indigo.shade100),
      ),
      child: Column(
        children: [
          Row(
            children: const [
              Icon(Icons.phone_android, color: Colors.indigo, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Screen Companion Simulation Area",
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Users spend hours inside FloatingOS customizing floating dynamic heads, managing screen utilities, listening to focus audio, and pinning instant text clips.",
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  // TAB 2: Smart Clipboard Studio
  Widget _buildClipboardStudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCard(
            title: "Smart Text & Clipboard Studio",
            subtitle: "Clean format text, remove unwanted line breaks, generate bullet lists, and strip formatting effortlessly.",
            icon: Icons.content_copy,
            color: Colors.teal,
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _textController,
                    maxLines: 5,
                    onChanged: (v) => _updateTextStats(),
                    decoration: const InputDecoration(
                      hintText: "Paste raw text here to convert or format...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _textStats,
                    style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          final cleaned = _textController.text.replaceAll(RegExp(r'\s+'), ' ').trim();
                          _textController.text = cleaned;
                          _updateTextStats();
                          _triggerFloatingNotification("Extra spaces removed!");
                        },
                        icon: const Icon(Icons.cleaning_services, size: 16),
                        label: const Text("Clean Spaces"),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          _textController.text = _textController.text.toUpperCase();
                          _updateTextStats();
                          _triggerFloatingNotification("Converted to UPPERCASE");
                        },
                        icon: const Icon(Icons.text_format, size: 16),
                        label: const Text("UPPERCASE"),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          _textController.text = _textController.text.toLowerCase();
                          _updateTextStats();
                          _triggerFloatingNotification("Converted to lowercase");
                        },
                        icon: const Icon(Icons.text_fields, size: 16),
                        label: const Text("lowercase"),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          final lines = _textController.text.split('\n');
                          final bulleted = lines.where((l) => l.trim().isNotEmpty).map((l) => "• ${l.trim()}").join('\n');
                          _textController.text = bulleted;
                          _updateTextStats();
                          _triggerFloatingNotification("Converted to Bullet List");
                        },
                        icon: const Icon(Icons.format_list_bulleted, size: 16),
                        label: const Text("Make Bullet List"),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          _textController.clear();
                          _updateTextStats();
                          _triggerFloatingNotification("Text Cleared");
                        },
                        icon: const Icon(Icons.delete, size: 16),
                        label: const Text("Clear"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: Ambient Audio & Focus Hub
  Widget _buildAmbientHubTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCard(
            title: "Ambient Focus Sound Engine",
            subtitle: "Keep FloatingOS active in the background for continuous study, coding, or reading sessions with soothing audio visuals.",
            icon: Icons.tune,
            color: Colors.purple,
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _currentSoundTrack,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          Text(
                            _isPlayingAmbient ? "Playing Continuous Ambient Sound" : "Engine Paused",
                            style: TextStyle(color: _isPlayingAmbient ? Colors.green : Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      FloatingActionButton.small(
                        backgroundColor: _isPlayingAmbient ? Colors.teal : Colors.indigo,
                        onPressed: () {
                          setState(() {
                            _isPlayingAmbient = !_isPlayingAmbient;
                          });
                          _triggerFloatingNotification(
                            _isPlayingAmbient ? "Ambient Audio Started" : "Audio Stopped",
                          );
                        },
                        child: Icon(_isPlayingAmbient ? Icons.pause : Icons.play_arrow, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Animated Waveform Visualizer
                  SizedBox(
                    height: 60,
                    width: double.infinity,
                    child: AnimatedBuilder(
                      animation: _waveController,
                      builder: (context, child) {
                        return CustomPaint(
                          painter: AudioWavePainter(
                            progress: _waveController.value,
                            isPlaying: _isPlayingAmbient,
                            color: Colors.purple,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.volume_down, color: Colors.grey),
                      Expanded(
                        child: Slider(
                          value: _ambientVolume,
                          min: 0.0,
                          max: 1.0,
                          activeColor: Colors.purple,
                          onChanged: (val) {
                            setState(() {
                              _ambientVolume = val;
                            });
                          },
                        ),
                      ),
                      const Icon(Icons.volume_up, color: Colors.purple),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "Soundscapes Presets",
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          _buildSoundTrackTile("Rainfall & Calm Waves", "Nature soundscape for study", Icons.water_drop, Colors.blue),
          _buildSoundTrackTile("Deep Forest Night", "Crickets and gentle breeze", Icons.park, Colors.green),
          _buildSoundTrackTile("Cozy Coffee Shop", "Soft ambient murmur & warmth", Icons.local_cafe, Colors.orange),
          _buildSoundTrackTile("White Noise Focus", "Pure high-frequency focus stream", Icons.graphic_eq, Colors.purple),
        ],
      ),
    );
  }

  Widget _buildSoundTrackTile(String title, String desc, IconData icon, Color color) {
    final isSelected = _currentSoundTrack == title;
    return Card(
      elevation: isSelected ? 3 : 1,
      margin: const EdgeInsets.only(bottom: 8),
      color: isSelected ? color.withOpacity(0.1) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isSelected ? color : Colors.transparent, width: 1.5),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(desc, style: const TextStyle(fontSize: 12)),
        trailing: isSelected && _isPlayingAmbient
            ? const Icon(Icons.graphic_eq, color: Colors.teal)
            : const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {
          setState(() {
            _currentSoundTrack = title;
            _isPlayingAmbient = true;
          });
          _triggerFloatingNotification("Loaded Soundscape: $title");
        },
      ),
    );
  }

  // TAB 4: Scratchpad & Decision Spinner
  Widget _buildDecisionScratchTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBannerCard(
            title: "Floating Scratchpad & Decision Wheel",
            subtitle: "Keep persistent micro-notes pinned or spin the interactive wheel for instant daily micro-decisions.",
            icon: Icons.lightbulb,
            color: Colors.amber.shade800,
          ),
          const SizedBox(height: 16),
          // Interactive Decision Wheel Card
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    "Quick Decision Wheel",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _selectedWheelResult,
                    style: const TextStyle(
                      color: Colors.indigo,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: SizedBox(
                      width: 180,
                      height: 180,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Transform.rotate(
                            angle: _wheelRotation,
                            child: CustomPaint(
                              size: const Size(180, 180),
                              painter: DecisionWheelPainter(items: _wheelItems),
                            ),
                          ),
                          // Pointer indicator
                          const Positioned(
                            top: 0,
                            child: Icon(Icons.arrow_drop_down, size: 36, color: Colors.red),
                          ),
                          GestureDetector(
                            onTap: _spinWheel,
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: const BoxDecoration(
                                color: Colors.indigo,
                                shape: BoxShape.circle,
                                boxShadow: [BoxShadow(color: Colors.black87, blurRadius: 4)],
                              ),
                              child: const Center(
                                child: Text(
                                  "SPIN",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _newItemController,
                          decoration: const InputDecoration(
                            hintText: "Add option (e.g., Tacos)",
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.add_circle, color: Colors.indigo, size: 32),
                        onPressed: () {
                          if (_newItemController.text.trim().isNotEmpty) {
                            setState(() {
                              _wheelItems.add(_newItemController.text.trim());
                              _newItemController.clear();
                            });
                            _triggerFloatingNotification("Option Added to Wheel!");
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Scratchpad Notes List
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Floating Scratch Notes",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              IconButton(
                icon: const Icon(Icons.add, color: Colors.indigo),
                onPressed: () => _showAddNoteDialog(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _notesList.length,
            itemBuilder: (context, index) {
              final note = _notesList[index];
              return Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Icon(Icons.notes, color: Colors.white, size: 18),
                  ),
                  title: Text(note["title"] ?? "", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text(note["body"] ?? "", style: const TextStyle(fontSize: 12)),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.grey, size: 20),
                    onPressed: () {
                      setState(() {
                        _notesList.removeAt(index);
                      });
                      _triggerFloatingNotification("Note Deleted");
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

  void _showAddNoteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("New Scratchpad Note"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _noteTitleController,
                decoration: const InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _noteBodyController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Content Snippet",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (_noteTitleController.text.isNotEmpty) {
                  setState(() {
                    _notesList.add({
                      "title": _noteTitleController.text,
                      "body": _noteBodyController.text,
                      "color": "blue",
                    });
                    _noteTitleController.clear();
                    _noteBodyController.clear();
                  });
                  Navigator.pop(context);
                  _triggerFloatingNotification("Quick Note Saved!");
                }
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  // Helper Banner Card Widget
  Widget _buildBannerCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white70,
            radius: 24,
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  softWrap: true,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                  softWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUtilityChip(String label, IconData icon, Color color, VoidCallback onTap) {
    return ActionChip(
      avatar: Icon(icon, color: color, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      onPressed: onTap,
      backgroundColor: Colors.white,
      side: BorderSide(color: color.withOpacity(0.5)),
    );
  }
}

// Custom Painter for Animated Audio Waves
class AudioWavePainter extends CustomPainter {
  final double progress;
  final bool isPlaying;
  final Color color;

  AudioWavePainter({
    required this.progress,
    required this.isPlaying,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      color = isPlaying ? color : Colors.grey
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final double midY = size.height / 2;
    final int bars = 24;
    final double barSpacing = size.width / bars;

    for (int i = 0; i < bars; i++) {
      final double x = i * barSpacing + barSpacing / 2;
      double heightFactor = math.sin((i * 0.4) + (progress * 2 * math.pi)).abs();
      if (!isPlaying) heightFactor = 0.15;
      final double barHeight = (size.height * 0.8) * heightFactor;

      canvas.drawLine(
        Offset(x, midY - barHeight / 2),
        Offset(x, midY + barHeight / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant AudioWavePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.isPlaying != isPlaying;
  }
}

// Custom Painter for Interactive Decision Wheel
class DecisionWheelPainter extends CustomPainter {
  final List<String> items;

  DecisionWheelPainter({required this.items});

  @override
  void paint(Canvas canvas, Size size) {
    if (items.isEmpty) return;

    final double radius = size.width / 2;
    final Offset center = Offset(radius, radius);
    final double sweepAngle = (2 * math.pi) / items.length;

    final List<Color> palette = [
      Colors.indigo,
      Colors.teal,
      Colors.amber,
      Colors.deepOrange,
      Colors.purple,
      Colors.blue,
      Colors.green,
    ];

    for (int i = 0; i < items.length; i++) {
      final double startAngle = i * sweepAngle;
      final paint = Paint()
        ..color = palette[i % palette.length]
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        paint,
      );

      // Draw segment stroke
      final borderPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        borderPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant DecisionWheelPainter oldDelegate) {
    return oldDelegate.items != items;
  }
}