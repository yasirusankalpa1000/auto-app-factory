import 'package:flutter/material.dart';

void main() {
  runApp(const ContextHUDApp());
}

class ContextHUDApp extends StatelessWidget {
  const ContextHUDApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ContextHUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const MainHUDHomeScreen(),
    );
  }
}

class MainHUDHomeScreen extends StatefulWidget {
  const MainHUDHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHUDHomeScreen> createState() => _MainHUDHomeScreenState();
}

class _MainHUDHomeScreenState extends State<MainHUDHomeScreen> {
  int _currentIndex = 0;
  bool _isOverlayEnabled = true;
  bool _isFloatingBubbleActive = true;

  // Floating bubble position state
  double _bubbleX = 20.0;
  double _bubbleY = 150.0;

  // Clipboard Stack State
  final List<String> _clipItems = [
    'https://example.com/item?id=992834&ref=social_share_campaign_tracking_junk_id',
    'Meeting notes:\n- Review Q3 targets\n- Finalize HUD design specs\n\n\nContact client tomorrow.',
    'Discount Code: HUDPRO2025'
  ];
  final TextEditingController _clipInputController = TextEditingController();

  // Micro-Decision Matrix State
  String _itemName = 'Wireless Headphones';
  double _itemPrice = 89.99;
  double _urgencyScore = 8.0; // 1-10
  double _utilityScore = 4.0; // 1-10
  double _budgetImpactScore = 7.0; // 1-10

  // Sticky Notes State
  final List<Map<String, String>> _stickyNotes = [
    {'title': 'Grocery List', 'body': 'Milk, Eggs, Whole Grain Bread', 'color': 'amber'},
    {'title': 'Screen Code', 'body': 'Door PIN: 4921#', 'color': 'teal'},
  ];
  final TextEditingController _noteTitleController = TextEditingController();
  final TextEditingController _noteBodyController = TextEditingController();

  @override
  void dispose() {
    _clipInputController.dispose();
    _noteTitleController.dispose();
    _noteBodyController.dispose();
    super.dispose();
  }

  // Calculate impulse buy recommendation score
  double _calculateDecisionScore() {
    // High utility lowers impulse danger; high urgency & high budget impact increase danger
    double rawScore = ((_utilityScore * 10) + (100 - (_urgencyScore * 5)) + (100 - (_budgetImpactScore * 5))) / 3;
    return rawScore.clamp(0.0, 100.0);
  }

  String _getDecisionAdvice(double score) {
    if (score >= 70) {
      return 'Smart Purchase! High daily utility relative to budget impact.';
    } else if (score >= 45) {
      return 'Moderate Caution: Wait 24 Hours before completing order.';
    } else {
      return 'Impulse Trap Alert! Put this item on a 7-Day Cooling List.';
    }
  }

  Color _getDecisionColor(double score) {
    if (score >= 70) return Colors.green;
    if (score >= 45) return Colors.amber;
    return Colors.red;
  }

