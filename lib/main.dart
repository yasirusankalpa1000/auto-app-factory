import 'package:flutter/material.dart';

void main() {
  runApp(const OmniFloatApp());
}

class OmniFloatApp extends StatelessWidget {
  const OmniFloatApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniFloat HUD',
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
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  // Floating Overlay State Controls
  bool _isHudActive = true;
  bool _showClipboardBubble = true;
  bool _showDecisionBubble = true;
  bool _showTintOverlay = false;
  
  // Screen Tint Settings
  Color _tintColor = Colors.amber;
  double _tintOpacity = 0.25;

  // Clipboard Items Data
  final List<String> _clipboardVault = [
    'Meeting link: https://meet.jit.si/omni-float-daily',
    'Customer Code: #NX-88492 (Priority Support)',
    'Standard Invoice Note: Total amount due: \$149.99 by EOD.',
    'Wi-Fi Password: SmartGuestPass2025!',
  ];
  final TextEditingController _clipInputController = TextEditingController();

  // Decision Wheel Data
  final List<String> _decisionOptions = [
    'Take a 5-min walk',
    'Drink a glass of water',
    'Reply to key email',
    'Organize desk setup',
    'Quick power stretch',
    'Review daily focus'
  ];
  String _pickedDecision = 'Tap spin to pick instant action!';

