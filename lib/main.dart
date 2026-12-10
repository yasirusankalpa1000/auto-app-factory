import 'package:flutter/material.dart';

void main() {
  runApp(const FloatDeskApp());
}

class FloatDeskApp extends StatelessWidget {
  const FloatDeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatDesk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.tealAccent,
          secondary: Colors.cyanAccent,
          surface: Color(0xFF1E293B),
        ),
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
  int _selectedTabIndex = 0;
  bool _isFloatingEnabled = true;
  bool _isNotificationBannerActive = true;

  // Direct Unsaved Number Launcher
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _msgController = TextEditingController();
  String _selectedCountryCode = '+94';

  // Smart Micro-Scraps (Clipboard items)
  final List<Map<String, String>> _clipboardScraps = [
    {
      'type': 'OTP / Code',
      'content': '849201',
      'time': '2 mins ago',
      'expiry': 'Auto-expires in 10m'
    },
    {
      'type': 'Phone Number',
      'content': '+94 77 123 4567',
      'time': '15 mins ago',
      'expiry': 'Saved to Scraps'
    },
    {
      'type': 'Web Link',
      'content': 'https://flutter.dev/docs',
      'time': '1 hour ago',
      'expiry': 'Saved to Scraps'
    },
    {
      'type': 'Text Snippet',
      'content': 'Delivery Address: No 45, Main Street, Colombo 03',
      'time': '3 hours ago',
      'expiry': 'Auto-expires in 24h'
    },
  ];

  // Quick Shop Calculator
  double _itemPrice = 12500.0;
  double _discountPercent = 15.0;
  double _taxPercent = 8.0;
  int _splitPeople = 2;

  // Floating Bubble State Simulation
  double _bubbleX = 20.0;
  double _bubbleY = 180.0;
  bool _isBubbleExpanded = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _msgController.dispose();
    super.dispose();
  }

  void _addScrap(String type, String content) {
    if (content.trim().isEmpty) return;
    setState(() {
      _clipboardScraps.insert(0, {
        'type': type,
        'content': content,
        'time': 'Just now',
        'expiry': 'Auto-expires in 24h'
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                _buildFloatingStatusBanner(),
                Expanded(
                  child: IndexedStack(
                    index: _selectedTabIndex,
                    children: [
                      _buildDirectChatTab(),
                      _buildSmartScrapsTab(),
                      _buildQuickShopMathTab(),
                      _buildOverlayHUDTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Interactive Floating Bubble Simulator Widget
          if (_isFloatingEnabled) _buildDraggableFloatingBubble(),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: const BoxDecoration(
        color: Color(0xFF1E293B),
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
                  color: Colors.tealAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.layers, color: Colors.tealAccent),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FloatDesk Utility',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Smart Floating Companion',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(
                  _isFloatingEnabled
                      ? Icons.bubble_chart
                      : Icons.bubble_chart_outlined,
                  color: _isFloatingEnabled ? Colors.tealAccent : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    _isFloatingEnabled = !_isFloatingEnabled;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        _isFloatingEnabled
                            ? 'Floating HUD Assistant Enabled'
                            : 'Floating HUD Assistant Hidden',
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingStatusBanner() {
    if (!_isNotificationBannerActive) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      color: Colors.teal.withOpacity(0.15),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.notifications_active,
              color: Colors.tealAccent, size: 18),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Active Overlay: FloatDesk Floating Notification Bar is running',
              style: TextStyle(fontSize: 12, color: Colors.tealAccent),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                _isNotificationBannerActive = false;
              });
            },
            child: const Icon(Icons.close, color: Colors.grey, size: 16),
          ),
        ],
      ),
    );
  }

  // TAB 1: Direct Messaging & Unsaved Contact Launcher
  Widget _buildDirectChatTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'Direct Messaging Launcher',
            'Send messages without saving temporary numbers into contacts',
            Icons.chat,
          ),
          const SizedBox(height: 16),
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
                const Text(
                  'Select Country Code & Enter Number',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.tealAccent,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white70),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedCountryCode,
                          dropdownColor: const Color(0xFF1E293B),
                          items: const [
                            DropdownMenuItem(
                                value: '+94', child: Text(' Sri Lanka (+94)')),
                            DropdownMenuItem(
                                value: '+1', child: Text(' USA (+1)')),
                            DropdownMenuItem(
                                value: '+91', child: Text(' India (+91)')),
                            DropdownMenuItem(
                                value: '+44', child: Text(' UK (+44)')),
                            DropdownMenuItem(
                                value: '+971', child: Text(' UAE (+971)')),
                          ],
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedCountryCode = val);
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: '77 123 4567',
                          hintStyle: TextStyle(color: Colors.grey),
                          border: OutlineInputBorder(),
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Message Preset (Optional)',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.tealAccent,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _msgController,
                  maxLines: 2,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Hi, I am reaching out regarding...',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.all(12),
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildQuickChip('Delivery Location?'),
                    _buildQuickChip('Item Availability?'),
                    _buildQuickChip('Send Payment Info'),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          if (_phoneController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter a phone number'),
                              ),
                            );
                            return;
                          }
                          _addScrap(
                            'Phone Number',
                            '$_selectedCountryCode ${_phoneController.text.trim()}',
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Launching Chat with $_selectedCountryCode ${_phoneController.text}',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.chat),
                        label: const Text(
                          'Open Direct Chat',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white70,
                        padding: const EdgeInsets.all(14),
                      ),
                      icon: const Icon(Icons.phone, color: Colors.cyanAccent),
                      onPressed: () {
                        if (_phoneController.text.trim().isNotEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Dialing $_selectedCountryCode ${_phoneController.text}',
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildDirectContactsHistory(),
        ],
      ),
    );
  }

  Widget _buildQuickChip(String text) {
    return ActionChip(
      backgroundColor: Colors.black87,
      side: const BorderSide(color: Colors.tealAccent),
      label: Text(text,
          style: const TextStyle(fontSize: 11, color: Colors.tealAccent)),
      onPressed: () {
        setState(() {
          _msgController.text = text;
        });
      },
    );
  }

  Widget _buildDirectContactsHistory() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white70),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Quick Contacts',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.history, color: Colors.grey, size: 18),
            ],
          ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: Colors.teal.withOpacity(0.2),
              child: const Icon(Icons.person, color: Colors.tealAccent),
            ),
            title: const Text(
              '+94 71 889 2031',
              style: TextStyle(fontSize: 14, color: Colors.white),
            ),
            subtitle: const Text(
              'Courier Rider - Sent location',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.share, color: Colors.tealAccent, size: 18),
              onPressed: () {},
            ),
          ),
          const Divider(color: Colors.white70),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: Colors.cyan.withOpacity(0.2),
              child: const Icon(Icons.store, color: Colors.cyanAccent),
            ),
            title: const Text(
              '+94 11 250 9988',
              style: TextStyle(fontSize: 14, color: Colors.white),
            ),
            subtitle: const Text(
              'Hardware Store - Price inquiry',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.share, color: Colors.tealAccent, size: 18),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: Smart Clipboard Tray & Auto Scraps
  Widget _buildSmartScrapsTab() {
    final scrapInputController = TextEditingController();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'Smart Scraps & Clipboard Tray',
            'Auto-classifies copied snippets, OTPs, and text with self-cleaning timer',
            Icons.content_copy,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: scrapInputController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Paste or type temporary snippet...',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                onPressed: () {
                  if (scrapInputController.text.trim().isNotEmpty) {
                    _addScrap('User Snippet', scrapInputController.text.trim());
                    scrapInputController.clear();
                  }
                },
                child: const Text(
                  'Add',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _clipboardScraps.length,
            itemBuilder: (context, index) {
              final item = _clipboardScraps[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white70),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getScrapColor(item['type']!)
                                .withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            item['type']!,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: _getScrapColor(item['type']!),
                            ),
                          ),
                        ),
                        Text(
                          item['time']!,
                          style:
                              const TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item['content']!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.timer_outlined,
                                color: Colors.grey, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              item['expiry']!,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: const EdgeInsets.all(6),
                              icon: const Icon(Icons.copy,
                                  color: Colors.tealAccent, size: 18),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Copied to clipboard!'),
                                    duration: Duration(seconds: 1),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: const EdgeInsets.all(6),
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.redAccent, size: 18),
                              onPressed: () {
                                setState(() {
                                  _clipboardScraps.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Color _getScrapColor(String type) {
    if (type.contains('OTP')) return Colors.amberAccent;
    if (type.contains('Phone')) return Colors.greenAccent;
    if (type.contains('Link')) return Colors.cyanAccent;
    return Colors.tealAccent;
  }

  // TAB 3: Quick Shop & Sales Micro-Math
  Widget _buildQuickShopMathTab() {
    final double discountAmount = _itemPrice * (_discountPercent / 100);
    final double afterDiscount = _itemPrice - discountAmount;
    final double taxAmount = afterDiscount * (_taxPercent / 100);
    final double finalTotal = afterDiscount + taxAmount;
    final double perPerson = finalTotal / _splitPeople;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'Instant Shopping & Split Math',
            'Calculate discounts, sales tax, split bills, and USD conversions instantly',
            Icons.percent,
          ),
          const SizedBox(height: 16),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Base Price:',
                        style: TextStyle(color: Colors.grey)),
                    Text(
                      'Rs. ${_itemPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _itemPrice,
                  min: 100.0,
                  max: 100000.0,
                  divisions: 999,
                  activeColor: Colors.tealAccent,
                  onChanged: (val) {
                    setState(() => _itemPrice = val);
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Discount (${_discountPercent.toInt()}%):',
                        style: const TextStyle(color: Colors.grey)),
                    Text(
                      '- Rs. ${discountAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.greenAccent,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _discountPercent,
                  min: 0.0,
                  max: 75.0,
                  divisions: 15,
                  activeColor: Colors.greenAccent,
                  onChanged: (val) {
                    setState(() => _discountPercent = val);
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Tax / Service (${_taxPercent.toInt()}%):',
                        style: const TextStyle(color: Colors.grey)),
                    Text(
                      '+ Rs. ${taxAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.orangeAccent,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _taxPercent,
                  min: 0.0,
                  max: 30.0,
                  divisions: 30,
                  activeColor: Colors.orangeAccent,
                  onChanged: (val) {
                    setState(() => _taxPercent = val);
                  },
                ),
                const Divider(color: Colors.white70, height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Split Among:',
                        style: TextStyle(color: Colors.grey)),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline,
                              color: Colors.tealAccent),
                          onPressed: () {
                            if (_splitPeople > 1) {
                              setState(() => _splitPeople--);
                            }
                          },
                        ),
                        Text(
                          '$_splitPeople',
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline,
                              color: Colors.tealAccent),
                          onPressed: () {
                            setState(() => _splitPeople++);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.teal.withOpacity(0.3),
                  Colors.blueAccent.withOpacity(0.2),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Final Total Pay:',
                        style: TextStyle(fontSize: 14, color: Colors.grey)),
                    Text(
                      'Rs. ${finalTotal.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.tealAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Per Person Split:',
                        style: TextStyle(fontSize: 14, color: Colors.grey)),
                    Text(
                      'Rs. ${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.cyanAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Est. USD Value (\$):',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                    Text(
                      '\$${(finalTotal / 305.0).toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.amberAccent,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 4: Floating Dynamic Overlay HUD Control
  Widget _buildOverlayHUDTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'Floating Overlay HUD Controls',
            'Configure persistent floating widget buttons visible over other mobile apps',
            Icons.tune,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white70),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  activeColor: Colors.tealAccent,
                  title: const Text('Floating Widget Bubble',
                      style: TextStyle(color: Colors.white)),
                  subtitle: const Text(
                      'Show movable dynamic bubble on edge of screen',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  value: _isFloatingEnabled,
                  onChanged: (val) {
                    setState(() => _isFloatingEnabled = val);
                  },
                ),
                const Divider(color: Colors.white70),
                SwitchListTile(
                  activeColor: Colors.tealAccent,
                  title: const Text('Persistent Notification Bar',
                      style: TextStyle(color: Colors.white)),
                  subtitle: const Text(
                      'Pin quick access controls in your device notification tray',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  value: _isNotificationBannerActive,
                  onChanged: (val) {
                    setState(() => _isNotificationBannerActive = val);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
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
                const Text(
                  'Floating Bubble Quick Tools Settings',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.tealAccent,
                  ),
                ),
                const SizedBox(height: 12),
                _buildHUDSettingRow(
                    'Auto-Extract Copied Links', Icons.link, true),
                _buildHUDSettingRow(
                    'Quick WhatsApp Unsaved Launcher', Icons.chat, true),
                _buildHUDSettingRow(
                    'Shopping Discount Floating Calculator', Icons.percent, true),
                _buildHUDSettingRow(
                    'Self-Cleaning Scrap Storage', Icons.cleaning_services, true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHUDSettingRow(String title, IconData icon, bool initialVal) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.tealAccent, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 13, color: Colors.white),
            ),
          ),
          const Icon(Icons.check_circle_outline,
              color: Colors.tealAccent, size: 20),
        ],
      ),
    );
  }

  // Draggable Floating Bubble UI Component
  Widget _buildDraggableFloatingBubble() {
    return Positioned(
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
          setState(() {
            _isBubbleExpanded = !_isBubbleExpanded;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(_isBubbleExpanded ? 12 : 10),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(_isBubbleExpanded ? 16 : 30),
            border: Border.all(color: Colors.tealAccent, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.tealAccent.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: _isBubbleExpanded
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.layers,
                            color: Colors.tealAccent, size: 18),
                        const SizedBox(width: 6),
                        const Text(
                          'FloatDesk HUD',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            setState(() => _isBubbleExpanded = false);
                          },
                          child: const Icon(Icons.close,
                              color: Colors.grey, size: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildBubbleIconButton(Icons.chat, 'Direct'),
                        const SizedBox(width: 8),
                        _buildBubbleIconButton(Icons.content_copy, 'Clip'),
                        const SizedBox(width: 8),
                        _buildBubbleIconButton(Icons.percent, 'Shop'),
                      ],
                    ),
                  ],
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.layers, color: Colors.tealAccent, size: 22),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildBubbleIconButton(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.tealAccent, size: 16),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(fontSize: 10, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.teal.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.tealAccent, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
                softWrap: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedTabIndex,
      onTap: (idx) {
        setState(() {
          _selectedTabIndex = idx;
        });
      },
      backgroundColor: const Color(0xFF1E293B),
      selectedItemColor: Colors.tealAccent,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.chat),
          label: 'Direct Chat',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.content_copy),
          label: 'Scraps',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.percent),
          label: 'Shop Math',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.tune),
          label: 'Overlay HUD',
        ),
      ],
    );
  }
}