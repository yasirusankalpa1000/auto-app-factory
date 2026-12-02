import 'package:flutter/material.dart';

void main() {
  runApp(const DynamicHUDApp());
}

class DynamicHUDApp extends StatelessWidget {
  const DynamicHUDApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DynamicFloating HUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.deepPurpleAccent,
          secondary: Colors.tealAccent,
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      home: const MainDashboard(),
    );
  }
}

class MainDashboard extends StatefulWidget {
  const MainDashboard({Key? key}) : super(key: key);

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int _currentIndex = 0;
  
  // Floating bubble position state
  double _bubbleX = 20;
  double _bubbleY = 120;
  bool _isBubbleExpanded = false;
  bool _overlayActive = true;
  String _activeFloatingToast = "";
  
  // Snippets storage
  final List<Map<String, String>> _snippets = [
    {"title": "My Bank IBAN", "category": "Finance", "content": "US89370001293847562019"},
    {"title": "Home Address", "category": "Personal", "content": "742 Evergreen Terrace, Springfield"},
    {"title": "Wi-Fi Password", "category": "Work", "content": "SecureGuest2025!"},
    {"title": "Standard Reply", "category": "Work", "content": "Thanks for reaching out! I will get back to you shortly."},
    {"title": "Crypto Wallet", "category": "Finance", "content": "0x71C7656EC7ab88b098defB751B7401B5f6d8976F"},
  ];

  final List<Map<String, String>> _notes = [
    {"title": "Grocery Items", "content": "Milk, Oats, Coffee, Bananas, Protein powder"},
    {"title": "App Idea Notes", "content": "Add interactive floating widgets and live overlay support!"},
  ];