  // HUD Interactive Bubble Position
  double _bubblePosX = 20.0;
  double _bubblePosY = 120.0;
  int _actionsPerformedCount = 14;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.widgets, color: Colors.indigoAccent),
            SizedBox(width: 10),
            Text(
              'OmniFloat HUD',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            child: Chip(
              avatar: const Icon(Icons.stars, color: Colors.amber, size: 18),
              label: Text(
                '$_actionsPerformedCount Actions',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
              ),
              backgroundColor: Colors.indigo.withOpacity(0.4),
            ),
          )
        ],
        backgroundColor: const Color(0xFF1E293B),
        elevation: 2,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Main Navigation View
            IndexedStack(
              index: _currentIndex,
              children: [
                _buildHudDashboardTab(),
                _buildClipboardVaultTab(),
                _buildDecisionEngineTab(),
                _buildScreenTintTab(),
                _buildAnalyticsTab(),
              ],
            ),

            // Simulated Screen Filter Overlay (If enabled)
            if (_showTintOverlay)
              IgnorePointer(
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: _tintColor.withOpacity(_tintOpacity),
                ),
              ),

            // Simulated Draggable Floating Assistant Bubble
            if (_isHudActive)
              Positioned(
                left: _bubblePosX,
                top: _bubblePosY,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      _bubblePosX += details.delta.dx;
                      _bubblePosY += details.delta.dy;
                    });
                  },
                  onTap: () {
                    _showQuickHudModal(context);
                  },
                  child: Material(
                    elevation: 8,
                    shape: const CircleBorder(),
                    color: Colors.transparent,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Colors.indigo, Colors.indigoAccent],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.indigo.withOpacity(0.5),
                            blurRadius: 12,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: const Icon(
                        Icons.open_with,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.apps),
            label: 'HUD Controls',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_paste),
            label: 'Clip Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.casino),
            label: 'Decisions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.color_lens),
            label: 'Screen Tint',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Stats',
          ),
        ],
      ),
    );
  }

  // TAB 1: HUD DASHBOARD & OVERLAY SIMULATOR
  Widget _buildHudDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Master Control Header
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: _isHudActive ? Colors.green : Colors.grey,
                    radius: 24,
                    child: Icon(
                      _isHudActive ? Icons.play_arrow : Icons.pause,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isHudActive ? 'Floating HUD Active' : 'HUD Floating Paused',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          softWrap: true,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _isHudActive
                              ? 'Drag the bubble around your screen to trigger tools anytime!'
                              : 'Turn on overlay permissions to enable screen widgets.',
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isHudActive,
                    activeColor: Colors.indigoAccent,
                    onChanged: (val) {
                      setState(() {
                        _isHudActive = val;
                      });
                    },
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            'Active Floating Micro-Modules',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          // Module Toggles Grid / Wrap
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildModuleCard(
                title: 'Smart Clipboard Vault',
                subtitle: 'Floating copy/paste & text tools',
                icon: Icons.content_paste,
                color: Colors.indigo,
                value: _showClipboardBubble,
                onChanged: (val) => setState(() => _showClipboardBubble = val),
              ),
              _buildModuleCard(
                title: 'Instant Decision Dice',
                subtitle: 'Micro-choice matrix overlay',
                icon: Icons.casino,
                color: Colors.purple,
                value: _showDecisionBubble,
                onChanged: (val) => setState(() => _showDecisionBubble = val),
              ),
              _buildModuleCard(
                title: 'Ambient Tint Filter',
                subtitle: 'Eye protection screen overlay',
                icon: Icons.color_lens,
                color: Colors.amber,
                value: _showTintOverlay,
                onChanged: (val) => setState(() => _showTintOverlay = val),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Interactive Helper Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.indigo.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.lightbulb, color: Colors.amber, size: 30),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Pro Tip: Seamless Daily Workflow',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Tap the floating bubble anytime while chatting, browsing, or working to instantly format text, generate replies, or save notes without switching apps!',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    double cardWidth = (MediaQuery.of(context).size.width - 44) / 2;
    if (cardWidth < 150) cardWidth = MediaQuery.of(context).size.width - 32;

    return Container(
      width: cardWidth,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: value ? color.withOpacity(0.8) : Colors.transparent),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.2),
                radius: 18,
                child: Icon(icon, color: color, size: 20),
              ),
              Switch(
                value: value,
                activeColor: color,
                onChanged: onChanged,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.grey, fontSize: 11),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            softWrap: true,
          ),
        ],
      ),
    );
  }

  // TAB 2: SMART CLIPBOARD VAULT & TEXT POWER-TOOLS
  Widget _buildClipboardVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Clipboard Vault',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Store snippets, prices, links & format them instantly for messaging.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 16),

          // Add Snippet Input
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _clipInputController,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Enter text, snippet, or price (e.g. \$29.99)...',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                    filled: true,
                    fillColor: Color(0xFF1E293B),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  if (_clipInputController.text.trim().isNotEmpty) {
                    setState(() {
                      _clipboardVault.insert(0, _clipInputController.text.trim());
                      _clipInputController.clear();
                      _actionsPerformedCount++;
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Icon(Icons.add, color: Colors.white),
              )
            ],
          ),
          const SizedBox(height: 20),

          // Quick Action Template Chips
          const Text(
            'Quick Message Templates',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildTemplateChip('On my way! 🚗'),
              _buildTemplateChip('Please check attached document.'),
              _buildTemplateChip('Price offer: \$49.00 USD'),
              _buildTemplateChip('Call me back when free.'),
            ],
          ),
          const SizedBox(height: 20),

          // Saved Clips List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipboardVault.length,
            itemBuilder: (context, index) {
              final clip = _clipboardVault[index];
              return Card(
                color: const Color(0xFF1E293B),
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile,
              );
            },
          ),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipboardVault.length,
            itemBuilder: (context, index) {
              final itemText = _clipboardVault[index];
              return Card(
                color: const Color(0xFF1E293B),
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectableText(
                        itemText,
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [
                          _buildActionMiniBtn(
                            label: 'Copy',
                            icon: Icons.copy,
                            color: Colors.blue,
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Copied to clipboard!')),
                              );
                              setState(() => _actionsPerformedCount++);
                            },
                          ),
                          _buildActionMiniBtn(
                            label: 'UPPER',
                            icon: Icons.text_fields,
                            color: Colors.teal,
                            onTap: () {
                              setState(() {
                                _clipboardVault[index] = itemText.toUpperCase();
                                _actionsPerformedCount++;
                              });
                            },
                          ),
                          _buildActionMiniBtn(
                            label: 'lower',
                            icon: Icons.text_format,
                            color: Colors.amber,
                            onTap: () {
                              setState(() {
                                _clipboardVault[index] = itemText.toLowerCase();
                                _actionsPerformedCount++;
                              });
                            },
                          ),
                          _buildActionMiniBtn(
                            label: 'Delete',
                            icon: Icons.delete,
                            color: Colors.red,
                            onTap: () {
                              setState(() {
                                _clipboardVault.removeAt(index);
                              });
                            },
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }

  Widget _buildTemplateChip(String text) {
    return ActionChip(
      backgroundColor: const Color(0xFF1E293B),
      label: Text(text, style: const TextStyle(color: Colors.indigoAccent, fontSize: 12)),
      avatar: const Icon(Icons.add, size: 14, color: Colors.indigoAccent),
      onPressed: () {
        setState(() {
          _clipboardVault.insert(0, text);
          _actionsPerformedCount++;
        });
      },
    );
  }

  Widget _buildActionMiniBtn({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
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
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 3: MICRO-DECISION MATRIX & DICE
  Widget _buildDecisionEngineTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily Micro-Decision Wheel',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Eliminate decision fatigue! Instant choices for micro-tasks & daily choices.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 20),

          // Decision Display Card
          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Icon(Icons.casino, color: Colors.purpleAccent, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    _pickedDecision,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    softWrap: true,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _decisionOptions.shuffle();
                        _pickedDecision = _decisionOptions.first;
                        _actionsPerformedCount++;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    label: const Text(
                      'SPIN DECISION',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Active Decision Matrix List',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _decisionOptions.map((opt) {
              return Chip(
                backgroundColor: const Color(0xFF1E293B),
                label: Text(opt, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                deleteIcon: const Icon(Icons.delete, size: 14, color: Colors.grey),
                onDeleted: _decisionOptions.length > 2
                    ? () {
                        setState(() {
                          _decisionOptions.remove(opt);
                        });
                      }
                    : null,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // TAB 4: SCREEN TINT & READING GUARD
  Widget _buildScreenTintTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ambient Screen Guard',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Customizable floating tint filter to reduce eye strain during long app sessions.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 20),

          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    title: const Text(
                      'Enable Screen Overlay Filter',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    subtitle: const Text(
                      'Toggles ambient screen light protector',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    value: _showTintOverlay,
                    activeColor: Colors.amber,
                    onChanged: (val) {
                      setState(() {
                        _showTintOverlay = val;
                      });
                    },
                  ),
                  const Divider(color: Colors.grey),
                  const SizedBox(height: 10),
                  const Text(
                    'Filter Opacity Level',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
                  ),
                  Slider(
                    value: _tintOpacity,
                    min: 0.05,
                    max: 0.6,
                    activeColor: _tintColor,
                    onChanged: (val) {
                      setState(() {
                        _tintOpacity = val;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Select Filter Tint Palette',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildColorSelector(Colors.amber, 'Amber Warm'),
                      _buildColorSelector(Colors.blue, 'Soft Blue'),
                      _buildColorSelector(Colors.teal, 'Reading Mint'),
                      _buildColorSelector(Colors.black, 'Night Dark'),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildColorSelector(Color color, String name) {
    bool isSelected = _tintColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          _tintColor = color;
        });
      },
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: 20,
            child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 20) : null,
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: TextStyle(
              fontSize: 11,
              color: isSelected ? Colors.white : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // TAB 5: ENGAGEMENT ANALYTICS & STATS
  Widget _buildAnalyticsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily Floating HUD Activity',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Track your daily quick actions and overlay workflow usage.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 20),

          // Stat Cards
          Row(
            children: [
              Expanded(
                child: _buildStatTile(
                  title: 'Actions Saved',
                  value: '$_actionsPerformedCount',
                  icon: Icons.flash_on,
                  color: Colors.amber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatTile(
                  title: 'Clips Stored',
                  value: '${_clipboardVault.length}',
                  icon: Icons.content_paste,
                  color: Colors.indigoAccent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatTile(
                  title: 'HUD Uptime',
                  value: '4h 12m',
                  icon: Icons.schedule,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatTile(
                  title: 'Efficiency Score',
                  value: '98%',
                  icon: Icons.stars,
                  color: Colors.purpleAccent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Gamified Badge Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.amber,
                  radius: 24,
                  child: Icon(Icons.star, color: Colors.black, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Level 4 Power User Badge',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 15),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'You saved over 25 minutes of workflow switching today!',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStatTile({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // Quick Modal Popup when user clicks the Floating HUD Bubble
  void _showQuickHudModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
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
                    const Text(
                      'OmniFloat Micro-Tools',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () => Navigator.pop(context),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Icon(Icons.copy, color: Colors.white),
                  ),
                  title: const Text('Paste Top Clip Snippet', style: TextStyle(color: Colors.white)),
                  subtitle: Text(
                    _clipboardVault.isNotEmpty ? _clipboardVault.first : 'No items',
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Quick snippet copied!')),
                    );
                    setState(() => _actionsPerformedCount++);
                  },
                ),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.purple,
                    child: Icon(Icons.casino, color: Colors.white),
                  ),
                  title: const Text('Spin Micro Decision', style: TextStyle(color: Colors.white)),
                  subtitle: Text(_pickedDecision, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                  onTap: () {
                    setState(() {
                      _decisionOptions.shuffle();
                      _pickedDecision = _decisionOptions.first;
                      _actionsPerformedCount++;
                    });
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}