import 'package:flutter/material.dart';

void main() {
  runApp(const OmniFloatApp());
}

class OmniFloatApp extends StatelessWidget {
  const OmniFloatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniFloat HUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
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
  int _currentTab = 0;
  bool _isOverlayMasterEnabled = true;

  // Floating Overlay States
  bool _showClipboardBubble = true;
  bool _showStickyNotePin = true;
  bool _showMathHud = false;
  bool _showAmbientSound = false;

  // Floating Bubble Mock Positions
  Offset _clipBubbleOffset = const Offset(20, 120);
  Offset _noteBubbleOffset = const Offset(280, 180);
  Offset _mathBubbleOffset = const Offset(30, 360);

  // Quick Data State
  final List<String> _clipboardStack = [
    "Order Tracking: #TRK-98234-X",
    "https://example.com/checkout?ref=us12",
    "Client Phone: +1 (555) 019-2834",
    "Meeting Code: 893-412-09"
  ];

  String _pinnedNote = "Verify tracking #TRK-98234-X before sending confirmation email!";
  
  // Ambient Sound State
  String _activeAmbientSound = "Rainfall";
  bool _isPlayingAmbient = false;

  // Quick Math / Discount HUD Variables
  final TextEditingController _priceController = TextEditingController(text: "125.00");
  final TextEditingController _discountController = TextEditingController(text: "20");
  double _calculatedFinalPrice = 100.0;
  double _calculatedSavings = 25.0;

  // Text Sanitizer Controller
  final TextEditingController _sanitizerInputController = TextEditingController(
    text: "  Hello World!   Check this out:   http://test.com  Contact: 555-0199  "
  );
  String _sanitizedOutput = "";

  @override
  void initState() {
    super.initState() {
      _runTextSanitizer();
      _calculateDiscount();
    }
  }

  void _runTextSanitizer() {
    String raw = _sanitizerInputController.text;
    // Strip extra spaces & sanitize format
    String cleaned = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    setState(() {
      _sanitizedOutput = cleaned;
    });
  }