  void _showFloatingToast(String message) {
    setState(() {
      _activeFloatingToast = message;
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          if (_activeFloatingToast == message) {
            _activeFloatingToast = "";
          }
        });
      }
    });
  }

  void _addNewSnippet(String title, String category, String content) {
    setState(() {
      _snippets.insert(0, {
        "title": title,
        "category": category,
        "content": content,
      });
    });
    _showFloatingToast("Snippet saved to HUD Vault!");
  }

  void _addNewNote(String title, String content) {
    setState(() {
      _notes.insert(0, {
        "title": title,
        "content": content,
      });
    });
    _showFloatingToast("Floating Note Added!");
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main Content Area based on tab selection
            Positioned.fill(
              child: IndexedStack(
                index: _currentIndex,
                children: [
                  _buildHUDStudioTab(),
                  _buildSnippetsTab(),
                  _buildTextToolsTab(),
                  _buildFloatingNotesTab(),
                ],
              ),
            ),

            // Live Floating Notification Toast Simulation
            if (_activeFloatingToast.isNotEmpty)
              Positioned(
                top: 15,
                left: 20,
                right: 20,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurpleAccent,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.bolt, color: Colors.amberAccent),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _activeFloatingToast,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white70, size: 18),
                          onPressed: () {
                            setState(() {
                              _activeFloatingToast = "";
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Draggable Floating Overlay Bubble Widget
            if (_overlayActive)
              Positioned(
                left: _bubbleX,
                top: _bubbleY,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      _bubbleX += details.delta.dx;
                      _bubbleY += details.delta.dy;
                      // Clamp within bounds
                      if (_bubbleX < 0) _bubbleX = 0;
                      if (_bubbleX > screenSize.width - 60) _bubbleX = screenSize.width - 60;
                      if (_bubbleY < 0) _bubbleY = 0;
                      if (_bubbleY > screenSize.height - 150) _bubbleY = screenSize.height - 150;
                    });
                  },
                  onTap: () {
                    setState(() {
                      _isBubbleExpanded = !_isBubbleExpanded;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,
                    width: _isBubbleExpanded ? 280 : 56,
                    height: _isBubbleExpanded ? 220 : 56,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.deepPurpleAccent, Colors.teal],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(_isBubbleExpanded ? 20 : 28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(0.4),
                          blurRadius: 16,
                          spreadRadius: 2,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: _isBubbleExpanded
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Row(
                                    children: [
                                      Icon(Icons.widgets, color: Colors.white, size: 18),
                                      SizedBox(width: 8),
                                      Text(
                                        "HUD Drawer",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.close, color: Colors.white, size: 18),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    onPressed: () {
                                      setState(() {
                                        _isBubbleExpanded = false;
                                      });
                                    },
                                  ),
                                ],
                              ),
                              const Divider(color: Colors.white70, height: 12),
                              Expanded(
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "QUICK ACCESS VAULT",
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        children: _snippets.take(3).map((snippet) {
                                          return ActionChip(
                                            backgroundColor: const Color(0xFF0F172A),
                                            avatar: const Icon(Icons.copy, size: 12, color: Colors.tealAccent),
                                            label: Text(
                                              snippet["title"] ?? "",
                                              style: const TextStyle(color: Colors.white, fontSize: 11),
                                            ),
                                            onPressed: () {
                                              _showFloatingToast("Copied: ${snippet["content"]}");
                                              setState(() {
                                                _isBubbleExpanded = false;
                                              });
                                            },
                                          );
                                        }).toList(),
                                      ),
                                      const SizedBox(height: 10),
                                      ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: Colors.black,
                                          minimumSize: const Size(double.infinity, 32),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                        icon: const Icon(Icons.flash_on, size: 14, color: Colors.deepPurple),
                                        label: const Text(
                                          "Trigger Alert HUD",
                                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                                        ),
                                        onPressed: () {
                                          _showFloatingToast("Live Floating Notch Active!");
                                          setState(() {
                                            _isBubbleExpanded = false;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )
                        : const Center(
                            child: Icon(
                              Icons.touch_app,
                              color: Colors.white,
                              size: 26,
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
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'HUD Studio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: 'Snippets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Text Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.note_alt),
            label: 'Notes',
          ),
        ],
      ),
    );
  }

  // TAB 1: HUD Overlay Studio
  Widget _buildHUDStudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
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
                      "DynamicFloating HUD",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      "Always-On Screen Assistant & Smart Overlay",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _overlayActive,
                activeColor: Colors.tealAccent,
                onChanged: (val) {
                  setState(() {
                    _overlayActive = val;
                  });
                  _showFloatingToast(val ? "Floating Bubble Enabled" : "Floating Overlay Hidden");
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Interactive Floating Widget Banner
          Card(
            color: const Color(0xFF1E293B),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.deepPurpleAccent.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.bubble_chart, color: Colors.deepPurpleAccent),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Draggable Bubble Controller",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white),
                            ),
                            Text(
                              "Drag the floating bubble around your screen or tap to open drawer",
                              style: TextStyle(fontSize: 11, color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.tealAccent,
                          foregroundColor: Colors.black,
                        ),
                        icon: const Icon(Icons.notifications_active, size: 16),
                        label: const Text("Test Dynamic Notch Alert", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        onPressed: () {
                          _showFloatingToast("⚡ Dynamic Notch Notification Triggered!");
                        },
                      ),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
                        icon: const Icon(Icons.tune, size: 16),
                        label: const Text("Reset Position", style: TextStyle(fontSize: 12)),
                        onPressed: () {
                          setState(() {
                            _bubbleX = 20;
                            _bubbleY = 120;
                          });
                          _showFloatingToast("Floating Bubble Position Reset!");
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            "Quick Launcher Presets",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          // Quick Presets Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _buildPresetCard(
                title: "1-Tap Clipboard",
                subtitle: "Copy default text snippet",
                icon: Icons.copy,
                color: Colors.indigoAccent,
                onTap: () {
                  if (_snippets.isNotEmpty) {
                    _showFloatingToast("Copied ${_snippets.first["title"]}: ${_snippets.first["content"]}");
                  }
                },
              ),
              _buildPresetCard(
                title: "Eye Health Reminder",
                subtitle: "Floating Micro-Break Prompt",
                icon: Icons.visibility,
                color: Colors.amberAccent,
                onTap: () {
                  _showFloatingToast("👀 Time for a 20-second Eye Rest Break!");
                },
              ),
              _buildPresetCard(
                title: "Clean Clipboard",
                subtitle: "Remove spaces & formatting",
                icon: Icons.auto_awesome,
                color: Colors.tealAccent,
                onTap: () {
                  _showFloatingToast("✨ Clipboard Text Formatted & Cleaned!");
                },
              ),
              _buildPresetCard(
                title: "System HUD Stats",
                subtitle: "RAM: 64% | Battery: 88%",
                icon: Icons.speed,
                color: Colors.deepOrangeAccent,
                onTap: () {
                  _showFloatingToast("📱 RAM Usage: 3.8 GB Free | Battery: 88%");
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPresetCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white70),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: Quick Snippets & Vault
  Widget _buildSnippetsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Clipboard Vault",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle, color: Colors.tealAccent, size: 28),
                onPressed: () => _showAddSnippetDialog(),
              ),
            ],
          ),
          const Text(
            "Tap any snippet to instantly copy to your floating clipboard",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _snippets.length,
            itemBuilder: (context, index) {
              final snippet = _snippets[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.deepPurpleAccent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.copy, color: Colors.tealAccent, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    snippet["title"] ?? "",
                                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.white70,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    snippet["category"] ?? "",
                                    style: const TextStyle(fontSize: 9, color: Colors.tealAccent),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              snippet["content"] ?? "",
                              style: const TextStyle(fontSize: 12, color: Colors.white70),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.tealAccent),
                        onPressed: () {
                          _showFloatingToast("Copied: ${snippet["content"]}");
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.grey, size: 20),
                        onPressed: () {
                          setState(() {
                            _snippets.removeAt(index);
                          });
                          _showFloatingToast("Snippet Removed!");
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
    );
  }

  void _showAddSnippetDialog() {
    final titleController = TextEditingController();
    final categoryController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text("New Floating Snippet", style: TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Title (e.g., Bank Account)",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: categoryController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Category (e.g., Work, Personal)",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Content / Text to Copy",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent, foregroundColor: Colors.black),
            child: const Text("Save Snippet", style: TextStyle(fontWeight: FontWeight.bold)),
            onPressed: () {
              if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
                _addNewSnippet(
                  titleController.text,
                  categoryController.text.isEmpty ? "General" : categoryController.text,
                  contentController.text,
                );
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }

  // TAB 3: Text Power Tools
  Widget _buildTextToolsTab() {
    final textController = TextEditingController();

    return StatefulBuilder(
      builder: (context, setLocalState) {
        final text = textController.text;
        final wordCount = text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;
        final charCount = text.length;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Text Clean & Utility Suite",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const Text(
                "Instant text case conversion, extra space cleaning, and stats",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: textController,
                maxLines: 5,
                style: const TextStyle(color: Colors.white),
                onChanged: (_) => setLocalState(() {}),
                decoration: const InputDecoration(
                  hintText: "Type or paste your text here...",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Words: $wordCount", style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                  Text("Characters: $charCount", style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 16),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setLocalState(() {
                        textController.text = textController.text.toUpperCase();
                      });
                      _showFloatingToast("Converted to UPPERCASE");
                    },
                    child: const Text("UPPERCASE"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setLocalState(() {
                        textController.text = textController.text.toLowerCase();
                      });
                      _showFloatingToast("Converted to lowercase");
                    },
                    child: const Text("lowercase"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setLocalState(() {
                        textController.text = textController.text.replaceAll(RegExp(r'\s+'), ' ').trim();
                      });
                      _showFloatingToast("Extra Spaces Cleaned!");
                    },
                    child: const Text("Strip Spaces"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setLocalState(() {
                        textController.text = textController.text
                            .toLowerCase()
                            .replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '')
                            .replaceAll(RegExp(r'\s+'), '-');
                      });
                      _showFloatingToast("Converted to URL Slug");
                    },
                    child: const Text("Slugify"),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // TAB 4: Floating Quick Notes
  Widget _buildFloatingNotesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Floating Sticky Notes",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle, color: Colors.tealAccent, size: 28),
                onPressed: () => _showAddNoteDialog(),
              ),
            ],
          ),
          const Text(
            "Quick notes pinned for fast access while multi-tasking",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _notes.length,
            itemBuilder: (context, index) {
              final note = _notes[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                color: const Color(0xFF1E293B),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              note["title"] ?? "",
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.tealAccent, fontSize: 15),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.grey, size: 18),
                            onPressed: () {
                              setState(() {
                                _notes.removeAt(index);
                              });
                              _showFloatingToast("Note Deleted!");
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        note["content"] ?? "",
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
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

  void _showAddNoteDialog() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text("New Sticky Note", style: TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Title",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Note details",
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent, foregroundColor: Colors.black),
            child: const Text("Save Note", style: TextStyle(fontWeight: FontWeight.bold)),
            onPressed: () {
              if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
                _addNewNote(titleController.text, contentController.text);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}