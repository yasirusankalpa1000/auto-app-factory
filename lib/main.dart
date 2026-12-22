import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const OverlayXApp());
}

class OverlayXApp extends StatelessWidget {
  const OverlayXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OverlayX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        primaryColor: Colors.cyan,
        colorScheme: const ColorScheme.dark(
          primary: Colors.cyan,
          secondary: Colors.amber,
          surface: Color(0xFF1E293B),
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF1E293B),
          elevation: 4,
          margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        ),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class ClipboardItem {
  final String id;
  final String content;
  final String category; // 'Code', 'Link', 'Text', 'Contact'
  final DateTime timestamp;
  bool isPinned;

  ClipboardItem({
    required this.id,
    required this.content,
    required this.category,
    required this.timestamp,
    this.isPinned = false,
  });
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;
  bool _isOverlayEnabled = true;
  Color _bubbleColor = Colors.cyan;
  double _bubbleSize = 56.0;
  double _bubbleOpacity = 0.9;

  // Permissions state
  bool _permDisplayOver = true;
  bool _permNotification = true;
  bool _permAccessibility = false;
  bool _permBatteryExempt = true;

  // Floating Sandbox Bubble Position
  Offset _bubblePosition = const Offset(150, 220);
  bool _isMenuExpanded = false;
  String _activeToastMessage = '';

  // Smart Clipboard Items
  final List<ClipboardItem> _clipboardVault = [
    ClipboardItem(
      id: '1',
      content: 'Your OTP verification code is 849201.',
      category: 'Code',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isPinned: true,
    ),
    ClipboardItem(
      id: '2',
      content: 'https://example.com/product?item=99283&utm_source=social&utm_medium=click',
      category: 'Link',
      timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
    ),
    ClipboardItem(
      id: '3',
      content: 'alex.dev@service.org',
      category: 'Contact',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
  ];

  // System statistics animation stream simulation
  late Timer _statsTimer;
  double _ramUsage = 64.2;
  double _cpuLoad = 38.5;
  int _netSpeed = 420;

  @override
  void initState() {
    super.initState();
    _statsTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted) {
        setState(() {
          _ramUsage = 60.0 + (timer.tick % 15) * 0.8;
          _cpuLoad = 25.0 + (timer.tick % 25) * 1.5;
          _netSpeed = 250 + (timer.tick % 30) * 18;
        });
      }
    });
  }

  @override
  void dispose() {
    _statsTimer.cancel();
    super.dispose();
  }

  void _showFloatingToast(String msg) {
    setState(() {
      _activeToastMessage = msg;
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _activeToastMessage = '';
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildSandboxTab(),
      _buildClipboardTab(),
      _buildMicroToolsTab(),
      _buildSystemMonitorTab(),
      _buildCustomizerTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.cyan.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.layers, color: Colors.cyan, size: 22),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'OverlayX Dock',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Text(
                  _isOverlayEnabled ? 'ACTIVE' : 'OFF',
                  style: TextStyle(
                    color: _isOverlayEnabled ? Colors.greenAccent : Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                Switch(
                  value: _isOverlayEnabled,
                  activeColor: Colors.cyan,
                  onChanged: (val) {
                    setState(() {
                      _isOverlayEnabled = val;
                    });
                    _showFloatingToast(
                      val ? 'Overlay Service Started' : 'Overlay Service Paused',
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            pages[_currentIndex],
            if (_activeToastMessage.isNotEmpty)
              Positioned(
                top: 12,
                left: 20,
                right: 20,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.cyan.shade900,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.notifications_active, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            _activeToastMessage,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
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
        onTap: (idx) => setState(() => _currentIndex = idx),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.cyan,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.widgets), label: 'Sandbox'),
          BottomNavigationBarItem(icon: Icon(Icons.content_copy), label: 'Clipboard'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Micro Tools'),
          BottomNavigationBarItem(icon: Icon(Icons.speed), label: 'Monitor'),
          BottomNavigationBarItem(icon: Icon(Icons.tune), label: 'Studio'),
        ],
      ),
    );
  }

  // TAB 1: INTERACTIVE OVERLAY SANDBOX
  Widget _buildSandboxTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: const Color(0xFF1E293B),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.touch_app, color: Colors.amber, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Interactive Bubble Sandbox',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Drag the floating bubble around the canvas below. Tap it to test the expanded radial quick-action menu!',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: 380,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF0B132B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.cyan.withOpacity(0.3)),
              ),
              child: Stack(
                children: [
                  const Positioned(
                    top: 12,
                    left: 14,
                    child: Text(
                      'SIMULATED PHONE SCREEN OVERLAY AREA',
                      style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.phonelink_setup, color: Colors.white70, size: 64),
                        SizedBox(height: 8),
                        Text('Your active apps (Browser, Social, Games) stay running here', style: TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                  // Draggable & Interactive Floating Bubble
                  if (_isOverlayEnabled)
                    Positioned(
                      left: _bubblePosition.dx,
                      top: _bubblePosition.dy,
                      child: GestureDetector(
                        onPanUpdate: (details) {
                          setState(() {
                            double newX = _bubblePosition.dx + details.delta.dx;
                            double newY = _bubblePosition.dy + details.delta.dy;
                            newX = newX.clamp(10.0, 280.0);
                            newY = newY.clamp(20.0, 300.0);
                            _bubblePosition = Offset(newX, newY);
                          });
                        },
                        onTap: () {
                          setState(() {
                            _isMenuExpanded = !_isMenuExpanded;
                          });
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_isMenuExpanded)
                              Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: _bubbleColor),
                                  boxShadow: [
                                    BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 10),
                                  ],
                                ),
                                child: Wrap(
                                  spacing: 8,
                                  crossAxisAlignment: WrapCrossAxisAlignment.center,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.content_paste, color: Colors.cyan, size: 20),
                                      onPressed: () => _showFloatingToast('Smart Clipboard Opened'),
                                      tooltip: 'Quick Paste',
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.calculate_outlined, color: Colors.amber, size: 20),
                                      onPressed: () => _showFloatingToast('Floating Calculator Launched'),
                                      tooltip: 'Quick Calc',
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.note_alt_outlined, color: Colors.greenAccent, size: 20),
                                      onPressed: () => _showFloatingToast('Sticky Note Pad Ready'),
                                      tooltip: 'Quick Note',
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.center_focus_strong, color: Colors.purpleAccent, size: 20),
                                      onPressed: () => _showFloatingToast('Screen Color Reader Triggered'),
                                      tooltip: 'Color Picker',
                                    ),
                                  ],
                                ),
                              ),
                            Opacity(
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
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  _isMenuExpanded ? Icons.close : Icons.bolt,
                                  color: Colors.black,
                                  size: _bubbleSize * 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('Quick Trigger Shortcuts', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  avatar: const Icon(Icons.cleaning_services, size: 16, color: Colors.cyan),
                  label: const Text('Clean Clipboard URL'),
                  onPressed: () => _showFloatingToast('Cleaned link copied to buffer!'),
                ),
                ActionChip(
                  avatar: const Icon(Icons.pin_drop, size: 16, color: Colors.amber),
                  label: const Text('Pin Last Code'),
                  onPressed: () => _showFloatingToast('Pinned code 849201 to floating bar!'),
                ),
                ActionChip(
                  avatar: const Icon(Icons.transform, size: 16, color: Colors.greenAccent),
                  label: const Text('Convert Text Case'),
                  onPressed: () => _showFloatingToast('Text transformed to UPPERCASE!'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // TAB 2: SMART CLIPBOARD VAULT
  Widget _buildClipboardTab() {
    final TextEditingController newClipController = TextEditingController();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: newClipController,
                  decoration: const InputDecoration(
                    hintText: 'Save new text or link snippet...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                onPressed: () {
                  if (newClipController.text.trim().isNotEmpty) {
                    setState(() {
                      _clipboardVault.insert(
                        0,
                        ClipboardItem(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          content: newClipController.text.trim(),
                          category: newClipController.text.contains('http') ? 'Link' : 'Text',
                          timestamp: DateTime.now(),
                        ),
                      );
                    });
                    newClipController.clear();
                    _showFloatingToast('Saved to Smart Clipboard Vault!');
                  }
                },
                child: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _clipboardVault.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              final item = _clipboardVault[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: item.category == 'Code'
                        ? Colors.amber.withOpacity(0.2)
                        : item.category == 'Link'
                            ? Colors.cyan.withOpacity(0.2)
                            : Colors.purple.withOpacity(0.2),
                    child: Icon(
                      item.category == 'Code'
                          ? Icons.lock_clock
                          : item.category == 'Link'
                              ? Icons.link
                              : Icons.notes,
                      color: item.category == 'Code'
                          ? Colors.amber
                          : item.category == 'Link'
                              ? Colors.cyan
                              : Colors.purpleAccent,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    item.content,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white70,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            item.category,
                            style: const TextStyle(fontSize: 10, color: Colors.white70),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${item.timestamp.hour}:${item.timestamp.minute.toString().padLeft(2, '0')}',
                          style: const TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(
                          item.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                          color: item.isPinned ? Colors.amber : Colors.grey,
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            item.isPinned = !item.isPinned;
                          });
                          _showFloatingToast(
                            item.isPinned ? 'Pinned to floating overlay bar!' : 'Unpinned snippet',
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, color: Colors.cyan, size: 20),
                        onPressed: () {
                          _showFloatingToast('Copied to system clipboard!');
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // TAB 3: MICRO TOOLS OVERLAY HUB
  Widget _buildMicroToolsTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Floating Micro Utilities', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            // Floating Mini Calculator Widget Simulation
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Row(
                          children: [
                            Icon(Icons.calculate, color: Colors.amber),
                            SizedBox(width: 8),
                            Text('Quick Floating Calculator', style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Chip(
                          label: Text('Tip & Tax Ready', style: TextStyle(fontSize: 10)),
                          backgroundColor: Colors.amberAccent,
                          labelStyle: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '\$ 145.50 + 15% Tip = \$ 167.32',
                        style: TextStyle(fontSize: 16, fontFamily: 'monospace', color: Colors.greenAccent),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(onPressed: () {}, child: const Text('+ 10% Tip')),
                        OutlinedButton(onPressed: () {}, child: const Text('+ 15% Tip')),
                        OutlinedButton(onPressed: () {}, child: const Text('Split ÷ 2')),
                        OutlinedButton(onPressed: () {}, child: const Text('Split ÷ 3')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Sticky Note Pad Widget
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.sticky_note_2, color: Colors.greenAccent),
                        SizedBox(width: 8),
                        Text('Floating Scratchpad & Verification Pin', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const TextField(
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Type temporary notes, address, or codes here...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: () => _showFloatingToast('Sticky Note docked on phone screen!'),
                          icon: const Icon(Icons.open_in_new, size: 16, color: Colors.cyan),
                          label: const Text('Pop Out to Screen Overlay', style: TextStyle(color: Colors.cyan)),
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

  // TAB 4: REAL-TIME SYSTEM MONITOR & PERMISSIONS
  Widget _buildSystemMonitorTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Real-Time System Overlay Diagnostics', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: const Color(0xFF1E293B),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        children: [
                          const Icon(Icons.memory, color: Colors.cyan, size: 30),
                          const SizedBox(height: 6),
                          const Text('RAM Usage', style: TextStyle(fontSize: 12, color: Colors.white70)),
                          const SizedBox(height: 4),
                          Text('${_ramUsage.toStringAsFixed(1)}%', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.cyan)),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(value: _ramUsage / 100, color: Colors.cyan, backgroundColor: Colors.white70),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Card(
                    color: const Color(0xFF1E293B),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        children: [
                          const Icon(Icons.speed, color: Colors.amber, size: 30),
                          const SizedBox(height: 6),
                          const Text('CPU Load', style: TextStyle(fontSize: 12, color: Colors.white70)),
                          const SizedBox(height: 4),
                          Text('${_cpuLoad.toStringAsFixed(1)}%', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.amber)),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(value: _cpuLoad / 100, color: Colors.amber, backgroundColor: Colors.white70),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.network_check, color: Colors.greenAccent),
                title: const Text('Live Network Pulse'),
                subtitle: Text('Download: $_netSpeed KB/s'),
                trailing: const Icon(Icons.graphic_eq, color: Colors.greenAccent),
              ),
            ),
            const SizedBox(height: 16),
            const Text('System Permission Setup', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            SwitchListTile(
              value: _permDisplayOver,
              activeColor: Colors.cyan,
              title: const Text('Display Over Other Apps'),
              subtitle: const Text('Allows floating bubble overlay above games and apps'),
              onChanged: (val) => setState(() => _permDisplayOver = val),
            ),
            SwitchListTile(
              value: _permNotification,
              activeColor: Colors.cyan,
              title: const Text('Notification Listener'),
              subtitle: const Text('Automatically detects incoming OTPs & tracking codes'),
              onChanged: (val) => setState(() => _permNotification = val),
            ),
            SwitchListTile(
              value: _permAccessibility,
              activeColor: Colors.cyan,
              title: const Text('Smart Context Assistant'),
              subtitle: const Text('Enables automatic text link cleaning and quick actions'),
              onChanged: (val) => setState(() => _permAccessibility = val),
            ),
            SwitchListTile(
              value: _permBatteryExempt,
              activeColor: Colors.cyan,
              title: const Text('Ignore Battery Optimization'),
              subtitle: const Text('Keeps overlay active continuously without app killing'),
              onChanged: (val) => setState(() => _permBatteryExempt = val),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 5: BUBBLE CUSTOMIZER STUDIO
  Widget _buildCustomizerTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Floating Bubble Studio', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text('Live Preview', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 12),
                    Opacity(
                      opacity: _bubbleOpacity,
                      child: Container(
                        width: _bubbleSize,
                        height: _bubbleSize,
                        decoration: BoxDecoration(
                          color: _bubbleColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: _bubbleColor.withOpacity(0.6),
                              blurRadius: 16,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: Icon(Icons.bolt, color: Colors.black, size: _bubbleSize * 0.5),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Glow Color Theme', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 12,
                      children: [
                        _buildColorOption(Colors.cyan),
                        _buildColorOption(Colors.amber),
                        _buildColorOption(Colors.greenAccent),
                        _buildColorOption(Colors.purpleAccent),
                        _buildColorOption(Colors.redAccent),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bubble Size: ${_bubbleSize.toInt()} px', style: const TextStyle(fontWeight: FontWeight.bold)),
                    Slider(
                      value: _bubbleSize,
                      min: 40.0,
                      max: 76.0,
                      activeColor: _bubbleColor,
                      onChanged: (val) => setState(() => _bubbleSize = val),
                    ),
                    const SizedBox(height: 10),
                    Text('Bubble Opacity: ${(_bubbleOpacity * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold)),
                    Slider(
                      value: _bubbleOpacity,
                      min: 0.3,
                      max: 1.0,
                      activeColor: _bubbleColor,
                      onChanged: (val) => setState(() => _bubbleOpacity = val),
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

  Widget _buildColorOption(Color color) {
    final bool isSelected = _bubbleColor == color;
    return GestureDetector(
      onTap: () => setState(() => _bubbleColor = color),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
          boxShadow: isSelected
              ? [BoxShadow(color: color.withOpacity(0.8), blurRadius: 8)]
              : null,
        ),
        child: isSelected ? const Icon(Icons.check, color: Colors.black, size: 20) : null,
      ),
    );
  }
}