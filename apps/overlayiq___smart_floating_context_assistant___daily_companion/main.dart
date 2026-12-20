import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const OverlayIQApp());
}

class OverlayIQApp extends StatelessWidget {
  const OverlayIQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OverlayIQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const OverlayIQHomePage(),
    );
  }
}

class OverlayIQHomePage extends StatefulWidget {
  const OverlayIQHomePage({super.key});

  @override
  State<OverlayIQHomePage> createState() => _OverlayIQHomePageState();
}

class _OverlayIQHomePageState extends State<OverlayIQHomePage>
    with SingleTickerProviderStateMixin {
  int _currentTabIndex = 0;
  
  // Floating Bubble Overlay State
  bool _isOverlayEnabled = true;
  bool _isBubbleExpanded = false;
  Offset _bubblePosition = const Offset(20, 200);

  // Privacy Filter State
  bool _isPrivacyFilterActive = false;
  double _privacyOpacity = 0.55;
  Color _privacyColor = Colors.black;

  // Floating Notification Banner Simulation
  bool _showFloatingBanner = false;
  String _bannerTitle = "Smart Context Alert";
  String _bannerMessage = "Remember to pay utility bill before 5 PM today!";

  // Smart Clipboard Analyzer State
  final TextEditingController _clipboardController = TextEditingController(
    text: "Hey! Call me at +1 800-555-0199 or email contact@overlayiq.app. Also check https://overlayiq.app for updates. Total order is \$49.99.",
  );
  String _extractedPhone = "";
  String _extractedEmail = "";
  String _extractedUrl = "";
  int _wordCount = 0;
  int _charCount = 0;

  // Decision Wheel State
  final List<String> _decisionOptions = [
    "Order Pizza",
    "Cook at Home",
    "Eat Salad",
    "Burger Time",
    "Sushi Craving"
  ];
  final TextEditingController _newOptionController = TextEditingController();
  String _selectedDecision = "Tap Spin to Decide!";
  bool _isSpinning = false;
  double _wheelAngle = 0;

  // Floating Sticky Notes State
  final List<Map<String, String>> _stickyNotes = [
    {
      "title": "Wi-Fi Password",
      "body": "GuestNet_2025#Pass",
      "color": "amber"
    },
    {
      "title": "Shopping Code",
      "body": "DISCOUNT50 (Exp: Today)",
      "color": "teal"
    },
  ];
  final TextEditingController _noteTitleController = TextEditingController();
  final TextEditingController _noteBodyController = TextEditingController();

  // Gamification & Screen Engagement
  int _dailyPoints = 140;
  int _streakDays = 5;

  @override
  void initState() {
    super.initState();
    _analyzeText(_clipboardController.text);
  }

  void _analyzeText(String text) {
    setState(() {
      _charCount = text.length;
      _wordCount = text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;

      // Phone extraction regex
      final phoneRegex = RegExp(r'(\+?\d{1,3}[\s-]?)?\(?\d{3}\)?[\s-]?\d{3}[\s-]?\d{4}');
      final phoneMatch = phoneRegex.firstMatch(text);
      _extractedPhone = phoneMatch != null ? phoneMatch.group(0) ?? "" : "None detected";

      // Email extraction regex
      final emailRegex = RegExp(r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}');
      final emailMatch = emailRegex.firstMatch(text);
      _extractedEmail = emailMatch != null ? emailMatch.group(0) ?? "" : "None detected";

      // URL extraction regex
      final urlRegex = RegExp(r'https?://[^\s]+');
      final urlMatch = urlRegex.firstMatch(text);
      _extractedUrl = urlMatch != null ? urlMatch.group(0) ?? "" : "None detected";
    });
  }

  void _spinDecisionWheel() {
    if (_decisionOptions.isEmpty || _isSpinning) return;
    setState(() {
      _isSpinning = true;
      _selectedDecision = "Spinning...";
    });

    final random = Random();
    final randomSpins = random.nextInt(5) + 5;
    final selectedIndex = random.nextInt(_decisionOptions.length);
    final targetAngle = _wheelAngle + (randomSpins * 2 * pi) + (selectedIndex * (2 * pi / _decisionOptions.length));

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() {
          _wheelAngle = targetAngle;
          _selectedDecision = _decisionOptions[selectedIndex];
          _isSpinning = false;
          _dailyPoints += 10;
        });
      }
    });
  }

  void _addDecisionOption() {
    if (_newOptionController.text.trim().isNotEmpty) {
      setState(() {
        _decisionOptions.add(_newOptionController.text.trim());
        _newOptionController.clear();
      });
    }
  }

  void _addStickyNote() {
    if (_noteTitleController.text.trim().isNotEmpty) {
      setState(() {
        _stickyNotes.add({
          "title": _noteTitleController.text.trim(),
          "body": _noteBodyController.text.trim(),
          "color": "indigo",
        });
        _noteTitleController.clear();
        _noteBodyController.clear();
        _dailyPoints += 15;
      });
      Navigator.of(context).pop();
    }
  }

  void _triggerFloatingBanner(String title, String message) {
    setState(() {
      _bannerTitle = title;
      _bannerMessage = message;
      _showFloatingBanner = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // MAIN APP BODY WITH NAVIGATION
          SafeArea(
            child: Column(
              children: [
                _buildTopAppBar(),
                _buildGamificationBar(),
                Expanded(
                  child: IndexedStack(
                    index: _currentTabIndex,
                    children: [
                      _buildFloatingHubTab(),
                      _buildClipboardIntelligenceTab(),
                      _buildDecisionWheelTab(),
                      _buildStickyNotesTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // PRIVACY SCREEN SHADOW OVERLAY
          if (_isPrivacyFilterActive)
            Positioned.fill(
              child: IgnorePointer(
                ignoring: false,
                child: Container(
                  color: _privacyColor.withOpacity(_privacyOpacity),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 40,
                        right: 20,
                        child: FloatingActionButton.small(
                          backgroundColor: Colors.red,
                          onPressed: () {
                            setState(() {
                              _isPrivacyFilterActive = false;
                            });
                          },
                          child: const Icon(Icons.close, color: Colors.white),
                        ),
                      ),
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.black87,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.teal),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.shield, color: Colors.teal),
                              SizedBox(width: 10),
                              Text(
                                "Privacy Screen Active (Peeking Guard)",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // FLOATING NOTIFICATION BANNER
          if (_showFloatingBanner)
            Positioned(
              top: 50,
              left: 16,
              right: 16,
              child: Material(
                elevation: 10,
                borderRadius: BorderRadius.circular(16),
                color: Colors.indigo,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.blueAccent),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.white70,
                        child: Icon(Icons.notifications_active, color: Colors.amber),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _bannerTitle,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 15,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _bannerMessage,
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () {
                          setState(() {
                            _showFloatingBanner = false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // DRAGGABLE INTERACTIVE FLOATING BUBBLE OVERLAY
          if (_isOverlayEnabled)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    double newX = _bubblePosition.dx + details.delta.dx;
                    double newY = _bubblePosition.dy + details.delta.dy;
                    // Clamp inside screen boundary
                    newX = newX.clamp(10.0, screenSize.width - 70.0);
                    newY = newY.clamp(50.0, screenSize.height - 120.0);
                    _bubblePosition = Offset(newX, newY);
                  });
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (_isBubbleExpanded)
                      Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E2E),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: const [
                            BoxShadow(color: Colors.black87, blurRadius: 10)
                          ],
                          border: Border.all(color: Colors.indigoAccent),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildBubbleActionItem(
                              icon: Icons.shield,
                              label: "Privacy Guard",
                              color: Colors.teal,
                              onTap: () {
                                setState(() {
                                  _isPrivacyFilterActive = !_isPrivacyFilterActive;
                                  _isBubbleExpanded = false;
                                });
                              },
                            ),
                            const SizedBox(height: 8),
                            _buildBubbleActionItem(
                              icon: Icons.casino,
                              label: "Quick Wheel",
                              color: Colors.amber,
                              onTap: () {
                                setState(() {
                                  _currentTabIndex = 2;
                                  _isBubbleExpanded = false;
                                });
                              },
                            ),
                            const SizedBox(height: 8),
                            _buildBubbleActionItem(
                              icon: Icons.notifications_active,
                              label: "Smart Alert",
                              color: Colors.deepOrange,
                              onTap: () {
                                _triggerFloatingBanner("Quick Overlay Note", "Floating bubble quick action triggered!");
                                setState(() {
                                  _isBubbleExpanded = false;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    FloatingActionButton(
                      heroTag: "bubble_fab",
                      backgroundColor: Colors.indigoAccent,
                      onPressed: () {
                        setState(() {
                          _isBubbleExpanded = !_isBubbleExpanded;
                        });
                      },
                      child: Icon(
                        _isBubbleExpanded ? Icons.close : Icons.widgets,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTabIndex,
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        backgroundColor: const Color(0xFF1E1E1E),
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentTabIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: "Floating Hub",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_paste),
            label: "Clipboard IQ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.casino),
            label: "Decision Wheel",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.stars),
            label: "Sticky Notes",
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E1E),
        border: Border(bottom: BorderSide(color: Colors.white70)),
      ),
      child: Row(
        children: [
          const Icon(Icons.widgets, color: Colors.indigoAccent, size: 28),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              "OverlayIQ",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const Text(
            "Overlay Active",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(width: 6),
          Switch(
            value: _isOverlayEnabled,
            activeColor: Colors.indigoAccent,
            onChanged: (val) {
              setState(() {
                _isOverlayEnabled = val;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGamificationBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFF181824),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.stars, color: Colors.amber, size: 20),
              const SizedBox(width: 6),
              Text(
                "Points: $_dailyPoints XP",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.flash_on, color: Colors.deepOrange, size: 20),
              const SizedBox(width: 4),
              Text(
                "Daily Streak: $_streakDays Days",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBubbleActionItem({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: FLOATING HUB & PRIVACY SHADOW CONTROLS
  Widget _buildFloatingHubTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Floating Context & Screen Guard Controls",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 6),
            const Text(
              "Control dynamic floating overlay widgets and protect your screen privacy from onlookers.",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Privacy Shadow Guard Card
            Card(
              color: const Color(0xFF1E1E2E),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.shield, color: Colors.teal),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            "Privacy Shadow Guard (Public Peeking Shield)",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                            softWrap: true,
                          ),
                        ),
                        Switch(
                          value: _isPrivacyFilterActive,
                          activeColor: Colors.teal,
                          onChanged: (val) {
                            setState(() {
                              _isPrivacyFilterActive = val;
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Dims or covers your display to keep chat conversations and banking details secret when traveling.",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Shadow Opacity Level: ${(_privacyOpacity * 100).toInt()}%",
                      style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    Slider(
                      value: _privacyOpacity,
                      min: 0.2,
                      max: 0.9,
                      activeColor: Colors.teal,
                      onChanged: (val) {
                        setState(() {
                          _privacyOpacity = val;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Trigger Floating Notification Simulator Card
            Card(
              color: const Color(0xFF1E1E2E),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.notifications_active, color: Colors.deepOrange),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Create Floating Sticky Banner Alert",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigoAccent,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 45),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        _triggerFloatingBanner(
                          "Urgent Task Reminder",
                          "Meeting with Client in 15 mins. Check presentation deck!",
                        );
                      },
                      icon: const Icon(Icons.play_arrow),
                      label: const Text("Launch Floating Sticky Alert"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Quick Tips Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.lightbulb, color: Colors.amber),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Pro Tip: Drag the floating blue bubble icon anywhere around your screen edge for 1-tap fast access!",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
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

  // TAB 2: SMART CLIPBOARD & TEXT INTELLIGENCE
  Widget _buildClipboardIntelligenceTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Smart Clipboard Text Intelligence",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 6),
            const Text(
              "Paste any copied message or text block to automatically extract phone numbers, emails, links, and text stats.",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _clipboardController,
              maxLines: 4,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              onChanged: _analyzeText,
              decoration: InputDecoration(
                hintText: "Paste text here...",
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF1E1E2E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.indigoAccent),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  avatar: const Icon(Icons.text_fields, size: 16, color: Colors.blue),
                  label: Text("Words: $_wordCount", style: const TextStyle(color: Colors.white)),
                  backgroundColor: const Color(0xFF262636),
                ),
                Chip(
                  avatar: const Icon(Icons.numbers, size: 16, color: Colors.green),
                  label: Text("Chars: $_charCount", style: const TextStyle(color: Colors.white)),
                  backgroundColor: const Color(0xFF262636),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const Text(
              "Extracted Data Actions",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),

            _buildExtractedCard(
              title: "Phone Number",
              value: _extractedPhone,
              icon: Icons.phone,
              iconColor: Colors.green,
            ),
            const SizedBox(height: 10),
            _buildExtractedCard(
              title: "Email Address",
              value: _extractedEmail,
              icon: Icons.email,
              iconColor: Colors.amber,
            ),
            const SizedBox(height: 10),
            _buildExtractedCard(
              title: "Website URL",
              value: _extractedUrl,
              icon: Icons.link,
              iconColor: Colors.blueAccent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExtractedCard({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
  }) {
    final bool hasData = value != "None detected" && value.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white70),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: iconColor.withOpacity(0.2),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: hasData ? Colors.white : Colors.white70,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (hasData)
            IconButton(
              icon: const Icon(Icons.copy, color: Colors.indigoAccent, size: 20),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Copied $title: $value"),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  // TAB 3: MICRO-DECISION WHEEL
  Widget _buildDecisionWheelTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Daily Micro-Decision Picker",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 6),
            const Text(
              "Stuck on simple daily decisions? Spin the interactive wheel to decide instantly!",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            Center(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedRotation(
                        turns: _wheelAngle / (2 * pi),
                        duration: const Duration(milliseconds: 1200),
                        curve: Curves.decelerate,
                        child: Container(
                          width: 220,
                          height: 220,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF1E1E2E),
                            border: Border.all(color: Colors.indigoAccent, width: 4),
                            boxShadow: const [
                              BoxShadow(color: Colors.indigo, blurRadius: 12)
                            ],
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Text(
                                _selectedDecision,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.amber,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Positioned(
                        top: 0,
                        child: Icon(Icons.arrow_drop_down, size: 40, color: Colors.redAccent),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: _isSpinning ? null : _spinDecisionWheel,
                    icon: const Icon(Icons.casino),
                    label: Text(
                      _isSpinning ? "Spinning..." : "Spin Wheel",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newOptionController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Add decision option...",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFF1E1E2E),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.all(14),
                  ),
                  icon: const Icon(Icons.add, color: Colors.white),
                  onPressed: _addDecisionOption,
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Text(
              "Current Options List",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 8),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _decisionOptions.map((option) {
                return Chip(
                  label: Text(option, style: const TextStyle(color: Colors.white)),
                  backgroundColor: const Color(0xFF262636),
                  deleteIcon: const Icon(Icons.close, size: 16, color: Colors.grey),
                  onDeleted: () {
                    setState(() {
                      _decisionOptions.remove(option);
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 4: FLOATING STICKY NOTES
  Widget _buildStickyNotesTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Floating Sticky Notes",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Keep essential passwords, promo codes, and lists ready for quick access.",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                FloatingActionButton.small(
                  backgroundColor: Colors.indigoAccent,
                  onPressed: _showAddNoteDialog,
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 16),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _stickyNotes.length,
              itemBuilder: (context, index) {
                final note = _stickyNotes[index];
                return Card(
                  color: const Color(0xFF1E1E2E),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: ListTile,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.indigo,
                          child: Icon(Icons.stars, color: Colors.amber, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                note["title"] ?? "",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                note["body"] ?? "",
                                style: const TextStyle(color: Colors.white70, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.grey, size: 20),
                          onPressed: () {
                            setState(() {
                              _stickyNotes.removeAt(index);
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

  void _showAddNoteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E2E),
          title: const Text("New Sticky Note", style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _noteTitleController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Title",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _noteBodyController,
                style: const TextStyle(color: Colors.white),
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: "Content / Password / Code",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent),
              onPressed: _addStickyNote,
              child: const Text("Save Note", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}