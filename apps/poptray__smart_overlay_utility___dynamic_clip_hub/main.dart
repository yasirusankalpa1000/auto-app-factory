import 'package:flutter/material.dart';

void main() {
  runApp(const PopTrayApp());
}

class PopTrayApp extends StatelessWidget {
  const PopTrayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PopTray',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121218),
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
  bool _isOverlayEnabled = true;
  
  // Floating bubble position state
  double _bubbleX = 20.0;
  double _bubbleY = 150.0;
  bool _isBubbleExpanded = false;

  // Clip Vault State
  final List<Map<String, dynamic>> _snippets = [
    {
      'id': '1',
      'title': 'Wi-Fi Guest Code',
      'content': 'SSID: Home_Guest_5G | Pass: SecurePass2025!',
      'category': 'Quick Share',
      'color': Colors.blue,
      'isPinned': true,
    },
    {
      'id': '2',
      'title': 'Work Billing Address',
      'content': 'Suite 404, Tech Park Ave, Innovation District, NY 10001',
      'category': 'Work',
      'color': Colors.purple,
      'isPinned': true,
    },
    {
      'id': '3',
      'title': 'Quick Intro Template',
      'content': 'Hey! Thanks for reaching out. You can check our project updates here: https://example.com/demo',
      'category': 'Social',
      'color': Colors.teal,
      'isPinned': false,
    },
  ];

  // Clipboard Transformer State
  final TextEditingController _inputTransformerController = TextEditingController();
  String _transformedOutput = '';

  // Micro Splitter State
  final TextEditingController _billAmountController = TextEditingController(text: '85.50');
  int _peopleCount = 3;
  double _tipPercentage = 15.0;

  void _addSnippet(String title, String content, String category) {
    setState(() {
      _snippets.insert(0, {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': title,
        'content': content,
        'category': category,
        'color': Colors.indigo,
        'isPinned': false,
      });
    });
  }

  void _deleteSnippet(String id) {
    setState(() {
      _snippets.removeWhere((item) => item['id'] == id);
    });
  }

  void _togglePinSnippet(String id) {
    setState(() {
      final index = _snippets.indexWhere((item) => item['id'] == id);
      if (index != -1) {
        _snippets[index]['isPinned'] = !_snippets[index]['isPinned'];
      }
    });
  }

  // Text Transform Logic
  void _cleanText(String mode) {
    String input = _inputTransformerController.text;
    if (input.isEmpty) return;

    setState(() {
      if (mode == 'clean_url') {
        // Strip common tracking queries like ?utm_source=...
        Uri? uri = Uri.tryParse(input);
        if (uri != null && uri.hasQuery) {
          _transformedOutput = '${uri.scheme}://${uri.host}${uri.path}';
        } else {
          _transformedOutput = input.split('?').first;
        }
      } else if (mode == 'bullet_list') {
        List<String> lines = input.split('\n');
        _transformedOutput = lines
            .where((line) => line.trim().isNotEmpty)
            .map((line) => '• ${line.trim()}')
            .join('\n');
      } else if (mode == 'trim_spaces') {
        _transformedOutput = input.replaceAll(RegExp(r'\s+'), ' ').trim();
      } else if (mode == 'uppercase') {
        _transformedOutput = input.toUpperCase();
      } else if (mode == 'lowercase') {
        _transformedOutput = input.toLowerCase();
      }
    });
  }

