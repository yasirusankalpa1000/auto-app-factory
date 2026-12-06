import 'package:flutter/material.dart';

void main() {
  runApp(const OmniBubbleApp());
}

class OmniBubbleApp extends StatelessWidget {
  const OmniBubbleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniBubble',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF121218),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  bool _isFloatingEnabled = true;
  Offset _bubblePosition = const Offset(20, 150);
  bool _isBubbleExpanded = false;
  int _engagementPoints = 145;

  // Snippets
  final List<Map<String, String>> _snippets = [
    {'title': 'Bank Account', 'content': 'ACC: 9876-5432-1098 | Swift: OMNIIN'},
    {'title': 'Home Address', 'content': '420 Horizon Avenue, Tech City, NY 10001'},
    {'title': 'Quick Reply', 'content': 'Hey! Thanks for reaching out. I will check and reply shortly.'},
  ];

  // Bill Splitter State
  double _billAmount = 85.0;
  int _peopleCount = 3;
  double _tipPercentage = 15.0;

  // Text Tool State
  final TextEditingController _textController = TextEditingController();
  String _formattedText = '';
  int _wordCount = 0;
  int _charCount = 0;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _addSnippet(String title, String content) {
    if (title.trim().isNotEmpty && content.trim().isNotEmpty) {
      setState(() {
        _snippets.add({'title': title, 'content': content});
        _engagementPoints += 15;
      });
    }
  }

