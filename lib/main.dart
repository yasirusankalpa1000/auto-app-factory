import 'package:flutter/material.dart';

void main() {
  runApp(const FloatingHudApp());
}

class FloatingHudApp extends StatelessWidget {
  const FloatingHudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Floating HUD Studio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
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

  // Active HUD configuration states
  bool _hudOverlayActive = true;
  double _hudOpacity = 0.85;
  Color _hudColor = Colors.indigo;
  double _hudX = 20.0;
  double _hudY = 120.0;
  String _activeHudType = 'Battery & Health';

  // Floating Notifications List
  final List<Map<String, String>> _notifications = [
    {
      'title': 'System Priority Alert',
      'body': 'RAM Usage spiked to 78%. Tap floating overlay to optimize.',
      'time': '2m ago',
      'category': 'System'
    },
    {
      'title': 'Clipboard Auto-Saved',
      'body': 'Copied: "https://flutter.dev/docs" saved to Quick Stash.',
      'time': '10m ago',
      'category': 'Stash'
    },
    {
      'title': 'App Engagement Insight',
      'body': 'You saved 18 app switches today using Floating HUD!',
      'time': '1h ago',
      'category': 'Insights'
    },
  ];

  // Clipboard Stash Items
  final List<String> _stashItems = [
    'Quick Email: user@example.com',
    'Project ID: #HUD-88492-X',
    'Flutter Docs Link: https://flutter.dev',
  ];

  final TextEditingController _stashInputController = TextEditingController();

  // Permission simulation flags
  bool _overlayPermission = true;
  bool _notificationPermission = true;
  bool _batteryOptPermission = false;

  // Banner dynamic notification state
  String? _activeBannerTitle;
  String? _activeBannerBody;

  void _triggerSimulatedBanner(String title, String body) {
    setState(() {
      _activeBannerTitle = title;
      _activeBannerBody = body;
    });
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _activeBannerTitle = null;
          _activeBannerBody = null;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Floating HUD & Studio'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_hudOverlayActive ? Icons.visibility : Icons.visibility_off),
            tooltip: 'Toggle Overlay Preview',
            onPressed: () {
              setState(() {
                _hudOverlayActive = !_hudOverlayActive;
              });
              _triggerSimulatedBanner(
                'HUD Overlay Toggled',
                _hudOverlayActive ? 'Floating HUD is now active on screen.' : 'Floating HUD hidden.',
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.info),
            onPressed: _showInfoDialog,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main tab content
          SafeArea(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                _buildStudioTab(),
                _buildNotificationTriageTab(),
                _buildClipboardStashTab(),
                _buildPermissionsAndInsightsTab(),
              ],
            ),
          ),

          // SIMULATED FLOATING HUD OVERLAY (Draggable Widget)
          if (_hudOverlayActive)
            Positioned(
              left: _hudX,
              top: _hudY,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _hudX += details.delta.dx;
                    _hudY += details.delta.dy;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: _hudColor.withOpacity(_hudOpacity),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.drag_indicator, size: 18, color: Colors.white70),
                      const SizedBox(width: 6),
                      Icon(_getHudIcon(), size: 20, color: Colors.white),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          _getHudText(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () {
                          _triggerSimulatedBanner(
                            'Quick HUD Action',
                            'Executed action from floating bubble: $_activeHudType',
                          );
                        },
                        child: const CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.white70,
                          child: Icon(Icons.play_arrow, size: 14, color: Colors.white),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),