  void _showSnackBar(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main App Pages
            IndexedStack(
              index: _currentIndex,
              children: [
                _buildOverlayDashboardTab(),
                _buildClipboardTransformerTab(),
                _buildMicroSplitterTab(),
                _buildClipVaultTab(),
              ],
            ),

            // Simulated Floating Draggable Overlay Bubble
            if (_isOverlayEnabled)
              Positioned(
                left: _bubbleX,
                top: _bubbleY,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      _bubbleX = (_bubbleX + details.delta.dx).clamp(10.0, size.width - 70.0);
                      _bubbleY = (_bubbleY + details.delta.dy).clamp(10.0, size.height - 150.0);
                    });
                  },
                  onTap: () {
                    setState(() {
                      _isBubbleExpanded = !_isBubbleExpanded;
                    });
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _isBubbleExpanded ? Colors.purple : Colors.deepPurple,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          _isBubbleExpanded ? Icons.close : Icons.widgets,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      if (_isBubbleExpanded) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF22222E),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white70),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildBubbleActionRow(Icons.content_copy, 'Quick Clip', () {
                                _showSnackBar('Copied top snippet to clipboard!');
                                setState(() => _isBubbleExpanded = false);
                              }),
                              const Divider(height: 10, color: Colors.white70),
                              _buildBubbleActionRow(Icons.cleaning_services, 'Clean Link', () {
                                setState(() {
                                  _currentIndex = 1;
                                  _isBubbleExpanded = false;
                                });
                              }),
                              const Divider(height: 10, color: Colors.white70),
                              _buildBubbleActionRow(Icons.calculate, 'Split Bill', () {
                                setState(() {
                                  _currentIndex = 2;
                                  _isBubbleExpanded = false;
                                });
                              }),
                            ],
                          ),
                        ),
                      ],
                    ],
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
        backgroundColor: const Color(0xFF1E1E28),
        selectedItemColor: Colors.purpleAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Hub Dock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cleaning_services),
            label: 'Text Cleaner',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Quick Split',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Clip Vault',
          ),
        ],
      ),
    );
  }

  Widget _buildBubbleActionRow(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: Colors.purpleAccent),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: OVERLAY & SYSTEM DASHBOARD
  Widget _buildOverlayDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'PopTray Control Hub',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'Persistent floating helper for daily micro-tasks',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _isOverlayEnabled,
                activeColor: Colors.purpleAccent,
                onChanged: (val) {
                  setState(() {
                    _isOverlayEnabled = val;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Status Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade900, Colors.deepPurple.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white70,
                  radius: 24,
                  child: Icon(Icons.touch_app, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isOverlayEnabled ? 'Floating Dock Active' : 'Dock Paused',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _isOverlayEnabled
                            ? 'Drag the floating widget anywhere on screen for instant access.'
                            : 'Enable switch to launch your persistent helper widget.',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Quick Action Palette',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildQuickActionChip(Icons.link_off, 'Clean URL Link', () => setState(() => _currentIndex = 1)),
              _buildQuickActionChip(Icons.format_list_bulleted, 'Make Bullet List', () => setState(() => _currentIndex = 1)),
              _buildQuickActionChip(Icons.monetization_on, 'Split Expense', () => setState(() => _currentIndex = 2)),
              _buildQuickActionChip(Icons.note_add, 'Add Clip Note', () => _showAddSnippetDialog()),
            ],
          ),
          const SizedBox(height: 24),

          const Text(
            'Pinned Quick Clips',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _snippets.where((s) => s['isPinned'] == true).length,
            itemBuilder: (context, index) {
              final item = _snippets.where((s) => s['isPinned'] == true).toList()[index];
              return Card(
                color: const Color(0xFF1E1E28),
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  title: Text(item['title'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  subtitle: Text(
                    item['content'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.content_copy, color: Colors.purpleAccent, size: 20),
                    onPressed: () => _showSnackBar('Copied: ${item['title']}'),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 16),
          // Interactive Color Grid Helper
          const Text(
            'Tap-to-Copy Quick Hex Colors',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildColorHexChip('#FF5722', Colors.deepOrange),
              _buildColorHexChip('#2196F3', Colors.blue),
              _buildColorHexChip('#4CAF50', Colors.green),
              _buildColorHexChip('#9C27B0', Colors.purple),
              _buildColorHexChip('#FFC107', Colors.amber),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionChip(IconData icon, String label, VoidCallback onTap) {
    return ActionChip(
      avatar: Icon(icon, size: 18, color: Colors.purpleAccent),
      label: Text(label, style: const TextStyle(color: Colors.white, fontSize: 13)),
      backgroundColor: const Color(0xFF1E1E28),
      side: const BorderSide(color: Colors.white70),
      onPressed: onTap,
    );
  }

  Widget _buildColorHexChip(String hex, Color color) {
    return InkWell(
      onTap: () => _showSnackBar('Copied color code $hex'),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E28),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white70),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 14, height: 14, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Text(hex, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  // TAB 2: CLIPBOARD TRANSFORMER
  Widget _buildClipboardTransformerTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Text & Link Cleaner',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const Text(
            'Strip tracking code, clean extra spaces & format text instantly',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          TextField(
            controller: _inputTransformerController,
            maxLines: 4,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Paste messy tracking link or raw text here...',
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFF1E1E28),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear, color: Colors.grey),
                onPressed: () {
                  _inputTransformerController.clear();
                  setState(() => _transformedOutput = '');
                },
              ),
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            'Transform Action:',
            style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                onPressed: () => _cleanText('clean_url'),
                icon: const Icon(Icons.link_off, size: 16, color: Colors.white),
                label: const Text('Strip Link Tracking', style: TextStyle(color: Colors.white)),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E2E3E)),
                onPressed: () => _cleanText('bullet_list'),
                icon: const Icon(Icons.format_list_bulleted, size: 16, color: Colors.purpleAccent),
                label: const Text('Make Bullets', style: TextStyle(color: Colors.white)),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E2E3E)),
                onPressed: () => _cleanText('trim_spaces'),
                icon: const Icon(Icons.space_bar, size: 16, color: Colors.purpleAccent),
                label: const Text('Trim Spaces', style: TextStyle(color: Colors.white)),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E2E3E)),
                onPressed: () => _cleanText('uppercase'),
                icon: const Icon(Icons.text_fields, size: 16, color: Colors.purpleAccent),
                label: const Text('UPPERCASE', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: 24),

          if (_transformedOutput.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E28),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.purpleAccent.withOpacity(0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Cleaned Output:',
                        style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.content_copy, color: Colors.white),
                        onPressed: () => _showSnackBar('Copied cleaned result!'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _transformedOutput,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // TAB 3: MICRO SPLITTER & CONTEXT GENERATOR
  Widget _buildMicroSplitterTab() {
    double bill = double.tryParse(_billAmountController.text) ?? 0.0;
    double tipAmount = bill * (_tipPercentage / 100.0);
    double totalBill = bill + tipAmount;
    double perPerson = _peopleCount > 0 ? totalBill / _peopleCount : 0.0;

    String shareableText = 'Bill Split Breakdown:\n'
        'Subtotal: \$${bill.toStringAsFixed(2)}\n'
        'Tip (${_tipPercentage.toInt()}%): \$${tipAmount.toStringAsFixed(2)}\n'
        'Total: \$${totalBill.toStringAsFixed(2)}\n'
        '--------------------\n'
        'Each person pays: \$${perPerson.toStringAsFixed(2)} (${_peopleCount} people)';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Instant Split & Share Tagger',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const Text(
            'Calculate micro bill splits & generate ready-to-share summaries',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          Card(
            color: const Color(0xFF1E1E28),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total Bill Amount', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _billAmountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    onChanged: (val) => setState(() {}),
                    decoration: InputDecoration(
                      prefixText: '\$ ',
                      prefixStyle: const TextStyle(color: Colors.purpleAccent, fontSize: 20),
                      filled: true,
                      fillColor: const Color(0xFF121218),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tip: ${_tipPercentage.toInt()}%', style: const TextStyle(color: Colors.white)),
                      Text('+\$${tipAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.purpleAccent)),
                    ],
                  ),
                  Slider(
                    value: _tipPercentage,
                    min: 0,
                    max: 30,
                    divisions: 6,
                    activeColor: Colors.purpleAccent,
                    onChanged: (val) => setState(() => _tipPercentage = val),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Split between people', style: TextStyle(color: Colors.white)),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline, color: Colors.purpleAccent),
                            onPressed: () {
                              if (_peopleCount > 1) setState(() => _peopleCount--);
                            },
                          ),
                          Text('$_peopleCount', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline, color: Colors.purpleAccent),
                            onPressed: () => setState(() => _peopleCount++),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Result Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.purple.shade900.withOpacity(0.4),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.purpleAccent),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Each Person Pays', style: TextStyle(color: Colors.white70)),
                    Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const Divider(height: 20, color: Colors.white70),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    minimumSize: const Size(double.infinity, 44),
                  ),
                  onPressed: () => _showSnackBar('Copied summary to share in WhatsApp/Messages!'),
                  icon: const Icon(Icons.share, color: Colors.white),
                  label: const Text('Copy Formatted Summary', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 4: CLIP VAULT
  Widget _buildClipVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Smart Clip Vault',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    'Store reusable templates & micro notes',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
              IconButton.filled(
                style: IconButton.styleFrom(backgroundColor: Colors.purpleAccent),
                onPressed: () => _showAddSnippetDialog(),
                icon: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _snippets.length,
            itemBuilder: (context, index) {
              final item = _snippets[index];
              return Card(
                color: const Color(0xFF1E1E28),
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: (item['color'] as Color).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              item['category'],
                              style: TextStyle(color: item['color'], fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  item['isPinned'] ? Icons.push_pin : Icons.push_pin_outlined,
                                  color: item['isPinned'] ? Colors.amber : Colors.grey,
                                  size: 20,
                                ),
                                onPressed: () => _togglePinSnippet(item['id']),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                                onPressed: () => _deleteSnippet(item['id']),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['title'],
                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['content'],
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                        softWrap: true,
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.purpleAccent),
                          ),
                          onPressed: () => _showSnackBar('Copied: ${item['title']}'),
                          icon: const Icon(Icons.copy, size: 14, color: Colors.purpleAccent),
                          label: const Text('Copy Text', style: TextStyle(color: Colors.purpleAccent, fontSize: 12)),
                        ),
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

  void _showAddSnippetDialog() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    final categoryController = TextEditingController(text: 'General');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E28),
        title: const Text('New Clip Note', style: TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Title',
                  labelStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                maxLines: 3,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Content / Text Snippet',
                  labelStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: categoryController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Tag Category',
                  labelStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.purpleAccent),
            onPressed: () {
              if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
                _addSnippet(titleController.text, contentController.text, categoryController.text);
                Navigator.pop(context);
              }
            },
            child: const Text('Save Clip', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}