  void _copyToClipboard(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied: "$text"'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.teal,
      ),
    );
    setState(() {
      _engagementPoints += 5;
    });
  }

  void _updateTextStats(String text) {
    setState(() {
      _charCount = text.length;
      _wordCount = text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;
      _formattedText = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenSize = mediaQuery.size;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildTopAppBar(),
                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: [
                      _buildSnippetDeckTab(),
                      _buildMicroSplitterTab(),
                      _buildTextWorkbenchTab(),
                      _buildSettingsAndOverlayTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (_isFloatingEnabled) _buildDraggableFloatingBubble(screenSize),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarItemType.fixed,
        backgroundColor: const Color(0xFF1E1E28),
        selectedItemColor: Colors.deepPurpleAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: 'Deck',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Splitter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Workbench',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'Floating Hub',
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E28),
        border: Border(bottom: BorderSide(color: Colors.white70)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.widgets, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'OmniBubble',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    'Smart Floating Companion',
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  '$_engagementPoints PTS',
                  style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraggableFloatingBubble(Size screenSize) {
    return Positioned(
      left: _bubblePosition.dx,
      top: _bubblePosition.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            double newX = _bubblePosition.dx + details.delta.dx;
            double newY = _bubblePosition.dy + details.delta.dy;
            newX = newX.clamp(10.0, screenSize.width - 70.0);
            newY = newY.clamp(40.0, screenSize.height - 120.0);
            _bubblePosition = Offset(newX, newY);
          });
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _isBubbleExpanded = !_isBubbleExpanded;
                });
              },
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.deepPurpleAccent, Colors.teal],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.flash_on, color: Colors.white, size: 28),
              ),
            ),
            if (_isBubbleExpanded)
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 220,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF262636),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.deepPurpleAccent.withOpacity(0.5)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Quick Floating Actions',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        InkWell(
                          onTap: () => setState(() => _isBubbleExpanded = false),
                          child: const Icon(Icons.close, size: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white70),
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.copy, color: Colors.teal, size: 18),
                      title: const Text('Copy Last Snippet', style: TextStyle(fontSize: 12, color: Colors.white)),
                      onTap: () {
                        if (_snippets.isNotEmpty) {
                          _copyToClipboard(_snippets.last['content']!);
                        }
                      },
                    ),
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.monetization_on, color: Colors.amber, size: 18),
                      title: const Text('Quick Split \$85 / 3', style: TextStyle(fontSize: 12, color: Colors.white)),
                      onTap: () {
                        _copyToClipboard('Total per person: \$${((85 * 1.15) / 3).toStringAsFixed(2)}');
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // TAB 1: Snippet Deck
  Widget _buildSnippetDeckTab() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Smart Clipboard Deck', '1-Tap Copy for Daily Messaging & Transactions'),
            const SizedBox(height: 16),
            Card(
              color: const Color(0xFF1E1E28),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Add Quick Snippet', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 10),
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Label (e.g. Work Email)',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: contentController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Content / Text to copy',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          _addSnippet(titleController.text, contentController.text);
                          titleController.clear();
                          contentController.clear();
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('Save Snippet'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  backgroundColor: Colors.deepPurple.withOpacity(0.2),
                  label: Text('Total Saved: ${_snippets.length}'),
                ),
                Chip(
                  backgroundColor: Colors.teal.withOpacity(0.2),
                  label: const Text('Auto-Sync: Ready'),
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
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(item['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        item['content'] ?? '',
                        style: const TextStyle(color: Colors.grey),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.content_copy, color: Colors.teal),
                          onPressed: () => _copyToClipboard(item['content'] ?? ''),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.grey),
                          onPressed: () {
                            setState(() {
                              _snippets.removeAt(index);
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

  // TAB 2: Micro Splitter & Discount Helper
  Widget _buildMicroSplitterTab() {
    final double tipAmount = (_billAmount * _tipPercentage) / 100;
    final double totalAmount = _billAmount + tipAmount;
    final double perPerson = _peopleCount > 0 ? totalAmount / _peopleCount : 0;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Micro Bill & Tip Splitter', 'Calculate & share shared expenses instantly'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2E1C4A), Color(0xFF1E1E28)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.deepPurpleAccent.withOpacity(0.4)),
              ),
              child: Column(
                children: [
                  const Text('PER PERSON PAYABLE', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 6),
                  FittedBox(
                    child: Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                    ),
                  ),
                  const Divider(color: Colors.white70, height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMiniStat('Total Bill', '\$${_billAmount.toStringAsFixed(2)}'),
                      _buildMiniStat('Tip (${_tipPercentage.toInt()}%)', '\$${tipAmount.toStringAsFixed(2)}'),
                      _buildMiniStat('Grand Total', '\$${totalAmount.toStringAsFixed(2)}'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: const Color(0xFF1E1E28),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bill Amount: \$${_billAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white)),
                    Slider(
                      value: _billAmount,
                      min: 5.0,
                      max: 500.0,
                      divisions: 99,
                      activeColor: Colors.deepPurpleAccent,
                      onChanged: (val) => setState(() => _billAmount = val),
                    ),
                    const SizedBox(height: 12),
                    Text('Split Among: $_peopleCount People', style: const TextStyle(color: Colors.white)),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: Colors.grey),
                          onPressed: () {
                            if (_peopleCount > 1) setState(() => _peopleCount--);
                          },
                        ),
                        Expanded(
                          child: Slider(
                            value: _peopleCount.toDouble(),
                            min: 1,
                            max: 20,
                            divisions: 19,
                            activeColor: Colors.teal,
                            onChanged: (val) => setState(() => _peopleCount = val.toInt()),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline, color: Colors.grey),
                          onPressed: () => setState(() => _peopleCount++),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('Tip Percentage: ${_tipPercentage.toInt()}%', style: const TextStyle(color: Colors.white)),
                    Slider(
                      value: _tipPercentage,
                      min: 0,
                      max: 40,
                      divisions: 8,
                      activeColor: Colors.amber,
                      onChanged: (val) => setState(() => _tipPercentage = val),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                        onPressed: () {
                          _copyToClipboard('Split Bill: Total \$${totalAmount.toStringAsFixed(2)} for $_peopleCount people = \$${perPerson.toStringAsFixed(2)} each.');
                        },
                        icon: const Icon(Icons.share, color: Colors.white),
                        label: const Text('Copy Split Breakdown', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 3: Text & Social Workbench
  Widget _buildTextWorkbenchTab() {
    double readingTimeMinutes = _wordCount / 200;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Text & Social Workbench', 'Clean, count, and format text on the go'),
            const SizedBox(height: 16),
            TextField(
              controller: _textController,
              maxLines: 4,
              onChanged: _updateTextStats,
              decoration: const InputDecoration(
                hintText: 'Type or paste content here to inspect/format...',
                border: OutlineInputBorder(),
                fillColor: Color(0xFF1E1E28),
                filled: true,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildStatBadge('Words', '$_wordCount', Colors.blue),
                _buildStatBadge('Characters', '$_charCount', Colors.purple),
                _buildStatBadge('Est. Read Time', '${readingTimeMinutes.toStringAsFixed(1)} min', Colors.orange),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Instant Text Actions', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  avatar: const Icon(Icons.text_fields, size: 16),
                  label: const Text('UPPERCASE'),
                  onPressed: () {
                    _textController.text = _textController.text.toUpperCase();
                    _updateTextStats(_textController.text);
                  },
                ),
                ActionChip(
                  avatar: const Icon(Icons.text_format, size: 16),
                  label: const Text('lowercase'),
                  onPressed: () {
                    _textController.text = _textController.text.toLowerCase();
                    _updateTextStats(_textController.text);
                  },
                ),
                ActionChip(
                  avatar: const Icon(Icons.cleaning_services, size: 16),
                  label: const Text('Trim Extra Spaces'),
                  onPressed: () {
                    _textController.text = _textController.text.replaceAll(RegExp(r'\s+'), ' ').trim();
                    _updateTextStats(_textController.text);
                  },
                ),
                ActionChip(
                  avatar: const Icon(Icons.tag, size: 16),
                  label: const Text('Convert to #Hashtags'),
                  onPressed: () {
                    final words = _textController.text.split(RegExp(r'\s+'));
                    final hashtags = words.where((w) => w.isNotEmpty).map((w) => '#$w').join(' ');
                    _textController.text = hashtags;
                    _updateTextStats(hashtags);
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_formattedText.isNotEmpty)
              Card(
                color: const Color(0xFF1E1E28),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Formatted Preview', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          IconButton(
                            icon: const Icon(Icons.copy, size: 18, color: Colors.teal),
                            onPressed: () => _copyToClipboard(_textController.text),
                          ),
                        ],
                      ),
                      Text(
                        _formattedText,
                        style: const TextStyle(color: Colors.white),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // TAB 4: Floating Hub Settings & Overlay Simulation
  Widget _buildSettingsAndOverlayTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Floating Hub & System Preferences', 'Customize overlay bubbles and rapid shortcuts'),
            const SizedBox(height: 16),
            Card(
              color: const Color(0xFF1E1E28),
              child: SwitchListTile(
                title: const Text('Enable Floating Screen Bubble', style: TextStyle(color: Colors.white)),
                subtitle: const Text('Keeps quick actions accessible on top of your app view', style: TextStyle(color: Colors.grey)),
                value: _isFloatingEnabled,
                activeColor: Colors.teal,
                onChanged: (val) {
                  setState(() {
                    _isFloatingEnabled = val;
                  });
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E1E28),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Daily Engagement Rewards', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 8),
                    const Text(
                      'Earn points by organizing snippets, splitting bills, and formatting texts. Higher usage unlocks automated floating shortcuts.',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 14),
                    LinearProgressIndicator(
                      value: (_engagementPoints % 200) / 200,
                      backgroundColor: Colors.white70,
                      color: Colors.amber,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Current Level: ${(_engagementPoints ~/ 200) + 1}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                        Text('$_engagementPoints / 200 XP', style: const TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: const Color(0xFF1E1E28),
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.notifications_active, color: Colors.deepPurpleAccent),
                    title: Text('Dynamic Notification Deck', style: TextStyle(color: Colors.white)),
                    subtitle: Text('Simulate persistent utility notifications in background', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    trailing: Icon(Icons.check_circle, color: Colors.teal, size: 20),
                  ),
                  Divider(color: Colors.white70, height: 1),
                  ListTile(
                    leading: Icon(Icons.bolt, color: Colors.amber),
                    title: Text('Auto-Copy Memory Buffer', style: TextStyle(color: Colors.white)),
                    subtitle: Text('Automatically sync copied items into Snippet Deck', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    trailing: Icon(Icons.check_circle, color: Colors.teal, size: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widgets
  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildMiniStat(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    );
  }

  Widget _buildStatBadge(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Column(
        children: [
          Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}