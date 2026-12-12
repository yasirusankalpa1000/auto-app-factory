import 'package:flutter/material.dart';

void main() {
  runApp(const FloatMateApp());
}

class FloatMateApp extends StatelessWidget {
  const FloatMateApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFF0F0E17),
        cardColor: const Color(0xFF1B1A27),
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

  // Floating Overlay State
  Offset _bubblePosition = const Offset(120, 180);
  bool _isBubbleExpanded = false;
  bool _edgeLightingEnabled = true;
  bool _floatingNotificationActive = true;
  String _activeNotificationText = "New Snippet Pinned to Floating Dock";

  // Clipboard State
  final List<Map<String, String>> _clipboardItems = [
    {"tag": "Work", "content": "Meeting link: https://meet.jit.si/project-sync-99", "time": "2 mins ago"},
    {"tag": "Bank", "content": "ACC: 4092-8819-2019 (Ref: Utility Bill)", "time": "15 mins ago"},
    {"tag": "Code", "content": "git commit -m \"Fix overflow issue in overlay\"", "time": "1 hour ago"},
    {"tag": "Address", "content": "742 Evergreen Terrace, Sector 7, Springfield", "time": "3 hours ago"},
  ];
  final TextEditingController _snippetController = TextEditingController();

  // Ambient Audio State
  bool _isPlayingAmbient = false;
  double _rainVolume = 0.6;
  double _coffeeVolume = 0.3;
  double _wavesVolume = 0.5;

  // Split Bill Quick Tool State
  double _billAmount = 45.0;
  int _personCount = 3;
  double _tipPercentage = 15.0;

  @override
  void dispose() {
    _snippetController.dispose();
    super.dispose();
  }

  void _addSnippet() {
    if (_snippetController.text.trim().isNotEmpty) {
      setState(() {
        _clipboardItems.insert(0, {
          "tag": "Quick Note",
          "content": _snippetController.text.trim(),
          "time": "Just now",
        });
        _activeNotificationText = "Pinned: ${_snippetController.text.trim()}";
        _snippetController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Snippet added to Floating Dock!"),
          backgroundColor: Colors.teal,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildFloatingDockTab(),
            _buildClipboardHubTab(),
            _buildAmbientAudioTab(),
            _buildQuickToolsTab(),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white70, width: 1.0)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: const Color(0xFF161522),
          selectedItemColor: Colors.tealAccent,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.widgets),
              label: 'Floating Dock',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.content_copy),
              label: 'Clipboard Hub',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.volume_up),
              label: 'Ambient Sound',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.build),
              label: 'Quick Tools',
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: Floating Dock & Overlay Simulator
  Widget _buildFloatingDockTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader("Smart Floating Overlay Hub", "Drag, preview, and control your persistent dynamic screen floaters."),
          const SizedBox(height: 16),
          // Dynamic Edge Lighting & Notification Bar Simulator
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1C2E),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _edgeLightingEnabled ? Colors.tealAccent : Colors.grey,
                width: 1.5,
              ),
              boxShadow: [
                if (_edgeLightingEnabled)
                  BoxShadow(
                    color: Colors.tealAccent.withOpacity(0.2),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.notifications_active, color: Colors.tealAccent),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _activeNotificationText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _floatingNotificationActive ? Icons.visibility : Icons.visibility_off,
                    color: Colors.white70,
                  ),
                  onPressed: () {
                    setState(() {
                      _floatingNotificationActive = !_floatingNotificationActive;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Dynamic Floating Overlay Workspace
          const Text(
            "Interactive Floating Screen Canvas",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Container(
            height: 320,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF13121F),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white70),
            ),
            child: Stack(
              children: [
                // Grid Background Lines
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.touch_app, color: Colors.white70, size: 48),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          "Drag the floating bubble around the canvas.\nTap to expand dynamic overlay menu.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
                // Draggable Floating Pill / Island
                Positioned(
                  left: _bubblePosition.dx,
                  top: _bubblePosition.dy,
                  child: GestureDetector(
                    onPanUpdate: (details) {
                      setState(() {
                        double newX = _bubblePosition.dx + details.delta.dx;
                        double newY = _bubblePosition.dy + details.delta.dy;
                        // Constrain within preview bounds
                        if (newX < 10) newX = 10;
                        if (newX > 250) newX = 250;
                        if (newY < 10) newY = 10;
                        if (newY > 230) newY = 230;
                        _bubblePosition = Offset(newX, newY);
                      });
                    },
                    onTap: () {
                      setState(() {
                        _isBubbleExpanded = !_isBubbleExpanded;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.deepPurple, Colors.indigo],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(_isBubbleExpanded ? 16 : 30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepPurpleAccent.withOpacity(0.5),
                            blurRadius: 10,
                            spreadRadius: 1,
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  color: Colors.tealAccent,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                "FloatMate Dock",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(
                                _isBubbleExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                color: Colors.white,
                                size: 18,
                              ),
                            ],
                          ),
                          if (_isBubbleExpanded) ...[
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              crossAxisAlignment: WrapCrossAxisAlignment.center,
                              children: [
                                _buildMiniActionButton(Icons.content_paste, "Paste", () {
                                  setState(() => _activeNotificationText = "Copied latest snippet to floating bar!");
                                }),
                                _buildMiniActionButton(Icons.calculate, "Split \$", () {
                                  setState(() => _currentIndex = 3);
                                }),
                                _buildMiniActionButton(Icons.volume_up, "Audio", () {
                                  setState(() => _currentIndex = 2);
                                }),
                              ],
                            ),
                          ]
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Overlay Settings Cards
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1A27),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.palette, color: Colors.tealAccent),
                        SizedBox(width: 10),
                        Text(
                          "Screen Edge Lighting Glow",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    Switch(
                      value: _edgeLightingEnabled,
                      activeColor: Colors.tealAccent,
                      onChanged: (val) {
                        setState(() => _edgeLightingEnabled = val);
                      },
                    ),
                  ],
                ),
                const Divider(color: Colors.white70),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.bubble_chart, color: Colors.amberAccent),
                        SizedBox(width: 10),
                        Text(
                          "Persistent Dynamic Island Mode",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    Switch(
                      value: true,
                      activeColor: Colors.amberAccent,
                      onChanged: (val) {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: Dynamic Clipboard Snippet Hub
  Widget _buildClipboardHubTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader("Smart Clipboard Stack", "Collect, organize, and pin text snippets for dynamic floating access."),
          const SizedBox(height: 16),
          // Add Snippet Input
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1A27),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _snippetController,
                  maxLines: 2,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: "Type or paste quick text note / link...",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _addSnippet,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text("Pin to Dock"),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Active Clipboard Queue",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              Text(
                "${_clipboardItems.length} items",
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipboardItems.length,
            itemBuilder: (context, index) {
              final item = _clipboardItems[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1C2E),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white70),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.teal.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        item["tag"]!,
                        style: const TextStyle(color: Colors.tealAccent, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["content"]!,
                            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item["time"]!,
                            style: const TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.content_copy, color: Colors.tealAccent, size: 20),
                      onPressed: () {
                        setState(() {
                          _activeNotificationText = "Copied: ${item["content"]}";
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Copied '${item["tag"]}' snippet to clipboard!"),
                            backgroundColor: Colors.indigo,
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.white70, size: 20),
                      onPressed: () {
                        setState(() {
                          _clipboardItems.removeAt(index);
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

  // TAB 3: Ambient Audio Soundscape Engine
  Widget _buildAmbientAudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader("Ambient Work Soundscapes", "Mix focus audio background tracks while operating floaters."),
          const SizedBox(height: 20),
          // Audio Master Player Box
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2A1F45), Color(0xFF161522)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.indigoAccent.withOpacity(0.4)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isPlayingAmbient ? "Soundscape Active" : "Soundscape Paused",
                          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Multi-Track Focus Engine",
                          style: TextStyle(color: Colors.tealAccent, fontSize: 12),
                        ),
                      ],
                    ),
                    FloatingActionButton.small(
                      backgroundColor: _isPlayingAmbient ? Colors.orangeAccent : Colors.tealAccent,
                      onPressed: () {
                        setState(() {
                          _isPlayingAmbient = !_isPlayingAmbient;
                        });
                      },
                      child: Icon(
                        _isPlayingAmbient ? Icons.pause : Icons.play_arrow,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Visual Audio Waves Simulation
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(12, (index) {
                    double height = _isPlayingAmbient ? (12 + ((index * 7) % 28)).toDouble() : 6.0;
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 200 + (index * 50)),
                      width: 6,
                      height: height,
                      decoration: BoxDecoration(
                        color: _isPlayingAmbient ? Colors.tealAccent : Colors.grey.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Track Mixers",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          _buildVolumeSlider("Gentle Rain & Thunder", _rainVolume, Colors.blueAccent, (val) {
            setState(() => _rainVolume = val);
          }),
          _buildVolumeSlider("Coffee Shop Ambience", _coffeeVolume, Colors.amberAccent, (val) {
            setState(() => _coffeeVolume = val);
          }),
          _buildVolumeSlider("Deep Ocean Waves", _wavesVolume, Colors.tealAccent, (val) {
            setState(() => _wavesVolume = val);
          }),
        ],
      ),
    );
  }

  // TAB 4: Quick Floating Micro-Tools
  Widget _buildQuickToolsTab() {
    double tipAmount = (_billAmount * _tipPercentage) / 100;
    double totalAmount = _billAmount + tipAmount;
    double perPerson = totalAmount / (_personCount > 0 ? _personCount : 1);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader("Floating Quick Micro-Tools", "Instant dynamic calculations & tools without closing your main apps."),
          const SizedBox(height: 20),
          // Split Bill & Tip Quick Calculator Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1A27),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.calculate, color: Colors.tealAccent),
                    SizedBox(width: 10),
                    Text(
                      "Instant Split Bill Calculator",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Bill Amount:", style: TextStyle(color: Colors.grey)),
                    Text(
                      "\$${_billAmount.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Slider(
                  value: _billAmount,
                  min: 5.0,
                  max: 300.0,
                  activeColor: Colors.tealAccent,
                  inactiveColor: Colors.white70,
                  onChanged: (val) => setState(() => _billAmount = val),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Split Between:", style: TextStyle(color: Colors.grey)),
                    Text(
                      "$_personCount People",
                      style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, color: Colors.tealAccent),
                      onPressed: () {
                        if (_personCount > 1) setState(() => _personCount--);
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        "$_personCount",
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline, color: Colors.tealAccent),
                      onPressed: () => setState(() => _personCount++),
                    ),
                  ],
                ),
                const Divider(color: Colors.white70, height: 24),
                // Results Breakdown
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF13121F),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text("Per Person", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text(
                            "\$${perPerson.toStringAsFixed(2)}",
                            style: const TextStyle(color: Colors.tealAccent, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Container(width: 1, height: 35, color: Colors.white70),
                      Column(
                        children: [
                          const Text("Total + Tip", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text(
                            "\$${totalAmount.toStringAsFixed(2)}",
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Screen Ruler & Color Overlay Simulator Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1A27),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Screen Keep-Alive & Night Overlay",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Prevent screen dimming while referencing notes or tutorials.",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.flash_on, color: Colors.amber, size: 16),
                      label: const Text("Always On"),
                      backgroundColor: const Color(0xFF242238),
                    ),
                    Chip(
                      avatar: const Icon(Icons.opacity, color: Colors.cyanAccent, size: 16),
                      label: const Text("Warm Filter"),
                      backgroundColor: const Color(0xFF242238),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper UI Components
  Widget _buildHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildMiniActionButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.tealAccent, size: 14),
            const SizedBox(width: 4),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _buildVolumeSlider(String label, double value, Color accentColor, ValueChanged<double> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1A27),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white70),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
              Text("${(value * 100).toInt()}%", style: TextStyle(color: accentColor, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          Slider(
            value: value,
            activeColor: accentColor,
            inactiveColor: Colors.white70,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}