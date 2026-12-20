import 'package:flutter/material.dart';

void main() {
  runApp(const FloatDeckApp());
}

class FloatDeckApp extends StatefulWidget {
  const FloatDeckApp({Key? key}) : super(key: key);

  @override
  State<FloatDeckApp> createState() => _FloatDeckAppState();
}

class _FloatDeckAppState extends State<FloatDeckApp> {
  bool _isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatDeck',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF4F6F9),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),
      home: MainScreen(
        isDarkMode: _isDarkMode,
        onToggleTheme: () {
          setState(() {
            _isDarkMode = !_isDarkMode;
          });
        },
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const MainScreen({
    Key? key,
    required this.isDarkMode,
    required this.onToggleTheme,
  }) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  int _engagementPoints = 350;
  bool _overlayServiceActive = true;

  // Floating Bubble Position
  double _bubbleX = 20.0;
  double _bubbleY = 220.0;
  bool _isFloatingCardOpen = false;
  int _activeFloatingTab = 0; // 0: Note, 1: Split, 2: Tasks, 3: Tint

  // Screen Tint Intensity
  double _tintOpacity = 0.15;

  // Saved Data
  final List<Map<String, String>> _clips = [
    {
      'title': 'Wifi Password Office',
      'content': 'SecurePass#2025!',
      'tag': 'Code'
    },
    {
      'title': 'Reference Video Link',
      'content': 'https://flutter.dev/docs',
      'tag': 'Link'
    },
    {
      'title': 'Grocery List Snippet',
      'content': 'Almond Milk, Organic Eggs, Brown Bread',
      'tag': 'Note'
    },
  ];

  final List<Map<String, dynamic>> _microTasks = [
    {'title': 'Send client quick invoice breakdown', 'done': false},
    {'title': 'Copy tracking number for order', 'done': true},
    {'title': 'Check evening split bill expenses', 'done': false},
  ];

  // Quick Calculator Controllers
  final TextEditingController _billTotalController =
      TextEditingController(text: "85.00");
  double _splitPeople = 3;
  double _tipPercentage = 15;

  final TextEditingController _quickNoteInputController =
      TextEditingController();
  final TextEditingController _clipTitleController = TextEditingController();
  final TextEditingController _clipContentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.widgets, color: Colors.indigoAccent),
            const SizedBox(width: 8),
            const Text(
              'FloatDeck',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber),
            ),
            child: Row(
              children: [
                const Icon(Icons.stars, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(
                  '$_engagementPoints pts',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
                widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildFloatingCanvasTab(),
          _buildClipStudioTab(),
          _buildMicroCalculatorsTab(),
          _buildDeckSettingsTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
            _engagementPoints += 5; // Reward active usage
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.touch_app),
            label: 'Floating Canvas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_paste),
            label: 'Clip Studio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Micro Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'Deck Hub',
          ),
        ],
      ),
    );
  }

  // ================= TAB 1: FLOATING CANVAS (LIVE SIMULATION) =================
  Widget _buildFloatingCanvasTab() {
    final mediaQuery = MediaQuery.of(context);
    final maxW = mediaQuery.size.width;
    final maxH = mediaQuery.size.height - 200;

    return SafeArea(
      child: Stack(
        children: [
          // Simulated App Background Content
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.indigo, Colors.blueAccent],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.shield, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Active Overlay Engine',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Drag the glowing FloatDeck bubble anywhere on your screen. Tap it to access instant micro-tools without interrupting your workflow!',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                const Text(
                  'Simulated App Environment',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),

                // Simulated Social Feed Card
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Colors.blue,
                              child: Icon(Icons.person, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Daily Productivity Feed',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text('2 mins ago • Public',
                                      style: TextStyle(
                                          fontSize: 11, color: Colors.grey)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Reading an article or shopping online? Open your FloatDeck bubble right on top to split bills, take instant notes, or check micro-tasks!',
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 140,
                          decoration: BoxDecoration(
                            color: Colors.indigo.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: Colors.indigo.withOpacity(0.3)),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.open_in_new,
                                    size: 36, color: Colors.indigoAccent),
                                SizedBox(height: 6),
                                Text(
                                  'Browsing Web / Watching Content...',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.indigoAccent),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Simulated E-Commerce Split Card
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.monetization_on,
                            size: 40, color: Colors.teal),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Group Shopping Checkout',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                  'Use Floating Splitter pod to instantly split costs!',
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 100), // Spacing for floating bubble drag
              ],
            ),
          ),

          // Simulated Screen Blue Light / Tint Filter Overlay
          IgnorePointer(
            child: Container(
              color: Colors.amber.withOpacity(_tintOpacity),
            ),
          ),

          // Floating Draggable Bubble Widget
          Positioned(
            left: _bubbleX.clamp(10.0, maxW - 70.0),
            top: _bubbleY.clamp(10.0, maxH - 70.0),
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _bubbleX += details.delta.dx;
                  _bubbleY += details.delta.dy;
                });
              },
              onTap: () {
                setState(() {
                  _isFloatingCardOpen = !_isFloatingCardOpen;
                  _engagementPoints += 2;
                });
              },
              child: Material(
                elevation: 10,
                shape: const CircleBorder(),
                color: Colors.indigoAccent,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.indigoAccent.withOpacity(0.5),
                        blurRadius: 12,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        _isFloatingCardOpen ? Icons.close : Icons.widgets,
                        color: Colors.white,
                        size: 28,
                      ),
                      Positioned(
                        right: 4,
                        top: 4,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Colors.greenAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Active Floating Card Modal Simulation
          if (_isFloatingCardOpen)
            Positioned(
              left: 20,
              right: 20,
              top: 100,
              child: Card(
                elevation: 16,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: Border.all(color: Colors.indigoAccent, width: 1.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header & Floating Tool Selector
                      Row(
                        children: [
                          const Icon(Icons.drag_handle, color: Colors.grey),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'FloatDeck Overlay Pod',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, size: 20),
                            onPressed: () {
                              setState(() {
                                _isFloatingCardOpen = false;
                              });
                            },
                          )
                        ],
                      ),
                      const Divider(),
                      const SizedBox(height: 6),

                      // Tool Pod Buttons
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildPodChip(0, Icons.edit_note, 'Notepad'),
                            _buildPodChip(1, Icons.calculate, 'Splitter'),
                            _buildPodChip(
                                2, Icons.check_circle_outline, 'Tasks'),
                            _buildPodChip(3, Icons.color_lens, 'Tint'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Active Pod Body Content
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: _buildActiveFloatingPodContent(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPodChip(int index, IconData icon, String label) {
    final isSelected = _activeFloatingTab == index;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        selected: isSelected,
        showCheckmark: false,
        avatar: Icon(
          icon,
          size: 16,
          color: isSelected ? Colors.white : Colors.indigoAccent,
        ),
        label: Text(label),
        selectedColor: Colors.indigoAccent,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : null,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        onSelected: (val) {
          setState(() {
            _activeFloatingTab = index;
          });
        },
      ),
    );
  }

  Widget _buildActiveFloatingPodContent() {
    switch (_activeFloatingTab) {
      case 0: // Floating Quick Notepad
        return Column(
          key: const ValueKey(0),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _quickNoteInputController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Jot down quick thoughts or text clips here...',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.all(10),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    _quickNoteInputController.clear();
                  },
                  icon: const Icon(Icons.refresh, size: 16),
                  label: const Text('Clear'),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (_quickNoteInputController.text.trim().isNotEmpty) {
                      setState(() {
                        _clips.add({
                          'title': 'Quick Floating Note',
                          'content': _quickNoteInputController.text.trim(),
                          'tag': 'Note',
                        });
                        _quickNoteInputController.clear();
                        _engagementPoints += 10;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Saved snippet to Clip Studio!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.bookmark, size: 16),
                  label: const Text('Save Snippet'),
                ),
              ],
            ),
          ],
        );

      case 1: // Floating Quick Splitter
        double total = double.tryParse(_billTotalController.text) ?? 0.0;
        double tipAmount = total * (_tipPercentage / 100);
        double grandTotal = total + tipAmount;
        double perPerson = grandTotal / _splitPeople;

        return Column(
          key: const ValueKey(1),
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _billTotalController,
                    keyboardType: TextInputType.number,
                    onChanged: (val) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Total Bill (\$)',
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.teal),
                  ),
                  child: Column(
                    children: [
                      const Text('Each Pays',
                          style: TextStyle(fontSize: 10, color: Colors.teal)),
                      Text(
                        '\$${perPerson.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text('People: ${_splitPeople.toInt()}',
                    style: const TextStyle(fontSize: 12)),
                Expanded(
                  child: Slider(
                    value: _splitPeople,
                    min: 1,
                    max: 10,
                    divisions: 9,
                    onChanged: (val) => setState(() => _splitPeople = val),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text('Tip: ${_tipPercentage.toInt()}%',
                    style: const TextStyle(fontSize: 12)),
                Expanded(
                  child: Slider(
                    value: _tipPercentage,
                    min: 0,
                    max: 30,
                    divisions: 6,
                    onChanged: (val) => setState(() => _tipPercentage = val),
                  ),
                ),
              ],
            ),
          ],
        );

      case 2: // Floating Micro Tasks
        return Column(
          key: const ValueKey(2),
          children: [
            SizedBox(
              height: 130,
              child: ListView.builder(
                itemCount: _microTasks.length,
                itemBuilder: (context, idx) {
                  final task = _microTasks[idx];
                  return CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      task['title'],
                      style: TextStyle(
                        fontSize: 13,
                        decoration: task['done']
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    value: task['done'],
                    onChanged: (val) {
                      setState(() {
                        _microTasks[idx]['done'] = val ?? false;
                        if (val == true) _engagementPoints += 5;
                      });
                    },
                  );
                },
              ),
            ),
          ],
        );

      case 3: // Screen Tint Pod
        return Column(
          key: const ValueKey(3),
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb, color: Colors.amber),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ambient Blue Light Filter',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Intensity: ${(_tintOpacity * 100).toInt()}%',
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Slider(
              value: _tintOpacity,
              min: 0.0,
              max: 0.5,
              onChanged: (val) {
                setState(() {
                  _tintOpacity = val;
                });
              },
            ),
          ],
        );

      default:
        return const SizedBox();
    }
  }

  // ================= TAB 2: CLIP STUDIO & SNIPPET MANAGER =================
  Widget _buildClipStudioTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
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
                      'Floating Clip Studio',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Store & copy text snippets instantly',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () => _showAddClipDialog(),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Add Clip'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Clip List Display
            if (_clips.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30.0),
                  child: Text('No saved clips yet!'),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _clips.length,
                itemBuilder: (context, index) {
                  final clip = _clips[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.indigo.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  clip['tag'] ?? 'Snippet',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.indigoAccent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.content_copy,
                                        size: 18, color: Colors.indigoAccent),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'Copied "${clip['title']}" to clipboard!'),
                                          duration: const Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        size: 18, color: Colors.redAccent),
                                    onPressed: () {
                                      setState(() {
                                        _clips.removeAt(index);
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            clip['title'] ?? '',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.04),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              clip['content'] ?? '',
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 13,
                              ),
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
      ),
    );
  }

  void _showAddClipDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Floating Snippet'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _clipTitleController,
              decoration: const InputDecoration(
                labelText: 'Snippet Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _clipContentController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Content / Text / Link',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_clipTitleController.text.isNotEmpty &&
                  _clipContentController.text.isNotEmpty) {
                setState(() {
                  _clips.add({
                    'title': _clipTitleController.text.trim(),
                    'content': _clipContentController.text.trim(),
                    'tag': 'Custom',
                  });
                  _clipTitleController.clear();
                  _clipContentController.clear();
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // ================= TAB 3: MICRO-CALCULATORS & TOOLS HUB =================
  Widget _buildMicroCalculatorsTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Micro-Calculators Hub',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Instant tools designed for quick daily micro-decisions',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Card 1: Instant Discount & Tax Visualizer
            _DiscountCalculatorCard(),

            const SizedBox(height: 16),

            // Card 2: Unit Quick Converter Card
            _QuickConverterCard(),
          ],
        ),
      ),
    );
  }

  // ================= TAB 4: DECK SETTINGS & ENGAGEMENT HUB =================
  Widget _buildDeckSettingsTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Deck Settings & Analytics',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Manage system permissions and overlay behavior',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Floating Overlay Switch Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: SwitchListTile(
                title: const Text(
                  'Display Floating Bubble',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                    'Allows FloatDeck bubble to float over other apps'),
                value: _overlayServiceActive,
                activeColor: Colors.indigoAccent,
                onChanged: (val) {
                  setState(() {
                    _overlayServiceActive = val;
                  });
                },
              ),
            ),
            const SizedBox(height: 16),

            // Daily Retention & Usage Analytics Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.bar_chart, color: Colors.indigoAccent),
                        SizedBox(width: 8),
                        Text(
                          'Daily Overlay Analytics',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatMetric('42 mins', 'Active Overlay'),
                        _buildStatMetric('18', 'Tools Used'),
                        _buildStatMetric('$_engagementPoints', 'App Points'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Theme Unlocks Store
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bubble Themes & Style Pods',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAxisAlignment.center,
                      children: [
                        Chip(
                          avatar: const CircleAvatar(
                              backgroundColor: Colors.indigoAccent),
                          label: const Text('Indigo Core (Active)'),
                        ),
                        Chip(
                          avatar:
                              const CircleAvatar(backgroundColor: Colors.teal),
                          label: const Text('Emerald Neon (Unlocked)'),
                        ),
                        Chip(
                          avatar: const CircleAvatar(
                              backgroundColor: Colors.amber),
                          label: const Text('Golden Luxe (500 pts)'),
                        ),
                      ],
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

  Widget _buildStatMetric(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.indigoAccent,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }
}

// Discount & Tax Visualizer Sub-Widget
class _DiscountCalculatorCard extends StatefulWidget {
  @override
  State<_DiscountCalculatorCard> createState() => _DiscountCalculatorCardState();
}

class _DiscountCalculatorCardState extends State<_DiscountCalculatorCard> {
  final TextEditingController _priceController =
      TextEditingController(text: "120.00");
  double _discountPercent = 20;

  @override
  Widget build(BuildContext context) {
    double original = double.tryParse(_priceController.text) ?? 0.0;
    double savings = original * (_discountPercent / 100);
    double finalPrice = original - savings;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.monetization_on, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'Instant Discount Visualizer',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              onChanged: (val) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Original Price (\$)',
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('Discount: ${_discountPercent.toInt()}%',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                Expanded(
                  child: Slider(
                    value: _discountPercent,
                    min: 0,
                    max: 90,
                    divisions: 18,
                    activeColor: Colors.green,
                    onChanged: (val) => setState(() => _discountPercent = val),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('You Save',
                          style: TextStyle(fontSize: 11, color: Colors.green)),
                      Text(
                        '\$${savings.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                            fontSize: 16),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('Final Deal Price',
                          style: TextStyle(fontSize: 11, color: Colors.grey)),
                      Text(
                        '\$${finalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Quick Unit Converter Sub-Widget
class _QuickConverterCard extends StatefulWidget {
  @override
  State<_QuickConverterCard> createState() => _QuickConverterCardState();
}

class _QuickConverterCardState extends State<_QuickConverterCard> {
  final TextEditingController _inputController =
      TextEditingController(text: "10");
  bool _isKgToLbs = true;

  @override
  Widget build(BuildContext context) {
    double inputVal = double.tryParse(_inputController.text) ?? 0.0;
    double outputVal = _isKgToLbs ? inputVal * 2.20462 : inputVal / 2.20462;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Icon(Icons.refresh, color: Colors.orange),
                    SizedBox(width: 8),
                    Text(
                      'Micro Weight Converter',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.swap_horiz, color: Colors.indigoAccent),
                  onPressed: () {
                    setState(() {
                      _isKgToLbs = !_isKgToLbs;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    keyboardType: TextInputType.number,
                    onChanged: (val) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: _isKgToLbs ? 'Kilograms (kg)' : 'Pounds (lbs)',
                      border: const OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(Icons.arrow_forward, color: Colors.grey),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.orange.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isKgToLbs ? 'Pounds (lbs)' : 'Kilograms (kg)',
                          style: const TextStyle(
                              fontSize: 10, color: Colors.orange),
                        ),
                        Text(
                          outputVal.toStringAsFixed(2),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}