          // SIMULATED HEADS-UP NOTIFICATION BANNER
          if (_activeBannerTitle != null)
            Positioned(
              top: 10,
              left: 16,
              right: 16,
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(16),
                color: Colors.indigo,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white70),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.notifications_active, color: Colors.amber, size: 28),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _activeBannerTitle!,
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _activeBannerBody!,
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white70, size: 20),
                        onPressed: () {
                          setState(() {
                            _activeBannerTitle = null;
                            _activeBannerBody = null;
                          });
                        },
                      )
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (idx) => setState(() => _currentIndex = idx),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'HUD Studio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: 'Stash Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'Insights & Perms',
          ),
        ],
      ),
    );
  }

  IconData _getHudIcon() {
    switch (_activeHudType) {
      case 'Battery & Health':
        return Icons.battery_charging_full;
      case 'Clipboard Stash':
        return Icons.content_copy;
      case 'App Switch Counter':
        return Icons.widgets;
      case 'Quick Note':
        return Icons.edit;
      default:
        return Icons.speed;
    }
  }

  String _getHudText() {
    switch (_activeHudType) {
      case 'Battery & Health':
        return 'BAT: 84% | RAM: 3.2GB';
      case 'Clipboard Stash':
        return 'Stash: ${_stashItems.length} items';
      case 'App Switch Counter':
        return 'Saved: 24 Switches';
      case 'Quick Note':
        return 'Tap to take note...';
      default:
        return 'HUD Active';
    }
  }

  // TAB 1: Studio Tab
  Widget _buildStudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.indigo.withOpacity(0.2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Icon(Icons.touch_app, size: 40, color: Colors.indigoAccent),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Interactive Floating Overlay',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Drag the floating bubble around your screen! Customize its function, opacity, and theme below.',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                          softWrap: true,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Select Active Floating Widget Type',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              'Battery & Health',
              'Clipboard Stash',
              'App Switch Counter',
              'Quick Note'
            ].map((type) {
              final isSelected = _activeHudType == type;
              return ChoiceChip(
                label: Text(type),
                selected: isSelected,
                selectedColor: Colors.indigo,
                onSelected: (val) {
                  if (val) {
                    setState(() {
                      _activeHudType = type;
                    });
                    _triggerSimulatedBanner('HUD Widget Switch', 'Selected floating widget: $type');
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          const Text(
            'HUD Theme & Opacity',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Opacity:'),
              Expanded(
                child: Slider(
                  value: _hudOpacity,
                  min: 0.3,
                  max: 1.0,
                  divisions: 7,
                  label: '${(_hudOpacity * 100).round()}%',
                  onChanged: (val) {
                    setState(() {
                      _hudOpacity = val;
                    });
                  },
                ),
              ),
              Text('${(_hudOpacity * 100).round()}%'),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Bubble Color Theme:'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            children: [
              Colors.indigo,
              Colors.teal,
              Colors.deepPurple,
              Colors.deepOrange,
              Colors.blueGrey,
              Colors.green,
            ].map((color) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _hudColor = color;
                  });
                },
                child: CircleAvatar(
                  backgroundColor: color,
                  radius: 18,
                  child: _hudColor == color
                      ? const Icon(Icons.check, color: Colors.white, size: 18)
                      : null,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.open_in_new, color: Colors.amber),
              title: const Text('Simulate Dynamic Pop-up Action'),
              subtitle: const Text('Trigger a floating HUD alert banner to test background overlays'),
              trailing: ElevatedButton(
                onPressed: () {
                  _triggerSimulatedBanner(
                    'Quick HUD Alert',
                    'Dynamic floating notification triggered successfully!',
                  );
                },
                child: const Text('Test Alert'),
              ),
            ),
          )
        ],
      ),
    );
  }

  // TAB 2: Notification Triage
  Widget _buildNotificationTriageTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text(
          'Notification Priority Triage',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        const Text(
          'Group, filter, and organize incoming notifications into persistent dynamic overlay alerts.',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 16),
        ..._notifications.map((notif) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: notif['category'] == 'System'
                    ? Colors.red.withOpacity(0.2)
                    : Colors.indigo.withOpacity(0.2),
                child: Icon(
                  notif['category'] == 'System' ? Icons.warning : Icons.notifications,
                  color: notif['category'] == 'System' ? Colors.redAccent : Colors.indigoAccent,
                ),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      notif['title']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    notif['time']!,
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  notif['body']!,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.layers_clear, size: 20),
                tooltip: 'Dismiss from HUD',
                onPressed: () {
                  setState(() {
                    _notifications.remove(notif);
                  });
                  _triggerSimulatedBanner('Notification Dismissed', 'Cleared from priority list.');
                },
              ),
            ),
          );
        }),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              _notifications.add({
                'title': 'New Dynamic Notification',
                'body': 'Incoming background app event logged at ${TimeOfDay.now().format(context)}',
                'time': 'Just now',
                'category': 'System'
              });
            });
            _triggerSimulatedBanner(
              'New System Event',
              'Added new notification item to floating triage.',
            );
          },
          icon: const Icon(Icons.add_alert),
          label: const Text('Simulate Incoming Notification'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        )
      ],
    );
  }

  // TAB 3: Clipboard Stash Tools
  Widget _buildClipboardStashTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Instant Clipboard Stash',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Store frequently copied texts for 1-tap pasting from the floating overlay bubble.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _stashInputController,
                  decoration: const InputDecoration(
                    hintText: 'Type or paste quick snippet...',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  if (_stashInputController.text.trim().isNotEmpty) {
                    setState(() {
                      _stashItems.add(_stashInputController.text.trim());
                      _stashInputController.clear();
                    });
                    _triggerSimulatedBanner('Stash Updated', 'Saved new item to quick stash!');
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                ),
                child: const Icon(Icons.add),
              )
            ],
          ),
          const SizedBox(height: 20),
          ..._stashItems.map((item) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.snippet_folder, color: Colors.tealAccent),
                title: Text(
                  item,
                  style: const TextStyle(fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.copy, size: 18, color: Colors.indigoAccent),
                      onPressed: () {
                        _triggerSimulatedBanner('Copied to Clipboard!', '"$item" is ready to paste.');
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, size: 18, color: Colors.redAccent),
                      onPressed: () {
                        setState(() {
                          _stashItems.remove(item);
                        });
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // TAB 4: Permissions & System Insights
  Widget _buildPermissionsAndInsightsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily Efficiency & Screen Insights',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.blueGrey.withOpacity(0.2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _StatBadge(title: 'App Switches Saved', value: '42'),
                      _StatBadge(title: 'Stash Pastes', value: '19'),
                      _StatBadge(title: 'Time Saved', value: '14 min'),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    children: const [
                      Icon(Icons.stars, color: Colors.amber, size: 24),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Daily Retention Score: 94% Efficiency',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'System Overlay & Permission Studio',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Enable system permissions for full floating bubble persistent background integration.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Display Over Other Apps (Overlay)'),
            subtitle: const Text('Required to draw floating HUD bubble above other apps'),
            value: _overlayPermission,
            activeColor: Colors.indigoAccent,
            onChanged: (val) {
              setState(() => _overlayPermission = val);
              _triggerSimulatedBanner(
                'Permission Updated',
                val ? 'Overlay permission granted.' : 'Overlay permission disabled.',
              );
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Notification Listener Access'),
            subtitle: const Text('Required to aggregate priority alerts into HUD builder'),
            value: _notificationPermission,
            activeColor: Colors.indigoAccent,
            onChanged: (val) {
              setState(() => _notificationPermission = val);
              _triggerSimulatedBanner(
                'Permission Updated',
                val ? 'Notification access enabled.' : 'Notification access disabled.',
              );
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Ignore Battery Optimization'),
            subtitle: const Text('Prevents Android OS from killing the floating HUD process'),
            value: _batteryOptPermission,
            activeColor: Colors.indigoAccent,
            onChanged: (val) {
              setState(() => _batteryOptPermission = val);
              _triggerSimulatedBanner(
                'Permission Updated',
                val ? 'Battery optimization ignored.' : 'Standard battery mode set.',
              );
            },
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.indigo.withOpacity(0.15),
            child: const Padding(
              padding: EdgeInsets.all(14.0),
              child: Text(
                'Pro-tip: Keep Floating HUD active while reading articles, coding, or chatting to instant copy-paste and monitor battery drain without leaving your favorite app!',
                style: TextStyle(fontSize: 12, color: Colors.white70),
                textAlign: TextAlign.center,
              ),
            ),
          )
        ],
      ),
    );
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('About Floating HUD Studio'),
        content: const SingleChildScrollView(
          child: Text(
            'Floating HUD Studio eliminates screen switching fatigue. You can drag the floating overlay, customize widget opacity, theme colors, stash clipboard text, and triage background notifications without switching apps.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String title;
  final String value;

  const _StatBadge({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.indigoAccent,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          title,
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
      ],
    );
  }
}