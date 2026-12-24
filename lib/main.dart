import 'package:flutter/material.dart';

void main() {
  runApp(const OverlayPulseApp());
}

class OverlayPulseApp extends StatelessWidget {
  const OverlayPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OverlayPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF10141D),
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
  bool _isOverlayActive = true;
  bool _isBubbleExpanded = false;

  // Floating Bubble Position
  double _bubbleX = 20.0;
  double _bubbleY = 180.0;

  // App Permissions Simulation
  bool _permDisplayOver = true;
  bool _permNotification = true;
  bool _permBackground = true;

  // Micro Note Quick Stash
  final List<String> _quickNotes = [
    'Order wifi router model #X82',
    'Client call notes: update API endpoints',
  ];

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Main Active Tab View
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                _buildHUDControlTab(),
                _buildImpulseInterceptorTab(),
                _buildClipboardWorkbenchTab(),
                _buildSettingsGamificationTab(),
              ],
            ),
          ),

          // Interactive Floating Overlay Bubble (Simulated Display Above Apps)
          if (_isOverlayActive)
            Positioned(
              left: _bubbleX.clamp(10.0, screenWidth - 70.0),
              top: _bubbleY.clamp(50.0, screenHeight - 140.0),
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _bubbleX += details.delta.dx;
                    _bubbleY += details.delta.dy;
                  });
                },
                onTap: () {
                  setState(() {
                    _isBubbleExpanded = !_isBubbleExpanded;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _isBubbleExpanded ? Colors.teal : Colors.teal.shade800,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.withOpacity(0.5),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.widgets,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ),

          // Expanded Quick Drawer Floating Widget Popup
          if (_isOverlayActive && _isBubbleExpanded)
            Positioned(
              left: (_bubbleX - 100).clamp(16.0, screenWidth - 250.0),
              top: (_bubbleY + 60).clamp(60.0, screenHeight - 320.0),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: 240,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2638),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.teal.shade400, width: 1.5),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black87,
                        blurRadius: 20,
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.bolt, color: Colors.amber, size: 18),
                              SizedBox(width: 6),
                              Text(
                                'Overlay HUD',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () {
                              setState(() {
                                _isBubbleExpanded = false;
                              });
                            },
                            child: const Icon(Icons.close, color: Colors.grey, size: 18),
                          )
                        ],
                      ),
                      const Divider(color: Colors.grey, height: 16),
                      _buildOverlayQuickActionButton(
                        icon: Icons.monetization_on,
                        title: 'Impulse Cost Check',
                        color: Colors.amber,
                        onTap: () {
                          setState(() {
                            _currentIndex = 1;
                            _isBubbleExpanded = false;
                          });
                        },
                      ),
                      const SizedBox(height: 8),
                      _buildOverlayQuickActionButton(
                        icon: Icons.content_copy,
                        title: 'Clean Clipboard Text',
                        color: Colors.tealAccent,
                        onTap: () {
                          setState(() {
                            _currentIndex = 2;
                            _isBubbleExpanded = false;
                          });
                        },
                      ),
                      const SizedBox(height: 8),
                      _buildOverlayQuickActionButton(
                        icon: Icons.shield,
                        title: 'Doomscroll Interceptor',
                        color: Colors.orangeAccent,
                        onTap: () {
                          _showInterventionDialog(context);
                          setState(() {
                            _isBubbleExpanded = false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF161C2B),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'HUD Control',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Impulse Guard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cleaning_services),
            label: 'Workbench',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Streak & HUD',
          ),
        ],
      ),
    );
  }

  // --- TAB 1: HUD CONTROL & BUBBLE SIMULATOR ---
  Widget _buildHUDControlTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            title: 'OverlayPulse Master HUD',
            subtitle: 'Ambient floating context utility & screen guardian',
          ),
          const SizedBox(height: 16),
          // Master Overlay Switch Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade900, Colors.teal.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.layers, size: 40, color: Colors.white),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Floating Assistant Bubble',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        softWrap: true,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _isOverlayActive ? 'Status: ACTIVE on screen' : 'Status: INACTIVE',
                        style: TextStyle(
                          color: _isOverlayActive ? Colors.tealAccent : Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: _isOverlayActive,
                  activeColor: Colors.tealAccent,
                  onChanged: (val) => setState(() => _isOverlayActive = val),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'System Permissions & Features',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          _buildPermissionTile(
            title: 'Display Over Other Apps',
            subtitle: 'Allows floating widget over shopping & social apps',
            icon: Icons.layers,
            value: _permDisplayOver,
            onChanged: (val) => setState(() => _permDisplayOver = val),
          ),
          const SizedBox(height: 8),
          _buildPermissionTile(
            title: 'Floating Utility Notification',
            subtitle: 'Quick access toolbar in system status bar',
            icon: Icons.notifications_active,
            value: _permNotification,
            onChanged: (val) => setState(() => _permNotification = val),
          ),
          const SizedBox(height: 8),
          _buildPermissionTile(
            title: 'Background Micro Interception',
            subtitle: 'Detect high screen time & open micro-pulse prompt',
            icon: Icons.shield,
            value: _permBackground,
            onChanged: (val) => setState(() => _permBackground = val),
          ),
          const SizedBox(height: 20),
          const Text(
            'Quick Stash Notes (Pinned in Floating HUD)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _quickNotes.length,
            itemBuilder: (context, index) {
              return Card(
                color: const Color(0xFF1E2638),
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.push_pin, color: Colors.amber, size: 20),
                  title: Text(
                    _quickNotes[index],
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.grey, size: 18),
                    onPressed: () {
                      setState(() {
                        _quickNotes.removeAt(index);
                      });
                    },
                  ),
                ),
              );
            },
          ),
          ElevatedButton.icon(
            onPressed: () => _showAddNoteDialog(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 44),
            ),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add Quick Stash Note'),
          )
        ],
      ),
    );
  }

  // --- TAB 2: IMPULSE PURCHASE INTERCEPTOR ---
  final TextEditingController _hourlyWageController = TextEditingController(text: '15.00');
  final TextEditingController _itemPriceController = TextEditingController(text: '120.00');
  double _necessityScore = 3.0; // 1 to 5 scale
  String _computedLifeHours = '8.0';

  Widget _buildImpulseInterceptorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            title: 'Impulse Purchase Interceptor',
            subtitle: 'Calculate real Life-Hours Worked before buying items online',
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2638),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.shade700.withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _hourlyWageController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Your Net Hourly Wage (\$)',
                    labelStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.schedule, color: Colors.tealAccent),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) => _calculateImpulse(),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _itemPriceController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Item Price (\$) You Want to Buy',
                    labelStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.shopping_cart, color: Colors.amber),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) => _calculateImpulse(),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Necessity Evaluation Score (1 = Waste, 5 = Essential)',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                Slider(
                  value: _necessityScore,
                  min: 1.0,
                  max: 5.0,
                  divisions: 4,
                  activeColor: Colors.amber,
                  label: _necessityScore.toStringAsFixed(0),
                  onChanged: (val) {
                    setState(() {
                      _necessityScore = val;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Calculation Result Banner
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade900, Colors.deepPurple.shade700],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Text(
                  'THIS ITEM COSTS YOU:',
                  style: TextStyle(
                    color: Colors.amberAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  child: Text(
                    '$_computedLifeHours Hours of Life',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _necessityScore <= 2.0
                      ? '⚠️ HIGH IMPULSE RISK: Think for 24 hours before spending!'
                      : '✅ Moderate/High necessity item. Fits wage hours.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Saved \$120.00 to Virtual Savings Vault! Streak +1'),
                  backgroundColor: Colors.teal,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber.shade700,
              foregroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 48),
            ),
            icon: const Icon(Icons.savings, size: 20),
            label: const Text(
              'REJECT IMPULSE & SAVE TO VAULT',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void _calculateImpulse() {
    final wage = double.tryParse(_hourlyWageController.text) ?? 1.0;
    final price = double.tryParse(_itemPriceController.text) ?? 0.0;
    final hours = price / (wage > 0 ? wage : 1.0);
    setState(() {
      _computedLifeHours = hours.toStringAsFixed(1);
    });
  }

  // --- TAB 3: SMART CLIPBOARD & TEXT WORKBENCH ---
  final TextEditingController _textInputController = TextEditingController(
    text: 'Contact support at help@company.com or call +1-800-555-0199 for invoice #99281.   Extra spaces here.',
  );
  String _extractedInfo = '';

  Widget _buildClipboardWorkbenchTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            title: 'Smart Text Workbench',
            subtitle: 'Clean messy pasted text, extract emails/phones & format instantly',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _textInputController,
            maxLines: 4,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: const InputDecoration(
              labelText: 'Paste Messy Text / Content Here',
              labelStyle: TextStyle(color: Colors.grey),
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.tealAccent),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: [
              ActionChip(
                avatar: const Icon(Icons.cleaning_services, size: 16, color: Colors.tealAccent),
                label: const Text('Trim & Clean Spaces'),
                backgroundColor: const Color(0xFF1E2638),
                onPressed: () {
                  final text = _textInputController.text;
                  final cleaned = text.replaceAll(RegExp(r'\s+'), ' ').trim();
                  setState(() {
                    _textInputController.text = cleaned;
                  });
                },
              ),
              ActionChip(
                avatar: const Icon(Icons.email, size: 16, color: Colors.amberAccent),
                label: const Text('Extract Emails & Numbers'),
                backgroundColor: const Color(0xFF1E2638),
                onPressed: () {
                  final text = _textInputController.text;
                  final emailRegex = RegExp(r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}');
                  final phoneRegex = RegExp(r'\+?[0-9\-]{7,15}');

                  final emails = emailRegex.allMatches(text).map((m) => m.group(0)).toList();
                  final phones = phoneRegex.allMatches(text).map((m) => m.group(0)).toList();

                  final sb = StringBuffer();
                  sb.writeln('Extracted Information:');
                  sb.writeln('Emails: ${emails.isEmpty ? "None" : emails.join(", ")}');
                  sb.writeln('Phones/IDs: ${phones.isEmpty ? "None" : phones.join(", ")}');

                  setState(() {
                    _extractedInfo = sb.toString();
                  });
                },
              ),
              ActionChip(
                avatar: const Icon(Icons.format_list_bulleted, size: 16, color: Colors.lightBlueAccent),
                label: const Text('Convert to Bullets'),
                backgroundColor: const Color(0xFF1E2638),
                onPressed: () {
                  final lines = _textInputController.text.split('.');
                  final bulleted = lines
                      .where((l) => l.trim().isNotEmpty)
                      .map((l) => '• ${l.trim()}')
                      .join('\n');
                  setState(() {
                    _textInputController.text = bulleted;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_extractedInfo.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2638),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.tealAccent.withOpacity(0.4)),
              ),
              child: SelectableText(
                _extractedInfo,
                style: const TextStyle(color: Colors.tealAccent, fontSize: 13),
              ),
            ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              if (_textInputController.text.isNotEmpty) {
                setState(() {
                  _quickNotes.add(_textInputController.text.trim());
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Pinned to Floating Bubble Quick Stash!'),
                    backgroundColor: Colors.teal,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal.shade700,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 44),
            ),
            icon: const Icon(Icons.push_pin, size: 18),
            label: const Text('Pin Workbench Text to Floating HUD'),
          ),
        ],
      ),
    );
  }

  // --- TAB 4: STREAKS & GAMIFICATION HUB ---
  double _screenBalanceScore = 78.0;

  Widget _buildSettingsGamificationTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(
            title: 'Daily Pulse & Gamification',
            subtitle: 'Track impulse savings, focus balance, and custom overlay themes',
          ),
          const SizedBox(height: 16),
          // Gamification Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2638),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.teal.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('Impulse Saved', '\$480.00', Icons.savings, Colors.amber),
                Container(height: 40, width: 1, color: Colors.grey.shade800),
                _buildStatItem('Daily Streak', '6 Days', Icons.local_fire_department, Colors.orangeAccent),
                Container(height: 40, width: 1, color: Colors.grey.shade800),
                _buildStatItem('HUD Quick-Pins', '${_quickNotes.length}', Icons.push_pin, Colors.tealAccent),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Daily Digital Wellbeing Balance',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2638),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Focus vs Doomscroll Ratio', style: TextStyle(color: Colors.white70)),
                    Text(
                      '${_screenBalanceScore.toInt()}% Optimal',
                      style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: _screenBalanceScore / 100.0,
                  backgroundColor: Colors.grey.shade800,
                  color: Colors.tealAccent,
                  minHeight: 8,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Floating HUD Overlay Configuration',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          ListTile(
            tileColor: const Color(0xFF1E2638),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            leading: const Icon(Icons.palette, color: Colors.tealAccent),
            title: const Text('Bubble Accent Theme', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Teal Cyber Matrix', style: TextStyle(color: Colors.grey, fontSize: 12)),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 14),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Theme set to Teal Cyber Matrix!')),
              );
            },
          ),
        ],
      ),
    );
  }

  // --- HELPER WIDGETS & DIALOGS ---
  Widget _buildHeader({required String title, required String subtitle}) {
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
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildPermissionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E2638),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SwitchListTile(
        secondary: Icon(icon, color: Colors.tealAccent, size: 22),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        value: value,
        activeColor: Colors.tealAccent,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildOverlayQuickActionButton({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 12),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.grey, fontSize: 11),
        ),
      ],
    );
  }

  void _showAddNoteDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E2638),
          title: const Text('Add Quick Stash Note', style: TextStyle(color: Colors.white)),
          content: TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Type text to pin on floating bubble...',
              hintStyle: TextStyle(color: Colors.grey),
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  setState(() {
                    _quickNotes.add(controller.text.trim());
                  });
                  Navigator.pop(ctx);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text('Save Note', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _showInterventionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E2638),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.shield, color: Colors.orangeAccent),
              SizedBox(width: 8),
              Text('Doomscroll Pause Check', style: TextStyle(color: Colors.white, fontSize: 16)),
            ],
          ),
          content: const Text(
            'You have been scrolling continuously. Take 3 deep breaths before proceeding or take a 5-minute screen break!',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text('I am Mindful Now', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}