  void _calculateDiscount() {
    double price = double.tryParse(_priceController.text) ?? 0.0;
    double disc = double.tryParse(_discountController.text) ?? 0.0;
    double savings = price * (disc / 100.0);
    setState(() {
      _calculatedSavings = savings;
      _calculatedFinalPrice = price - savings;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main Body Content
            Column(
              children: [
                _buildTopHeader(),
                Expanded(
                  child: IndexedStack(
                    index: _currentTab,
                    children: [
                      _buildFloatingOverlayCanvasTab(),
                      _buildClipboardSanitizerTab(),
                      _buildQuickHudToolsTab(),
                      _buildNotificationStudioTab(),
                    ],
                  ),
                ),
              ],
            ),

            // Simulated Dynamic Floating Overlay Widgets (Rendered over active app view)
            if (_isOverlayMasterEnabled) ...[
              if (_showClipboardBubble) _buildDraggableClipboardBubble(),
              if (_showStickyNotePin) _buildDraggableNoteBubble(),
              if (_showMathHud) _buildDraggableMathBubble(),
            ],
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
        onTap: (index) => setState(() => _currentTab = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: "Floating HUD",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_paste),
            label: "Multi-Clip",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Quick Tools",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_active),
            label: "Overlay Hub",
          ),
        ],
      ),
    );
  }

  // HEADER BAR
  Widget _buildTopHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF1E293B),
        border: Border(bottom: BorderSide(color: Color(0xFF334155))),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.layers, color: Colors.indigoAccent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "OmniFloat Engine",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _isOverlayMasterEnabled
                      ? "System Overlay Active • Tap & drag widgets"
                      : "Floating Overlays Disabled",
                  style: TextStyle(
                    fontSize: 12,
                    color: _isOverlayMasterEnabled ? Colors.green : Colors.grey,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Switch(
            value: _isOverlayMasterEnabled,
            activeColor: Colors.indigoAccent,
            onChanged: (val) {
              setState(() {
                _isOverlayMasterEnabled = val;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(val
                      ? "Floating Screen Overlay Enabled!"
                      : "Floating Screen Overlay Paused."),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 1: FLOATING CANVAS PREVIEW & ACTIVE CONTROLS
  Widget _buildFloatingOverlayCanvasTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoBanner(
            "Screen Micro-Overlay Playground",
            "Enable floating dynamic bubbles that stay pinned above your phone screen while you read, chat, or calculate. Try dragging the floating icons on this screen!",
            Icons.touch_app,
          ),
          const SizedBox(height: 16),
          const Text(
            "Active Floating Micro-Widgets",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          _buildWidgetToggleTile(
            title: "Multi-Clip Stack Bubble",
            subtitle: "Holds copied items floating over active apps",
            icon: Icons.copy,
            color: Colors.blue,
            value: _showClipboardBubble,
            onChanged: (v) => setState(() => _showClipboardBubble = v),
          ),
          const SizedBox(height: 8),
          _buildWidgetToggleTile(
            title: "Sticky Note Pin",
            subtitle: "Pin important text/codes on screen",
            icon: Icons.pin,
            color: Colors.amber,
            value: _showStickyNotePin,
            onChanged: (v) => setState(() => _showStickyNotePin = v),
          ),
          const SizedBox(height: 8),
          _buildWidgetToggleTile(
            title: "Discount & Tip Calculator HUD",
            subtitle: "Instant floating percentage checker",
            icon: Icons.monetization_on,
            color: Colors.teal,
            value: _showMathHud,
            onChanged: (v) => setState(() => _showMathHud = v),
          ),
          const SizedBox(height: 8),
          _buildWidgetToggleTile(
            title: "Ambient Focus Sound Controller",
            subtitle: "Background sound mixer overlay",
            icon: Icons.volume_up,
            color: Colors.deepOrange,
            value: _showAmbientSound,
            onChanged: (v) => setState(() => _showAmbientSound = v),
          ),
          const SizedBox(height: 20),
          if (_showAmbientSound) _buildAmbientSoundCard(),
          const SizedBox(height: 20),
          _buildQuickAdMobPlacementPreview(),
        ],
      ),
    );
  }

  // TAB 2: MULTI-ITEM CLIPBOARD STACK & TEXT SANITIZER
  Widget _buildClipboardSanitizerTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Multi-Clipboard Stack Manager",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Store multiple copied snippets simultaneously without losing old clips.",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipboardStack.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF334155)),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.indigo.withOpacity(0.3),
                      child: Text(
                        "${index + 1}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.indigoAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _clipboardStack[index],
                        style: const TextStyle(color: Colors.white),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy, size: 18, color: Colors.tealAccent),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Copied to active clip: ${_clipboardStack[index]}"),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, size: 18, color: Colors.grey),
                      onPressed: () {
                        setState(() {
                          _clipboardStack.removeAt(index);
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          const Text(
            "Instant Text Sanitizer Engine",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Cleans invisible trailing spaces, formatting quirks, and extracts numbers.",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _sanitizerInputController,
            maxLines: 3,
            onChanged: (_) => _runTextSanitizer(),
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: "Paste raw unformatted text here...",
              hintStyle: TextStyle(color: Colors.grey),
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.indigoAccent),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF0284C7).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.lightBlue.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Sanitized Output:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.lightBlueAccent,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Sanitized text copied!"),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check, size: 16, color: Colors.lightBlueAccent),
                      label: const Text(
                        "Copy Clean",
                        style: TextStyle(color: Colors.lightBlueAccent),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _sanitizedOutput.isEmpty ? "Clean output appears here..." : _sanitizedOutput,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: QUICK MICRO-HUD TOOLS & CALCULATORS
  Widget _buildQuickHudToolsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Floating Micro Calculator HUD",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Calculate shopping discounts, split bills, and tax without switching apps.",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => _calculateDiscount(),
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: "Original Price (\$)",
                    labelStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _discountController,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => _calculateDiscount(),
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: "Discount (%)",
                    labelStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.withOpacity(0.5)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text(
                      "You Pay",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "\$${_calculatedFinalPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.tealAccent,
                      ),
                    ),
                  ],
                ),
                Container(height: 40, width: 1, color: Colors.grey.withOpacity(0.3)),
                Column(
                  children: [
                    const Text(
                      "You Save",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "\$${_calculatedSavings.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.amberAccent,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Pinned Reference Sticky Note",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "This note remains accessible over active web browsers or messaging apps.",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          TextFormField(
            initialValue: _pinnedNote,
            maxLines: 3,
            onChanged: (val) => setState(() => _pinnedNote = val),
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: "Pinned Overlay Note Text",
              labelStyle: TextStyle(color: Colors.amber),
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.amber),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 4: FLOATING NOTIFICATIONS & PERMISSION HUB
  Widget _buildNotificationStudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoBanner(
            "Floating Heads-Up Controls",
            "OmniFloat runs an ongoing floating status widget in your notification bar and overlay draw layer so you can toggle tools anywhere.",
            Icons.notifications_active,
          ),
          const SizedBox(height: 16),
          const Text(
            "Required Permissions Status",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          _buildPermissionStatusTile(
            "Display Over Other Apps",
            "Granted • Allows dynamic micro-bubbles",
            Icons.phonelink_setup,
            Colors.green,
          ),
          const SizedBox(height: 8),
          _buildPermissionStatusTile(
            "Heads-Up Notifications",
            "Granted • Enables quick notification HUD bar",
            Icons.notifications_active,
            Colors.green,
          ),
          const SizedBox(height: 8),
          _buildPermissionStatusTile(
            "Background Auto-Resume",
            "Active • Ensures clipboard memory persistence",
            Icons.security,
            Colors.blue,
          ),
          const SizedBox(height: 24),
          const Text(
            "Dynamic Notification Bar Preview",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.indigo.withOpacity(0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.widgets, color: Colors.indigoAccent, size: 20),
                    SizedBox(width: 8),
                    Text(
                      "OmniFloat Running in Background",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "Now",
                      style: TextStyle(color: Colors.grey, fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "Tap shortcuts to expand floating sticky notes or clear clipboard history.",
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildMiniNotificationBadge("Clip Stack (${_clipboardStack.length})", Icons.copy, Colors.blue),
                    _buildMiniNotificationBadge("Sticky Pin", Icons.pin, Colors.amber),
                    _buildMiniNotificationBadge("Math HUD", Icons.calculate, Colors.teal),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SIMULATED DRAGGABLE FLOATING BUBBLE 1: CLIPBOARD
  Widget _buildDraggableClipboardBubble() {
    return Positioned(
      left: _clipBubbleOffset.dx,
      top: _clipBubbleOffset.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _clipBubbleOffset += details.delta;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B).withOpacity(0.95),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.blueAccent, width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black87,
                blurRadius: 8,
                offset: Offset(0, 4),
              )
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.copy, color: Colors.blueAccent, size: 18),
              const SizedBox(width: 6),
              Text(
                "Clip Stack (${_clipboardStack.length})",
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
    );
  }

  // SIMULATED DRAGGABLE FLOATING BUBBLE 2: STICKY NOTE PIN
  Widget _buildDraggableNoteBubble() {
    return Positioned(
      left: _noteBubbleOffset.dx,
      top: _noteBubbleOffset.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _noteBubbleOffset += details.delta;
          });
        },
        child: Container(
          width: 150,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF78350F).withOpacity(0.95),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber, width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black87,
                blurRadius: 8,
                offset: Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: const [
                  Icon(Icons.pin, color: Colors.amber, size: 14),
                  SizedBox(width: 4),
                  Text(
                    "Pinned Note",
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                _pinnedNote,
                style: const TextStyle(color: Colors.white, fontSize: 11),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // SIMULATED DRAGGABLE FLOATING BUBBLE 3: DISCOUNT MATH HUD
  Widget _buildDraggableMathBubble() {
    return Positioned(
      left: _mathBubbleOffset.dx,
      top: _mathBubbleOffset.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _mathBubbleOffset += details.delta;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF064E3B).withOpacity(0.95),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.tealAccent, width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black87,
                blurRadius: 8,
                offset: Offset(0, 4),
              )
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.calculate, color: Colors.tealAccent, size: 18),
              const SizedBox(width: 6),
              Text(
                "Pay: \$${_calculatedFinalPrice.toStringAsFixed(1)}",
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
    );
  }

  // HELPER WIDGETS
  Widget _buildInfoBanner(String title, String desc, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.indigo.withOpacity(0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.indigoAccent, size: 24),
          const SizedBox(width: 12),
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
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                  softWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWidgetToggleTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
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
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: color,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildAmbientSoundCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.deepOrange.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.volume_up, color: Colors.deepOrangeAccent),
              const SizedBox(width: 8),
              const Text(
                "Ambient Background Audio",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: Icon(
                  _isPlayingAmbient ? Icons.pause : Icons.play_arrow,
                  color: Colors.deepOrangeAccent,
                ),
                onPressed: () {
                  setState(() {
                    _isPlayingAmbient = !_isPlayingAmbient;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ["Rainfall", "Cafe Noise", "White Noise", "Forest"].map((sound) {
              final isSel = _activeAmbientSound == sound;
              return ChoiceChip(
                label: Text(
                  sound,
                  style: TextStyle(
                    color: isSel ? Colors.white : Colors.grey,
                    fontSize: 12,
                  ),
                ),
                selected: isSel,
                selectedColor: Colors.deepOrange,
                backgroundColor: const Color(0xFF0F172A),
                onSelected: (val) {
                  if (val) {
                    setState(() => _activeAmbientSound = sound);
                  }
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionStatusTile(
    String title,
    String status,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 13,
                  ),
                ),
                Text(
                  status,
                  style: TextStyle(color: color, fontSize: 11),
                ),
              ],
            ),
          ),
          const Icon(Icons.check, color: Colors.green, size: 18),
        ],
      ),
    );
  }

  Widget _buildMiniNotificationBadge(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAdMobPlacementPreview() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Row(
        children: const [
          Icon(Icons.monetization_on, color: Colors.amber),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              "Ad Space Reserved • Non-Intrusive Monetization Engine Ready",
              style: TextStyle(color: Colors.grey, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}