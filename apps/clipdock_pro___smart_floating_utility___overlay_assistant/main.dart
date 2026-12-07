import 'package:flutter/material.dart';

void main() {
  runApp(const ClipDockApp());
}

class ClipDockApp extends StatelessWidget {
  const ClipDockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClipDock Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
          surface: const Color(0xFF12181F),
        ),
        scaffoldBackgroundColor: const Color(0xFF0D1117),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class ClipItem {
  final String id;
  String content;
  final String category; // 'link', 'number', 'text'
  bool isPinned;
  final DateTime timestamp;

  ClipItem({
    required this.id,
    required this.content,
    required this.category,
    this.isPinned = false,
    required this.timestamp,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  // Global State for Clipboard Items
  final List<ClipItem> _clips = [
    ClipItem(
      id: '1',
      content: 'https://example.com/product?item=492&utm_source=social&utm_medium=click',
      category: 'link',
      isPinned: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    ClipItem(
      id: '2',
      content: 'Meeting passcode: 884-192-301. Please join on time.',
      category: 'text',
      isPinned: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 24)),
    ),
    ClipItem(
      id: '3',
      content: '+1 (555) 234-5678',
      category: 'number',
      isPinned: true,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
  ];

  // Floating Bubble & Permission Settings
  bool _overlayPermission = true;
  bool _notificationDockActive = true;
  bool _autoCleanLinks = true;
  double _bubbleOpacity = 0.85;
  double _bubbleSize = 54.0;
  Color _bubbleColor = Colors.teal;
  Offset _bubblePosition = const Offset(140, 160);

  // Text Studio Controllers
  final TextEditingController _studioInputController = TextEditingController();
  String _studioOutput = '';
  String _activeFilter = 'All';

  // Quick Calc State
  final TextEditingController _calcInputController = TextEditingController();
  String _calcResult = '0';
  double _billAmount = 45.00;
  double _tipPercentage = 15.0;
  int _splitPeople = 2;

  void _addNewClip(String text) {
    if (text.trim().isEmpty) return;
    String cat = 'text';
    if (text.startsWith('http://') || text.startsWith('https://')) {
      cat = 'link';
    } else if (RegExp(r'^[0-9\+\-\s\(\)]+$').hasMatch(text.trim())) {
      cat = 'number';
    }

    setState(() {
      _clips.insert(
        0,
        ClipItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: text.trim(),
          category: cat,
          timestamp: DateTime.now(),
        ),
      );
    });
  }

  void _cleanTrackingUrl(ClipItem item) {
    Uri? uri = Uri.tryParse(item.content);
    if (uri != null && uri.hasQuery) {
      String clean = '${uri.scheme}://${uri.host}${uri.path}';
      setState(() {
        item.content = clean;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tracking parameters stripped successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.widgets, color: Colors.teal),
            SizedBox(width: 8),
            Text(
              'ClipDock Pro',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF161B22),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              _notificationDockActive ? Icons.notifications_active : Icons.notifications_off,
              color: _notificationDockActive ? Colors.teal : Colors.grey,
            ),
            tooltip: 'Toggle Active Bar',
            onPressed: () {
              setState(() {
                _notificationDockActive = !_notificationDockActive;
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildClipQueueTab(),
            _buildOverlayDockTab(),
            _buildTextStudioTab(),
            _buildQuickCalcTab(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: const Color(0xFF161B22),
        indicatorColor: Colors.teal.withOpacity(0.3),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.layers),
            selectedIcon: Icon(Icons.layers, color: Colors.teal),
            label: 'Clip Stack',
          ),
          NavigationDestination(
            icon: Icon(Icons.phone_android),
            selectedIcon: Icon(Icons.phone_android, color: Colors.teal),
            label: 'Overlay Dock',
          ),
          NavigationDestination(
            icon: Icon(Icons.text_fields),
            selectedIcon: Icon(Icons.text_fields, color: Colors.teal),
            label: 'Text Studio',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate),
            selectedIcon: Icon(Icons.calculate, color: Colors.teal),
            label: 'Micro Calc',
          ),
        ],
      ),
    );
  }

  // ================= TAB 1: CLIP STACK =================
  Widget _buildClipQueueTab() {
    final TextEditingController newClipController = TextEditingController();
    
    List<ClipItem> filtered = _clips.where((item) {
      if (_activeFilter == 'Links') return item.category == 'link';
      if (_activeFilter == 'Numbers') return item.category == 'number';
      if (_activeFilter == 'Pinned') return item.isPinned;
      return true;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Active Persistent Banner Simulation
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.bolt, color: Colors.teal),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Floating Smart Dock Active',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white),
                        softWrap: true,
                      ),
                      Text(
                        '${_clips.length} snippets loaded into quick memory deck',
                        style: const TextStyle(fontSize: 11, color: Colors.white70),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
                Chip(
                  label: const Text('LIVE', style: TextStyle(fontSize: 10, color: Colors.white)),
                  backgroundColor: Colors.teal,
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Add New Clip Box
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: newClipController,
                  decoration: const InputDecoration(
                    hintText: 'Type or paste quick snippet...',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
                onPressed: () {
                  _addNewClip(newClipController.text);
                  newClipController.clear();
                },
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Filter Badges Wrap
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['All', 'Pinned', 'Links', 'Numbers'].map((filter) {
              final isSel = _activeFilter == filter;
              return ChoiceChip(
                label: Text(filter),
                selected: isSel,
                selectedColor: Colors.teal,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _activeFilter = filter;
                    });
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Clip Cards Stack
          if (filtered.isEmpty)
            Container(
              padding: const EdgeInsets.all(32),
              alignment: Alignment.center,
              child: Column(
                children: const [
                  Icon(Icons.layers_clear, size: 48, color: Colors.grey),
                  SizedBox(height: 8),
                  Text(
                    'No clip items found in this filter',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                IconData catIcon = Icons.text_snippet;
                if (item.category == 'link') catIcon = Icons.link;
                if (item.category == 'number') catIcon = Icons.phone;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  color: const Color(0xFF1C232D),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: item.isPinned ? Colors.teal : Colors.transparent,
                      width: 1,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(catIcon, size: 18, color: Colors.teal),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                item.category.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                item.isPinned ? Icons.star : Icons.star_border,
                                color: item.isPinned ? Colors.amber : Colors.grey,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() {
                                  item.isPinned = !item.isPinned;
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                              onPressed: () {
                                setState(() {
                                  _clips.removeWhere((c) => c.id == item.id);
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        SelectableText(
                          item.content,
                          style: const TextStyle(fontSize: 14, color: Colors.white),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          alignment: WrapAlignment.end,
                          children: [
                            if (item.category == 'link' && item.content.contains('?'))
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.teal,
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                ),
                                icon: const Icon(Icons.cleaning_services, size: 14),
                                label: const Text('Strip Trackers', style: TextStyle(fontSize: 11)),
                                onPressed: () => _cleanTrackingUrl(item),
                              ),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2D3748),
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              ),
                              icon: const Icon(Icons.content_copy, size: 14, color: Colors.white),
                              label: const Text('Quick Copy', style: TextStyle(fontSize: 11, color: Colors.white)),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Copied snippet to OS Clipboard: "${item.content}"'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                            ),
                          ],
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

  // ================= TAB 2: OVERLAY DOCK MANAGER =================
  Widget _buildOverlayDockTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating System Bubble Sandbox',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Customize your persistent overlay dynamic bubble that stays on screen across all mobile apps.',
            style: TextStyle(fontSize: 12, color: Colors.white70),
            softWrap: true,
          ),
          const SizedBox(height: 16),

          // Interactive Simulation Phone Canvas
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF070A0E),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.withOpacity(0.3)),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 12,
                  left: 16,
                  right: 16,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('10:42 AM', style: TextStyle(fontSize: 10, color: Colors.grey)),
                      Text('SIMULATED SYSTEM SCREEN', style: TextStyle(fontSize: 10, color: Colors.grey)),
                      Icon(Icons.battery_full, size: 14, color: Colors.grey),
                    ],
                  ),
                ),
                const Center(
                  child: Text(
                    'Drag the floating dock bubble around inside this sandbox',
                    style: TextStyle(fontSize: 11, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ),

                // Draggable Bubble Simulation
                Positioned(
                  left: _bubblePosition.dx,
                  top: _bubblePosition.dy,
                  child: GestureDetectingWidget(
                    onPanUpdate: (details) {
                      setState(() {
                        double newX = _bubblePosition.dx + details.delta.dx;
                        double newY = _bubblePosition.dy + details.delta.dy;
                        newX = newX.clamp(10.0, 260.0);
                        newY = newY.clamp(20.0, 160.0);
                        _bubblePosition = Offset(newX, newY);
                      });
                    },
                    child: Opacity(
                      opacity: _bubbleOpacity,
                      child: Container(
                        width: _bubbleSize,
                        height: _bubbleSize,
                        decoration: BoxDecoration(
                          color: _bubbleColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: _bubbleColor.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 2,
                            )
                          ],
                        ),
                        child: const Icon(Icons.layers, color: Colors.white, size: 24),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // System Permissions & Toggles Card
          Card(
            color: const Color(0xFF1C232D),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'System Permissions & Integrations',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const Divider(color: Colors.white70),
                  SwitchListTile(
                    title: const Text('Display Over Other Apps', style: TextStyle(fontSize: 13)),
                    subtitle: const Text('Allows overlay bubble to float on launcher and third-party apps', style: TextStyle(fontSize: 11)),
                    value: _overlayPermission,
                    activeColor: Colors.teal,
                    onChanged: (val) {
                      setState(() {
                        _overlayPermission = val;
                      });
                    },
                  ),
                  SwitchListTile(
                    title: const Text('Persistent Notification Dock', style: TextStyle(fontSize: 13)),
                    subtitle: const Text('Keep instant copy-paste dock in notification shade', style: TextStyle(fontSize: 11)),
                    value: _notificationDockActive,
                    activeColor: Colors.teal,
                    onChanged: (val) {
                      setState(() {
                        _notificationDockActive = val;
                      });
                    },
                  ),
                  SwitchListTile(
                    title: const Text('Auto-Sanitize Link Trackers', style: TextStyle(fontSize: 13)),
                    subtitle: const Text('Strip utm tags automatically when copied', style: TextStyle(fontSize: 11)),
                    value: _autoCleanLinks,
                    activeColor: Colors.teal,
                    onChanged: (val) {
                      setState(() {
                        _autoCleanLinks = val;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Customization Controls Card
          Card(
            color: const Color(0xFF1C232D),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bubble Styling & Sensitivity',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Text('Opacity:', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _bubbleOpacity,
                          min: 0.3,
                          max: 1.0,
                          activeColor: Colors.teal,
                          onChanged: (val) {
                            setState(() {
                              _bubbleOpacity = val;
                            });
                          },
                        ),
                      ),
                      Text('${(_bubbleOpacity * 100).toInt()}%', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text('Size:     ', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _bubbleSize,
                          min: 40.0,
                          max: 70.0,
                          activeColor: Colors.teal,
                          onChanged: (val) {
                            setState(() {
                              _bubbleSize = val;
                            });
                          },
                        ),
                      ),
                      Text('${_bubbleSize.toInt()}px', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('Bubble Theme Color:', style: TextStyle(fontSize: 12)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    children: [
                      Colors.teal,
                      Colors.indigo,
                      Colors.purple,
                      Colors.amber,
                      Colors.deepOrange,
                      Colors.blue,
                    ].map((col) {
                      final isSelected = _bubbleColor == col;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _bubbleColor = col;
                          });
                        },
                        child: CircleAvatar(
                          radius: 16,
                          backgroundColor: col,
                          child: isSelected
                              ? const Icon(Icons.check, size: 16, color: Colors.white)
                              : null,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= TAB 3: TEXT STUDIO =================
  Widget _buildTextStudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Text Sanitizer & Transformer',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Transform raw text, clean up messy URLs, extract phone numbers, or remove blank lines instantly.',
            style: TextStyle(fontSize: 12, color: Colors.white70),
            softWrap: true,
          ),
          const SizedBox(height: 16),

          TextField(
            controller: _studioInputController,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Paste messy raw text, URLs with tracking tags, or paragraphs here...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          // Action Buttons Wrap
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2D3748)),
                icon: const Icon(Icons.cleaning_services, size: 16, color: Colors.teal),
                label: const Text('Strip URL Parameters', style: TextStyle(color: Colors.white, fontSize: 12)),
                onPressed: () {
                  String text = _studioInputController.text;
                  int qIndex = text.indexOf('?');
                  if (qIndex != -1) {
                    setState(() {
                      _studioOutput = text.substring(0, qIndex);
                    });
                  } else {
                    setState(() {
                      _studioOutput = text;
                    });
                  }
                },
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2D3748)),
                icon: const Icon(Icons.format_line_spacing, size: 16, color: Colors.teal),
                label: const Text('Remove Line Breaks', style: TextStyle(color: Colors.white, fontSize: 12)),
                onPressed: () {
                  setState(() {
                    _studioOutput = _studioInputController.text.replaceAll('\n', ' ').replaceAll(RegExp(r'\s+'), ' ');
                  });
                },
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2D3748)),
                icon: const Icon(Icons.text_fields, size: 16, color: Colors.teal),
                label: const Text('UPPERCASE', style: TextStyle(color: Colors.white, fontSize: 12)),
                onPressed: () {
                  setState(() {
                    _studioOutput = _studioInputController.text.toUpperCase();
                  });
                },
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2D3748)),
                icon: const Icon(Icons.link, size: 16, color: Colors.teal),
                label: const Text('Slugify (hyphenate)', style: TextStyle(color: Colors.white, fontSize: 12)),
                onPressed: () {
                  setState(() {
                    _studioOutput = _studioInputController.text
                        .toLowerCase()
                        .trim()
                        .replaceAll(RegExp(r'[^a-z0-9\s]'), '')
                        .replaceAll(RegExp(r'\s+'), '-');
                  });
                },
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2D3748)),
                icon: const Icon(Icons.numbers, size: 16, color: Colors.teal),
                label: const Text('Extract Numbers', style: TextStyle(color: Colors.white, fontSize: 12)),
                onPressed: () {
                  Iterable<Match> matches = RegExp(r'\d+').allMatches(_studioInputController.text);
                  List<String> nums = matches.map((m) => m.group(0)!).toList();
                  setState(() {
                    _studioOutput = nums.join(', ');
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Output Box
          const Text(
            'Transformed Result:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF161B22),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.teal.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  _studioOutput.isEmpty ? 'Your sanitized output will appear here...' : _studioOutput,
                  style: TextStyle(
                    fontSize: 13,
                    color: _studioOutput.isEmpty ? Colors.grey : Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                if (_studioOutput.isNotEmpty)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                        icon: const Icon(Icons.add, size: 14, color: Colors.white),
                        label: const Text('Save to Clip Stack', style: TextStyle(fontSize: 11, color: Colors.white)),
                        onPressed: () {
                          _addNewClip(_studioOutput);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Saved transformed result to Clip Stack!')),
                          );
                        },
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Quick Character & Stats Counter
          Card(
            color: const Color(0xFF1C232D),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatColumn('Characters', '${_studioInputController.text.length}'),
                  _buildStatColumn('Words', '${_studioInputController.text.trim().isEmpty ? 0 : _studioInputController.text.trim().split(RegExp(r'\s+')).length}'),
                  _buildStatColumn('Lines', '${_studioInputController.text.isEmpty ? 0 : _studioInputController.text.split('\n').length}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.white70)),
      ],
    );
  }

  // ================= TAB 4: QUICK CALC & UTILITY DECK =================
  Widget _buildQuickCalcTab() {
    double totalBillWithTip = _billAmount + (_billAmount * (_tipPercentage / 100.0));
    double perPerson = totalBillWithTip / (_splitPeople > 0 ? _splitPeople : 1);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Micro Utility Deck',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Run instant calculations without switching out of your context.',
            style: TextStyle(fontSize: 12, color: Colors.white70),
            softWrap: true,
          ),
          const SizedBox(height: 16),

          // Quick Bill & Tip Splitter
          Card(
            color: const Color(0xFF1C232D),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.monetization_on, color: Colors.teal, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Quick Bill Splitter & Tip Calculator',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Text('Bill Total: \$', style: TextStyle(fontSize: 13)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          ),
                          onChanged: (val) {
                            setState(() {
                              _billAmount = double.tryParse(val) ?? 0.0;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text('Tip (${_tipPercentage.toInt()}%):', style: const TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _tipPercentage,
                          min: 0,
                          max: 30,
                          divisions: 6,
                          activeColor: Colors.teal,
                          onChanged: (val) {
                            setState(() {
                              _tipPercentage = val;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Split among: ${_splitPeople} people', style: const TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _splitPeople.toDouble(),
                          min: 1,
                          max: 10,
                          divisions: 9,
                          activeColor: Colors.teal,
                          onChanged: (val) {
                            setState(() {
                              _splitPeople = val.toInt();
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white70),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Total with Tip', style: TextStyle(fontSize: 11, color: Colors.white70)),
                          Text(
                            '\$${totalBillWithTip.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('Each Person Pays', style: TextStyle(fontSize: 11, color: Colors.teal)),
                          Text(
                            '\$${perPerson.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Instant Formula Sandbox
          Card(
            color: const Color(0xFF1C232D),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.calculate, color: Colors.teal, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Instant Expression Evaluator',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _calcInputController,
                          decoration: const InputDecoration(
                            hintText: 'e.g. 150 + 45 * 2',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                        onPressed: () {
                          // Safe basic calculation parsing
                          String exp = _calcInputController.text.replaceAll(' ', '');
                          try {
                            // Simple parser demo logic
                            double res = 0.0;
                            if (exp.contains('+')) {
                              var parts = exp.split('+');
                              res = (double.tryParse(parts[0]) ?? 0) + (double.tryParse(parts[1]) ?? 0);
                            } else if (exp.contains('-')) {
                              var parts = exp.split('-');
                              res = (double.tryParse(parts[0]) ?? 0) - (double.tryParse(parts[1]) ?? 0);
                            } else if (exp.contains('*')) {
                              var parts = exp.split('*');
                              res = (double.tryParse(parts[0]) ?? 0) * (double.tryParse(parts[1]) ?? 0);
                            } else {
                              res = double.tryParse(exp) ?? 0.0;
                            }
                            setState(() {
                              _calcResult = res.toStringAsFixed(2);
                            });
                          } catch (e) {
                            setState(() {
                              _calcResult = 'Error';
                            });
                          }
                        },
                        child: const Text('Eval', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Calculated Result:', style: TextStyle(fontSize: 12, color: Colors.white70)),
                      Text(
                        _calcResult,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Gesture Detector wrapper to avoid gesture conflicts inside stack
class GestureDetectingWidget extends StatelessWidget {
  final Widget child;
  final GestureDragUpdateCallback onPanUpdate;

  const GestureDetectingWidget({
    super.key,
    required this.child,
    required this.onPanUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: onPanUpdate,
      child: child,
    );
  }
}