  void _addClipItem() {
    if (_clipInputController.text.trim().isNotEmpty) {
      setState(() {
        _clipItems.insert(0, _clipInputController.text.trim());
        _clipInputController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Added to Clipboard Stack!')),
      );
    }
  }

  void _sanitizeClip(int index) {
    String text = _clipItems[index];
    // Simple cleaning logic (remove query params from URLs or extra newlines)
    if (text.contains('http')) {
      int queryIndex = text.indexOf('?');
      if (queryIndex != -1) {
        text = text.substring(0, queryIndex);
      }
    }
    text = text.replaceAll(RegExp(r'\n+'), '\n').trim();

    setState(() {
      _clipItems[index] = text;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Text Sanitized & Cleaned!')),
    );
  }

  void _addStickyNote() {
    if (_noteTitleController.text.trim().isNotEmpty) {
      setState(() {
        _stickyNotes.add({
          'title': _noteTitleController.text.trim(),
          'body': _noteBodyController.text.trim(),
          'color': 'indigo',
        });
        _noteTitleController.clear();
        _noteBodyController.clear();
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final decisionScore = _calculateDecisionScore();

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // System Status Top Bar
                _buildSystemStatusBar(),

                // Active Tab Content View
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: IndexedStack(
                        index: _currentIndex,
                        children: [
                          _buildFloatingHUDControlTab(),
                          _buildClipboardStackTab(),
                          _buildDecisionMatrixTab(decisionScore),
                          _buildStickyNotesTab(),
                        ],
                      ),
                    ),
                  ),
                ),

                // Monetization Banner Preview (Simulated AdMob Banner Slot)
                _buildMonetizationAdBanner(),
              ],
            ),

            // Simulated Floating System Bubble Widget
            if (_isOverlayEnabled && _isFloatingBubbleActive)
              Positioned(
                left: _bubbleX,
                top: _bubbleY,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      _bubbleX += details.delta.dx;
                      _bubbleY += details.delta.dy;
                    });
                  },
                  onTap: () {
                    _showQuickBubbleModal(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.indigo.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      border: Border.all(color: Colors.white70, width: 1.5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt, color: Colors.amber, size: 20),
                        const SizedBox(width: 6),
                        const Text(
                          'ContextHUD',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        )
                      ],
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
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Overlay HUD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: 'Clipboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Decision AI',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Floating Notes',
          ),
        ],
      ),
    );
  }

  // System Status Bar Widget
  Widget _buildSystemStatusBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: const Color(0xFF1E293B),
      child: Row(
        children: [
          Icon(
            Icons.tune,
            color: _isOverlayEnabled ? Colors.green : Colors.grey,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Display Over Apps: ${_isOverlayEnabled ? "ACTIVE" : "OFF"}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _isOverlayEnabled
                      ? 'System Floating Helper running in background'
                      : 'Enable permission to activate overlay bubble',
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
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

  // TAB 1: Floating HUD Control Dashboard
  Widget _buildFloatingHUDControlTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Floating Screen Assistant',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 6),
        const Text(
          'ContextHUD floats over your apps to give instant access to screen text cleanup, purchase analysis, and micro-notes.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 20),

        // Quick Permission & Floating Settings Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white70),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.layers, color: Colors.indigoAccent),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Overlay Bubble Controls',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const Divider(height: 24, color: Colors.white70),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Flexible(
                    child: Text(
                      'Show On-Screen Floating Bubble',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                  Checkbox(
                    value: _isFloatingBubbleActive,
                    activeColor: Colors.indigoAccent,
                    onChanged: (val) {
                      setState(() {
                        _isFloatingBubbleActive = val ?? true;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Tip: Drag the "ContextHUD" floating badge anywhere on screen. Tap it while browsing social media or shopping to quickly access tools.',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Practical Quick Tools Launchpad
        const Text(
          'Instant Screen Co-Pilots',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 12),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAxisAlignment.center,
          children: [
            _buildFeatureCard(
              icon: Icons.cleaning_services,
              title: 'Clean Text',
              subtitle: 'Strip UTM params & junk links',
              color: Colors.teal,
              onTap: () => setState(() => _currentIndex = 1),
            ),
            _buildFeatureCard(
              icon: Icons.monetization_on,
              title: 'Impulse Analyzer',
              subtitle: 'Calculate purchase safety',
              color: Colors.amber,
              onTap: () => setState(() => _currentIndex = 2),
            ),
            _buildFeatureCard(
              icon: Icons.sticky_note_2,
              title: 'Screen Pin Note',
              subtitle: 'Floating quick reference text',
              color: Colors.purple,
              onTap: () => setState(() => _currentIndex = 3),
            ),
            _buildFeatureCard(
              icon: Icons.share,
              title: 'Share Stack',
              subtitle: 'Export clipboard stack instantly',
              color: Colors.blue,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Clipboard Stack exported to System Buffer!')),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  // Feature Card Builder
  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    double cardWidth = (MediaQuery.of(context).size.width - 44) / 2;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: cardWidth > 140 ? cardWidth : 140,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white70),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey, fontSize: 11),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: Clipboard Stack & Sanitizer
  Widget _buildClipboardStackTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Clipboard Stack & Sanitizer',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 6),
        const Text(
          'Automatically organize copied texts, remove tracking referral parameters from URLs, and format clean notes.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 16),

        // Input Field
        TextField(
          controller: _clipInputController,
          maxLines: 2,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: InputDecoration(
            hintText: 'Paste messy URL or copied text here...',
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: const Color(0xFF1E293B),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            suffixIcon: IconButton(
              icon: const Icon(Icons.add, color: Colors.indigoAccent),
              onPressed: _addClipItem,
            ),
          ),
        ),

        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Active Stack (${_clipItems.length})',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 15),
            ),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  _clipItems.clear();
                });
              },
              icon: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
              label: const Text('Clear All', style: TextStyle(color: Colors.red, fontSize: 12)),
            )
          ],
        ),
        const SizedBox(height: 10),

        if (_clipItems.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'Clipboard Stack is empty.\nCopy text or paste above to sanitize!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipItems.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = _clipItems[index];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white70),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: () => _sanitizeClip(index),
                          icon: const Icon(Icons.cleaning_services, size: 14, color: Colors.teal),
                          label: const Text('Sanitize', style: TextStyle(color: Colors.teal, fontSize: 11)),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Copied sanitized text to clipboard!')),
                            );
                          },
                          icon: const Icon(Icons.copy, size: 14),
                          label: const Text('Copy', style: TextStyle(fontSize: 11)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              );
            },
          ),
      ],
    );
  }

  // TAB 3: Impulse Buy Micro-Decision Matrix
  Widget _buildDecisionMatrixTab(double decisionScore) {
    Color scoreColor = _getDecisionColor(decisionScore);
    String adviceText = _getDecisionAdvice(decisionScore);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Impulse Purchase Analyzer',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 6),
        const Text(
          'Avoid bad shopping decisions. Evaluate financial impact vs daily utility before hitting Buy.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 20),

        // Score Result Gauge
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scoreColor.withOpacity(0.5), width: 1.5),
          ),
          child: Column(
            children: [
              const Text(
                'PURCHASE SAFETY SCORE',
                style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${decisionScore.toInt()}',
                    style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: scoreColor),
                  ),
                  const Text('/100', style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                adviceText,
                textAlign: TextAlign.center,
                style: TextStyle(color: scoreColor, fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Controls
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white70),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                onChanged: (val) => setState(() => _itemName = val),
                controller: TextEditingController(text: _itemName),
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: const InputDecoration(
                  labelText: 'Item Name',
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Estimated Price: \$${_itemPrice.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Slider(
                value: _itemPrice,
                min: 5.0,
                max: 500.0,
                divisions: 99,
                activeColor: Colors.indigoAccent,
                label: '\$${_itemPrice.toStringAsFixed(0)}',
                onChanged: (val) => setState(() => _itemPrice = val),
              ),
              const SizedBox(height: 10),
              Text(
                'Daily Utility Score (How often will you use it?): ${_utilityScore.toInt()}/10',
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
              Slider(
                value: _utilityScore,
                min: 1.0,
                max: 10.0,
                divisions: 9,
                activeColor: Colors.teal,
                onChanged: (val) => setState(() => _utilityScore = val),
              ),
              const SizedBox(height: 10),
              Text(
                'Emotional Urgency (How strongly do you feel now?): ${_urgencyScore.toInt()}/10',
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
              Slider(
                value: _urgencyScore,
                min: 1.0,
                max: 10.0,
                divisions: 9,
                activeColor: Colors.amber,
                onChanged: (val) => setState(() => _urgencyScore = val),
              ),
              const SizedBox(height: 10),
              Text(
                'Budget Impact Danger: ${_budgetImpactScore.toInt()}/10',
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
              Slider(
                value: _budgetImpactScore,
                min: 1.0,
                max: 10.0,
                divisions: 9,
                activeColor: Colors.redAccent,
                onChanged: (val) => setState(() => _budgetImpactScore = val),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // TAB 4: Floating Sticky Notes
  Widget _buildStickyNotesTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Flexible(
              child: Text(
                'Floating Sticky Notes',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            IconButton(
              onPressed: () => _showAddNoteDialog(),
              icon: const Icon(Icons.add_circle, color: Colors.indigoAccent, size: 28),
            )
          ],
        ),
        const Text(
          'Keep key information pinned visually while navigating phone screens.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 20),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _stickyNotes.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final note = _stickyNotes[index];
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.indigoAccent.withOpacity(0.3)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.push_pin, color: Colors.amber, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          note['title'] ?? '',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 15),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          note['body'] ?? '',
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.grey, size: 18),
                    onPressed: () {
                      setState(() {
                        _stickyNotes.removeAt(index);
                      });
                    },
                  )
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  // Add Note Modal
  void _showAddNoteDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Create Floating Sticky Note',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _noteTitleController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Note Title',
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _noteBodyController,
                maxLines: 3,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Note Details / Content',
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _addStickyNote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Pin Note to Overlay', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  // Quick Floating Bubble Modal (Simulates clicking on overlay bubble)
  void _showQuickBubbleModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: const [
                  Icon(Icons.bolt, color: Colors.amber),
                  SizedBox(width: 8),
                  Text(
                    'ContextHUD Quick Overlay Menu',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.cleaning_services, color: Colors.teal),
                title: const Text('Quick Paste & Clean Text', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => _currentIndex = 1);
                },
              ),
              ListTile(
                leading: const Icon(Icons.calculate, color: Colors.amber),
                title: const Text('Analyze Current Purchase', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => _currentIndex = 2);
                },
              ),
              ListTile(
                leading: const Icon(Icons.sticky_note_2, color: Colors.purple),
                title: const Text('View Pinned Sticky Notes', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => _currentIndex = 3);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Monetization Ad Placement Banner Placeholder
  Widget _buildMonetizationAdBanner() {
    return Container(
      width: double.infinity,
      height: 50,
      color: const Color(0xFF020617),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.monetization_on, color: Colors.amber, size: 16),
          SizedBox(width: 8),
          Text(
            'ADVERTISEMENT PLACEHOLDER (ADMOB READY)',
            style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5),
          ),
        ],
      ),
    );
  }
}