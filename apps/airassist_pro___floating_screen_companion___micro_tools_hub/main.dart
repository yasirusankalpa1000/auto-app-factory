import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const AirAssistApp());
}

class AirAssistApp extends StatelessWidget {
  const AirAssistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AirAssist Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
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

  // Global State for Sticky Notes
  final List<Map<String, String>> _stickyNotes = [
    {'title': 'Bank Account', 'content': 'ACC: 9874-2341-1102 | SWIFT: AIRSL', 'color': 'purple'},
    {'title': 'WiFi Guest', 'content': 'SSID: Hub_5G_Guest | Pass: Connect2025!', 'color': 'teal'},
  ];

  // Active Floating Overlay Settings
  bool _isOverlayEnabled = true;
  double _bubbleSize = 56.0;
  double _bubbleOpacity = 0.9;
  Offset _bubblePosition = const Offset(140, 200);
  String _activeWidgetTool = 'Quick Sanitizer';

  // Floating Notification Toast Simulation
  String? _simulatedNotification;

  void _showFloatingToast(String message) {
    setState(() {
      _simulatedNotification = message;
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _simulatedNotification = null;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildFloatingOverlayStudioPage(),
      _buildTextSanitizerPage(),
      _buildMicroToolsPage(),
      _buildPermissionsAndAlertsPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E2C),
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.widgets, color: Colors.deepPurpleAccent),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'AirAssist Pro',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green, width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.check_circle, color: Colors.green, size: 14),
                  SizedBox(width: 4),
                  Text(
                    'HUD Active',
                    style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Simulated Floating Toast Notification Overlay
            if (_simulatedNotification != null)
              Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black87, blurRadius: 10, offset: Offset(0, 4)),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.notifications_active, color: Colors.amber, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _simulatedNotification!,
                        style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.check, color: Colors.white, size: 18),
                      onPressed: () {
                        setState(() {
                          _simulatedNotification = null;
                        });
                      },
                    )
                  ],
                ),
              ),

            // Main Tab View
            Expanded(
              child: pages[_currentIndex],
            ),

            // AdMob Native Banner Simulation Container (Monetization Anchor)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              color: const Color(0xFF181824),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'AD',
                      style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Monetization Ready: AdMob Banner Slot Enabled',
                      style: TextStyle(color: Colors.grey, fontSize: 11),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Icon(Icons.info_outline, color: Colors.grey, size: 16),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (idx) => setState(() => _currentIndex = idx),
        selectedItemColor: Colors.deepPurpleAccent,
        unselectedItemColor: Colors.grey,
        backgroundColor: const Color(0xFF1E1E2C),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Overlay Dock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cleaning_services),
            label: 'Sanitizer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build),
            label: 'Micro Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alerts & Hub',
          ),
        ],
      ),
    );
  }

  // TAB 1: Interactive Floating Overlay Studio
  Widget _buildFloatingOverlayStudioPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: 'Floating Screen Companion Engine',
            subtitle: 'Interactive live preview of your floating dynamic quick-dock running over target apps.',
            icon: Icons.layers,
          ),
          const SizedBox(height: 16),

          // Interactive Virtual Phone Screen Simulator
          Text(
            'Interactive Dock Canvas Simulator',
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            height: 280,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A26),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.deepPurple.withOpacity(0.5), width: 2),
            ),
            child: Stack(
              children: [
                // Simulated Background Wallpaper / App
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(radius: 12, backgroundColor: Colors.indigo),
                            const SizedBox(width: 8),
                            Text('Active Target App (Browser / Chat)', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          height: 14,
                          decoration: BoxDecoration(color: Colors.white70, borderRadius: BorderRadius.circular(6)),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 200,
                          height: 14,
                          decoration: BoxDecoration(color: Colors.white70, borderRadius: BorderRadius.circular(6)),
                        ),
                        const Spacer(),
                        Center(
                          child: Text(
                            'Drag the Assist Bubble freely around your display!',
                            style: TextStyle(color: Colors.grey[500], fontSize: 11),
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                // Interactive Draggable Floating Bubble
                Positioned(
                  left: _bubblePosition.dx,
                  top: _bubblePosition.dy,
                  child: GestureDetector(
                    onPanUpdate: (details) {
                      setState(() {
                        double newX = (_bubblePosition.dx + details.delta.dx).clamp(0.0, 260.0);
                        double newY = (_bubblePosition.dy + details.delta.dy).clamp(0.0, 200.0);
                        _bubblePosition = Offset(newX, newY);
                      });
                    },
                    onTap: () {
                      _showFloatingToast('AirAssist Overlay Dock triggered for: $_activeWidgetTool');
                    },
                    child: Opacity(
                      opacity: _bubbleOpacity,
                      child: Container(
                        width: _bubbleSize,
                        height: _bubbleSize,
                        decoration: BoxDecoration(
                          color: Colors.deepPurpleAccent,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.deepPurpleAccent.withOpacity(0.6),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.bolt, color: Colors.white, size: 28),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Customization Controls Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2C),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dock & Overlay Controls',
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Display Above Other Apps Service', style: TextStyle(color: Colors.white, fontSize: 14)),
                  subtitle: const Text('Keep companion bubble visible globally', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  value: _isOverlayEnabled,
                  activeColor: Colors.deepPurpleAccent,
                  onChanged: (val) {
                    setState(() {
                      _isOverlayEnabled = val;
                    });
                    _showFloatingToast(val ? 'Overlay Service Started' : 'Overlay Service Suspended');
                  },
                ),
                const Divider(color: Colors.white70),
                Text('Bubble Size: ${_bubbleSize.toInt()} px', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                Slider(
                  value: _bubbleSize,
                  min: 40.0,
                  max: 80.0,
                  activeColor: Colors.deepPurpleAccent,
                  onChanged: (val) => setState(() => _bubbleSize = val),
                ),
                Text('Transparency / Opacity: ${(_bubbleOpacity * 100).toInt()}%', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                Slider(
                  value: _bubbleOpacity,
                  min: 0.3,
                  max: 1.0,
                  activeColor: Colors.deepPurpleAccent,
                  onChanged: (val) => setState(() => _bubbleOpacity = val),
                ),
                const SizedBox(height: 8),
                const Text('Active Overlay Quick Tool:', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAxisAlignment.start,
                  children: ['Quick Sanitizer', 'Split Expenses', 'Sticky Notes', 'Color Sampler'].map((tool) {
                    final isSelected = _activeWidgetTool == tool;
                    return ChoiceChip(
                      label: Text(tool, style: TextStyle(color: isSelected ? Colors.white : Colors.grey[300], fontSize: 12)),
                      selected: isSelected,
                      selectedColor: Colors.deepPurple,
                      backgroundColor: const Color(0xFF2A2A3D),
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _activeWidgetTool = tool;
                          });
                          _showFloatingToast('Floating Quick Action set to: $tool');
                        }
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: Smart Link Cleaner & Text Sanitizer
  Widget _buildTextSanitizerPage() {
    return const SanitizerTabBody();
  }

  // TAB 3: Micro-Tools Suite (Expense Splitter & Sticky Snippet Stack)
  Widget _buildMicroToolsPage() {
    return MicroToolsTabBody(
      notes: _stickyNotes,
      onAddNote: (title, content, color) {
        setState(() {
          _stickyNotes.add({'title': title, 'content': content, 'color': color});
        });
        _showFloatingToast('New Snippet Note Created!');
      },
      onDeleteNote: (index) {
        setState(() {
          _stickyNotes.removeAt(index);
        });
        _showFloatingToast('Snippet deleted');
      },
      onTriggerToast: _showFloatingToast,
    );
  }

  // TAB 4: Permissions & Alerts Assistant Hub
  Widget _buildPermissionsAndAlertsPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: 'System Integration & Permissions Assistant',
            subtitle: 'Configure device permissions to maximize dynamic floating features and active background tools.',
            icon: Icons.settings,
          ),
          const SizedBox(height: 16),

          // Active Permissions Checklist Matrix
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2C),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Permission Diagnostic Status',
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildPermissionStatusTile(
                  title: 'Display Above Other Apps',
                  description: 'Required for dynamic floating companion bubble overlay.',
                  isGranted: true,
                  icon: Icons.layers,
                ),
                const Divider(color: Colors.white70),
                _buildPermissionStatusTile(
                  title: 'Floating Notification Access',
                  description: 'Enables quick-action notification banners across apps.',
                  isGranted: true,
                  icon: Icons.notifications,
                ),
                const Divider(color: Colors.white70),
                _buildPermissionStatusTile(
                  title: 'Clipboard Auto-Sanitization',
                  description: 'Scans copied text in background to auto-strip tracking URLs.',
                  isGranted: true,
                  icon: Icons.content_paste,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // User Engagement & Time Saved Dashboard Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.indigo, Colors.deepPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.stars, color: Colors.amber, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'Daily Efficiency Stats',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatColumn('18', 'Links Cleaned'),
                    Container(height: 30, width: 1, color: Colors.white70),
                    _buildStatColumn('42 mins', 'App Time Saved'),
                    Container(height: 30, width: 1, color: Colors.white70),
                    _buildStatColumn('35', 'Quick Actions'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Test Dynamic Toast Triggers
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.bolt, color: Colors.white),
            label: const Text('Simulate System Floating Toast Alert', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            onPressed: () {
              _showFloatingToast('Floating Assistant is actively monitoring copied snippets!');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionStatusTile({
    required String title,
    required String description,
    required bool isGranted,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isGranted ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.2),
            child: Icon(icon, color: isGranted ? Colors.green : Colors.orange, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                Text(description, style: const TextStyle(color: Colors.grey, fontSize: 11), softWrap: true),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isGranted ? Colors.green : Colors.orange,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              isGranted ? 'ACTIVE' : 'GRANT',
              style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }

  Widget _buildHeaderCard({required String title, required String subtitle, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white70),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.deepPurple,
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold), softWrap: true),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12), softWrap: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Stateful Tab Body for Smart Link Cleaner & Text Sanitizer
class SanitizerTabBody extends StatefulWidget {
  const SanitizerTabBody({super.key});

  @override
  State<SanitizerTabBody> createState() => _SanitizerTabBodyState();
}

class _SanitizerTabBodyState extends State<SanitizerTabBody> {
  final TextEditingController _inputController = TextEditingController(
    text: 'Check this out https://store.example.com/item?id=8849&utm_source=facebook&fbclid=IwAR29x9340! Contact info: +1-555-0199 or support@example.com',
  );

  String _sanitizedText = '';
  List<String> _extractedLinks = [];
  List<String> _extractedPhones = [];
  List<String> _extractedEmails = [];

  @override
  void initState() {
    super.initState();
    _processText();
  }

  void _processText() {
    String raw = _inputController.text;

    // Remove tracking parameters (utm_*, fbclid, gclid, ref)
    String cleaned = raw.replaceAll(RegExp(r'(\?|&)(utm_[^&]+|fbclid=[^&]+|gclid=[^&]+|ref=[^&]+)'), '');

    // Extract emails
    final emailMatches = RegExp(r'[a-zA-Z0-9.\_%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}').allMatches(raw);
    List<String> emails = emailMatches.map((m) => m.group(0)!).toList();

    // Extract phone numbers
    final phoneMatches = RegExp(r'\+?[0-9]{1,4}?[-. ]?\(?[0-9]{1,3}?\)?[-. ]?[0-9]{3,4}[-. ]?[0-9]{3,4}').allMatches(raw);
    List<String> phones = phoneMatches.map((m) => m.group(0)!).where((p) => p.length >= 7).toList();

    // Extract links
    final linkMatches = RegExp(r'https?://[^\s]+').allMatches(cleaned);
    List<String> links = linkMatches.map((m) => m.group(0)!).toList();

    setState(() {
      _sanitizedText = cleaned;
      _extractedEmails = emails;
      _extractedPhones = phones;
      _extractedLinks = links;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2C),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Raw Messy Text / URL', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
                      onPressed: () {
                        _inputController.clear();
                        _processText();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _inputController,
                  maxLines: 4,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  onChanged: (_) => _processText(),
                  decoration: InputDecoration(
                    hintText: 'Paste messy tracking links or formatted text here...',
                    hintStyle: const TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: const Color(0xFF14141E),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: const Icon(Icons.content_paste, size: 16, color: Colors.white),
                        label: const Text('Paste Clipboard', style: TextStyle(color: Colors.white, fontSize: 12)),
                        onPressed: () async {
                          ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
                          if (data != null && data.text != null) {
                            _inputController.text = data.text!;
                            _processText();
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.deepPurpleAccent),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: const Icon(Icons.cleaning_services, size: 16, color: Colors.deepPurpleAccent),
                        label: const Text('Auto-Sanitize', style: TextStyle(color: Colors.deepPurpleAccent, fontSize: 12)),
                        onPressed: _processText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Output Sanitized Result Box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2C),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.green.withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.check_circle, color: Colors.green, size: 18),
                        SizedBox(width: 6),
                        Text('Clean Sanitized Output', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy, color: Colors.green, size: 20),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: _sanitizedText));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Clean text copied to clipboard!')),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SelectableText(
                  _sanitizedText.isEmpty ? 'No content to sanitize.' : _sanitizedText,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Smart Key Extractions (Phones, Emails, Clean Links)
          const Text('Extracted Actionable Data Cards', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),

          if (_extractedLinks.isNotEmpty) ...[
            _buildExtractionCategory('Clean Links (Trackers Removed)', Icons.link, _extractedLinks, Colors.blue),
            const SizedBox(height: 10),
          ],
          if (_extractedPhones.isNotEmpty) ...[
            _buildExtractionCategory('Extracted Contacts / Phones', Icons.phone, _extractedPhones, Colors.orange),
            const SizedBox(height: 10),
          ],
          if (_extractedEmails.isNotEmpty) ...[
            _buildExtractionCategory('Extracted Email Addresses', Icons.email, _extractedEmails, Colors.purple),
          ],
          if (_extractedLinks.isEmpty && _extractedPhones.isEmpty && _extractedEmails.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF181824),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'No tracking parameters, emails, or phone numbers detected in this text.',
                style: TextStyle(color: Colors.grey, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildExtractionCategory(String title, IconData icon, List<String> items, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: accentColor, size: 16),
              const SizedBox(width: 8),
              Text(title, style: TextStyle(color: accentColor, fontSize: 13, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAxisAlignment.start,
            children: items.map((item) {
              return ActionChip(
                backgroundColor: const Color(0xFF2A2A3D),
                avatar: const Icon(Icons.copy, size: 12, color: Colors.white70),
                label: Text(
                  item,
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: item));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Copied "$item" to clipboard!')),
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// Stateful Tab Body for Micro Tools (Expense Splitter & Sticky Snippet Stack)
class MicroToolsTabBody extends StatefulWidget {
  final List<Map<String, String>> notes;
  final Function(String, String, String) onAddNote;
  final Function(int) onDeleteNote;
  final Function(String) onTriggerToast;

  const MicroToolsTabBody({
    super.key,
    required this.notes,
    required this.onAddNote,
    required this.onDeleteNote,
    required this.onTriggerToast,
  });

  @override
  State<MicroToolsTabBody> createState() => _MicroToolsTabBodyState();
}

class _MicroToolsTabBodyState extends State<MicroToolsTabBody> {
  // Expense Splitter State
  double _totalAmount = 120.00;
  double _tipPercentage = 15.0;
  int _peopleCount = 4;
  double _taxPercentage = 8.0;

  // Sticky Note Controllers
  final TextEditingController _noteTitleController = TextEditingController();
  final TextEditingController _noteContentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double taxAmount = _totalAmount * (_taxPercentage / 100);
    double tipAmount = _totalAmount * (_tipPercentage / 100);
    double grandTotal = _totalAmount + taxAmount + tipAmount;
    double perPerson = grandTotal / (_peopleCount > 0 ? _peopleCount : 1);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tool 1: Expense & Tip Split Matrix
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2C),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.calculate, color: Colors.tealAccent, size: 20),
                    SizedBox(width: 8),
                    Text('Instant Expense & Bill Split Matrix', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 16),

                // Per Person Result Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Colors.teal, Colors.indigo]),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const Text('PER PERSON SHARE', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(
                        '\$${perPerson.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Grand Total: \$${grandTotal.toStringAsFixed(2)} (Incl. Tax & Tip)',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Controls
                Text('Total Bill Amount: \$${_totalAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 13)),
                Slider(
                  value: _totalAmount,
                  min: 5.0,
                  max: 500.0,
                  activeColor: Colors.tealAccent,
                  onChanged: (val) => setState(() => _totalAmount = val),
                ),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Split Between: $_peopleCount People', style: const TextStyle(color: Colors.white, fontSize: 12)),
                          Slider(
                            value: _peopleCount.toDouble(),
                            min: 1,
                            max: 20,
                            activeColor: Colors.tealAccent,
                            onChanged: (val) => setState(() => _peopleCount = val.toInt()),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Tip: ${_tipPercentage.toInt()}%', style: const TextStyle(color: Colors.white, fontSize: 12)),
                          Slider(
                            value: _tipPercentage,
                            min: 0,
                            max: 30,
                            activeColor: Colors.tealAccent,
                            onChanged: (val) => setState(() => _tipPercentage = val),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2A2A3D),
                    minimumSize: const Size(double.infinity, 40),
                  ),
                  icon: const Icon(Icons.share, size: 16, color: Colors.white),
                  label: const Text('Copy Split Breakdown Text', style: TextStyle(color: Colors.white, fontSize: 12)),
                  onPressed: () {
                    String summary = 'Expense Split: Grand Total \$${grandTotal.toStringAsFixed(2)} split among $_peopleCount people = \$${perPerson.toStringAsFixed(2)} each.';
                    Clipboard.setData(ClipboardData(text: summary));
                    widget.onTriggerToast('Breakdown summary copied to clipboard!');
                  },
                )
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Tool 2: Floating Sticky Snippet Stack
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Floating Snippets Stack', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              IconButton(
                icon: const Icon(Icons.add_circle, color: Colors.deepPurpleAccent, size: 28),
                onPressed: () => _showAddNoteDialog(context),
              )
            ],
          ),
          const SizedBox(height: 8),

          if (widget.notes.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFF1E1E2C), borderRadius: BorderRadius.circular(12)),
              child: const Text('No snippets stored. Tap + to add quick floating reference notes.', style: TextStyle(color: Colors.grey, fontSize: 12), textAlign: TextAlign.center),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.notes.length,
              itemBuilder: (ctx, idx) {
                final note = widget.notes[idx];
                return Card(
                  color: const Color(0xFF1E1E2C),
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.deepPurple,
                      child: Icon(Icons.description, color: Colors.white, size: 18),
                    ),
                    title: Text(note['title'] ?? '', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                    subtitle: Text(note['content'] ?? '', style: const TextStyle(color: Colors.grey, fontSize: 12), softWrap: true),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.copy, color: Colors.tealAccent, size: 18),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: note['content'] ?? ''));
                            widget.onTriggerToast('Snippet content copied!');
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent, size: 18),
                          onPressed: () => widget.onDeleteNote(idx),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  void _showAddNoteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E2C),
          title: const Text('New Floating Snippet Note', style: TextStyle(color: Colors.white, fontSize: 16)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _noteTitleController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Title / Label',
                  labelStyle: TextStyle(color: Colors.grey),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _noteContentController,
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Snippet Content (e.g. Account, Code)',
                  labelStyle: TextStyle(color: Colors.grey),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
              child: const Text('Save Note', style: TextStyle(color: Colors.white)),
              onPressed: () {
                if (_noteTitleController.text.isNotEmpty && _noteContentController.text.isNotEmpty) {
                  widget.onAddNote(_noteTitleController.text, _noteContentController.text, 'purple');
                  _noteTitleController.clear();
                  _noteContentController.clear();
                  Navigator.of(ctx).pop();
                }
              },
            ),
          ],
        );
      },
    );
  }
}