import 'package:flutter/material.dart';

void main() {
  runApp(const FloatSenseApp());
}

class FloatSenseApp extends StatelessWidget {
  const FloatSenseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatSense',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF4F6F8),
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
  int _currentTab = 0;

  // Floating Overlay Bubble State
  bool _isFloatingEnabled = true;
  bool _isBubbleExpanded = false;
  double _bubbleX = 20.0;
  double _bubbleY = 180.0;
  Color _bubbleColor = Colors.teal;

  // Notification simulation state
  bool _floatingNotificationsEnabled = true;
  String _activeNotificationText = "FloatSense Smart HUD Active";

  // Extractor State
  final TextEditingController _clipInputController = TextEditingController();
  List<String> _extractedPhones = [];
  List<String> _extractedEmails = [];
  List<String> _extractedLinks = [];
  List<String> _extractedPrices = [];

  // Pinned Snippets Vault
  final List<Map<String, String>> _pinnedVault = [
    {
      'title': 'Primary Bank Account',
      'value': '7049-2810-4491-0021',
      'category': 'Finance'
    },
    {
      'title': 'Delivery Address',
      'value': 'No 45, Palm Grove Avenue, Colombo 03',
      'category': 'Personal'
    },
    {
      'title': 'Promo Voucher Code',
      'value': 'FLOAT50OFF2025',
      'category': 'Offers'
    },
  ];

  // Shopping & Discount Visualizer State
  final TextEditingController _originalPriceController = TextEditingController(text: "150");
  final TextEditingController _discountPercentController = TextEditingController(text: "20");
  final TextEditingController _peopleCountController = TextEditingController(text: "3");
  double _calculatedFinalPrice = 120.0;
  double _calculatedSavings = 30.0;
  double _calculatedPerPerson = 40.0;

  @override
  void initState() {
    super.initState();
    _clipInputController.addListener(_parseInputText);
    _calculateShopping();
  }

  @override
  void dispose() {
    _clipInputController.dispose();
    _originalPriceController.dispose();
    _discountPercentController.dispose();
    _peopleCountController.dispose();
    super.dispose();
  }

  void _parseInputText() {
    final text = _clipInputController.text;
    if (text.isEmpty) {
      setState(() {
        _extractedPhones = [];
        _extractedEmails = [];
        _extractedLinks = [];
        _extractedPrices = [];
      });
      return;
    }

    final phoneRegExp = RegExp(r'(\+?\d{1,4}[-.\s]?)?\(?\d{2,4}\)?[-.\s]?\d{3,4}[-.\s]?\d{3,4}');
    final emailRegExp = RegExp(r'[a-zA-Z0-9.\_%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}');
    final linkRegExp = RegExp(r'https?:\/\/[^\s]+|www\.[^\s]+');
    final priceRegExp = RegExp(r'(\$|\bUSD|\bLKR|\bEUR|\bGBP|\bRs\.?)\s?\d+(\.\d{1,2})?');

    setState(() {
      _extractedPhones = phoneRegExp.allMatches(text).map((m) => m.group(0)!).toSet().toList();
      _extractedEmails = emailRegExp.allMatches(text).map((m) => m.group(0)!).toSet().toList();
      _extractedLinks = linkRegExp.allMatches(text).map((m) => m.group(0)!).toSet().toList();
      _extractedPrices = priceRegExp.allMatches(text).map((m) => m.group(0)!).toSet().toList();
    });
  }

  void _cleanText(String type) {
    String text = _clipInputController.text;
    if (text.isEmpty) return;

    if (type == 'spaces') {
      text = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    } else if (type == 'lines') {
      text = text.replaceAll(RegExp(r'[\r\n]+'), ' ').trim();
    } else if (type == 'uppercase') {
      text = text.toUpperCase();
    } else if (type == 'lowercase') {
      text = text.toLowerCase();
    }

    _clipInputController.text = text;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Text cleaned: $type'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _calculateShopping() {
    final orig = double.tryParse(_originalPriceController.text) ?? 0.0;
    final disc = double.tryParse(_discountPercentController.text) ?? 0.0;
    final people = int.tryParse(_peopleCountController.text) ?? 1;

    final savings = orig * (disc / 100.0);
    final finalPrice = orig - savings;
    final safePeople = people < 1 ? 1 : people;
    final perPerson = finalPrice / safePeople;

    setState(() {
      _calculatedSavings = savings;
      _calculatedFinalPrice = finalPrice;
      _calculatedPerPerson = perPerson;
    });
  }

  void _addPinnedSnippet(String title, String value, String category) {
    if (title.isEmpty || value.isEmpty) return;
    setState(() {
      _pinnedVault.add({'title': title, 'value': value, 'category': category});
    });
  }

  void _copyToClipboard(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied: "$text"'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main Content Area
            Column(
              children: [
                _buildTopAppBar(),
                if (_floatingNotificationsEnabled) _buildNotificationBanner(),
                Expanded(
                  child: IndexedStack(
                    index: _currentTab,
                    children: [
                      _buildExtractorTab(),
                      _buildShoppingTab(),
                      _buildVaultTab(),
                      _buildSettingsTab(),
                    ],
                  ),
                ),
              ],
            ),

            // Draggable Floating HUD Bubble & Overlay Simulator
            if (_isFloatingEnabled)
              Positioned(
                left: _bubbleX,
                top: _bubbleY,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      _bubbleX += details.delta.dx;
                      _bubbleY += details.delta.dy;
                      // Clamp screen boundaries safely
                      _bubbleX = _bubbleX.clamp(0.0, screenSize.width - 70.0);
                      _bubbleY = _bubbleY.clamp(0.0, screenSize.height - 150.0);
                    });
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (_isBubbleExpanded) _buildExpandedBubbleOverlay(),
                      FloatingActionButton.small(
                        heroTag: 'floating_hud_bubble',
                        backgroundColor: _bubbleColor,
                        onPressed: () {
                          setState(() {
                            _isBubbleExpanded = !_isBubbleExpanded;
                          });
                        },
                        child: Icon(
                          _isBubbleExpanded ? Icons.close : Icons.widgets,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTab,
        onDestinationSelected: (index) {
          setState(() {
            _currentTab = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.flash_on),
            label: 'Extractor',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag),
            label: 'Price Visualizer',
          ),
          NavigationDestination(
            icon: Icon(Icons.layers),
            label: 'Pinned Vault',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune),
            label: 'HUD Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.widgets, color: Colors.teal),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FloatSense HUD',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Live Context & Smart Clipboard Assistant',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              _isFloatingEnabled ? Icons.visibility : Icons.visibility_off,
              color: _isFloatingEnabled ? Colors.teal : Colors.grey,
            ),
            tooltip: 'Toggle Floating Bubble',
            onPressed: () {
              setState(() {
                _isFloatingEnabled = !_isFloatingEnabled;
                if (!_isFloatingEnabled) _isBubbleExpanded = false;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.indigo.shade600,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black87,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_active, color: Colors.amber, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _activeNotificationText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                _activeNotificationText = "Context updated! Ready to extract.";
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'Refresh',
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedBubbleOverlay() {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black87,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.teal.shade100, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Quick HUD Bar',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'ACTIVE',
                  style: TextStyle(fontSize: 9, color: Colors.teal, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const Divider(height: 12),
          _buildBubbleActionButton(
            icon: Icons.content_paste,
            label: 'Quick Extract',
            onTap: () {
              setState(() {
                _currentTab = 0;
                _isBubbleExpanded = false;
              });
            },
          ),
          _buildBubbleActionButton(
            icon: Icons.calculate,
            label: 'Price Splitter',
            onTap: () {
              setState(() {
                _currentTab = 1;
                _isBubbleExpanded = false;
              });
            },
          ),
          _buildBubbleActionButton(
            icon: Icons.bookmark,
            label: 'Pinned Snippets',
            onTap: () {
              setState(() {
                _currentTab = 2;
                _isBubbleExpanded = false;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBubbleActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 4.0),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.teal),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: SMART CLIP EXTRACTOR
  Widget _buildExtractorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Smart Context & Clip Extractor', Icons.flash_on),
          const SizedBox(height: 8),
          const Text(
            'Paste any chat text, message, or article below. FloatSense auto-detects phone numbers, prices, URLs, and emails instantly.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _clipInputController,
            maxLines: 4,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Paste text here (e.g., "Contact John at +1 555-0199 or email john@example.com for \$49.99 deal on www.site.com")',
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear, size: 20),
                onPressed: () {
                  _clipInputController.clear();
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Quick Text Cleaners:',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildCleanerChip('Remove Extra Spaces', () => _cleanText('spaces'), Icons.cleaning_services),
              _buildCleanerChip('Remove Line Breaks', () => _cleanText('lines'), Icons.wrap_text),
              _buildCleanerChip('UPPERCASE', () => _cleanText('uppercase'), Icons.text_fields),
              _buildCleanerChip('lowercase', () => _cleanText('lowercase'), Icons.text_format),
            ],
          ),
          const SizedBox(height: 20),
          _buildSectionHeader('Detected Smart Entities', Icons.widgets),
          const SizedBox(height: 12),

          if (_extractedPhones.isEmpty &&
              _extractedEmails.isEmpty &&
              _extractedLinks.isEmpty &&
              _extractedPrices.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const Column(
                children: [
                  Icon(Icons.search_off, color: Colors.grey, size: 36),
                  SizedBox(height: 8),
                  Text(
                    'No entities detected yet.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  Text(
                    'Paste text containing phone numbers, emails, URLs, or prices above.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),

          if (_extractedPhones.isNotEmpty)
            _buildExtractedCategoryCard('Phone Numbers', Icons.phone, Colors.green, _extractedPhones),
          if (_extractedEmails.isNotEmpty)
            _buildExtractedCategoryCard('Emails', Icons.email, Colors.blue, _extractedEmails),
          if (_extractedLinks.isNotEmpty)
            _buildExtractedCategoryCard('Links / URLs', Icons.link, Colors.indigo, _extractedLinks),
          if (_extractedPrices.isNotEmpty)
            _buildExtractedCategoryCard('Prices / Amounts', Icons.monetization_on, Colors.amber.shade800, _extractedPrices),
        ],
      ),
    );
  }

  Widget _buildCleanerChip(String label, VoidCallback onTap, IconData icon) {
    return ActionChip(
      avatar: Icon(icon, size: 14, color: Colors.teal),
      label: Text(label, style: const TextStyle(fontSize: 11)),
      backgroundColor: Colors.white,
      side: BorderSide(color: Colors.teal.shade200),
      onPressed: onTap,
    );
  }

  Widget _buildExtractedCategoryCard(String title, IconData icon, Color color, List<String> items) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: color),
              ),
              const Spacer(),
              Text(
                '${items.length} found',
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
          const Divider(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) {
              return InkWell(
                onTap: () => _copyToClipboard(item),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: color.withOpacity(0.2)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          item,
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(Icons.content_copy, size: 12, color: color),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // TAB 2: SHOPPING & PRICE VISUALIZER
  Widget _buildShoppingTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Live Shopping & Split Visualizer', Icons.shopping_bag),
          const SizedBox(height: 8),
          const Text(
            'Calculate discounts and group splits on the fly while browsing or chatting.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _originalPriceController,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => _calculateShopping(),
                        decoration: InputDecoration(
                          labelText: 'Original Price (\$)',
                          prefixIcon: const Icon(Icons.attach_money, size: 20),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _discountPercentController,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => _calculateShopping(),
                        decoration: InputDecoration(
                          labelText: 'Discount (%)',
                          prefixIcon: const Icon(Icons.percent, size: 20),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _peopleCountController,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => _calculateShopping(),
                  decoration: InputDecoration(
                    labelText: 'Split Between (People)',
                    prefixIcon: const Icon(Icons.group, size: 20),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Output Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade700, Colors.teal.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(color: Colors.black87, blurRadius: 6, offset: Offset(0, 3)),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Final Price', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Text(
                      '\$${_calculatedFinalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const Divider(color: Colors.white70, height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Discount Savings', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text(
                      '-\$${_calculatedSavings.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.amber, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Share Per Person', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text(
                      '\$${_calculatedPerPerson.toStringAsFixed(2)} / person',
                      style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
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

  // TAB 3: PINNED VAULT
  Widget _buildVaultTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSectionHeader('Pinned Clips Vault', Icons.layers),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _showAddSnippetDialog(),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Item', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Keep your frequent numbers, IBANs, and addresses pinned for 1-tap floating access.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _pinnedVault.length,
            itemBuilder: (context, index) {
              final item = _pinnedVault[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.bookmark, color: Colors.teal, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title'] ?? '',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item['value'] ?? '',
                            style: const TextStyle(fontSize: 13, color: Colors.black87),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              item['category'] ?? 'General',
                              style: const TextStyle(fontSize: 10, color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.content_copy, color: Colors.teal, size: 20),
                      tooltip: 'Copy',
                      onPressed: () => _copyToClipboard(item['value'] ?? ''),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                      tooltip: 'Delete',
                      onPressed: () {
                        setState(() {
                          _pinnedVault.removeAt(index);
                        });
                      },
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

  void _showAddSnippetDialog() {
    final titleCtrl = TextEditingController();
    final valueCtrl = TextEditingController();
    final categoryCtrl = TextEditingController(text: 'General');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Pinned Snippet'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Title (e.g. Work Address)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: valueCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Value / Text',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: categoryCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: () {
                _addPinnedSnippet(titleCtrl.text, valueCtrl.text, categoryCtrl.text);
                Navigator.pop(context);
              },
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // TAB 4: SETTINGS & PERMISSIONS SIMULATOR
  Widget _buildSettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Overlay & HUD Settings', Icons.tune),
          const SizedBox(height: 8),
          const Text(
            'Configure floating bubble appearance, active permissions, and live system notifications.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  activeColor: Colors.teal,
                  title: const Text('Display Above Apps (Overlay)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Simulates screen bubble overlay permission', style: TextStyle(fontSize: 12)),
                  value: _isFloatingEnabled,
                  onChanged: (val) {
                    setState(() {
                      _isFloatingEnabled = val;
                      if (!val) _isBubbleExpanded = false;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  activeColor: Colors.teal,
                  title: const Text('Live Floating Notification Bar', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Keep quick access preview in screen header', style: TextStyle(fontSize: 12)),
                  value: _floatingNotificationsEnabled,
                  onChanged: (val) {
                    setState(() {
                      _floatingNotificationsEnabled = val;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildSectionHeader('Bubble Color Theme', Icons.palette),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildColorOption(Colors.teal, 'Teal'),
              const SizedBox(width: 12),
              _buildColorOption(Colors.indigo, 'Indigo'),
              const SizedBox(width: 12),
              _buildColorOption(Colors.deepPurple, 'Purple'),
              const SizedBox(width: 12),
              _buildColorOption(Colors.orange, 'Orange'),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.shade200),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.security, color: Colors.teal, size: 20),
                    SizedBox(width: 8),
                    Text(
                      '100% On-Device Privacy Guaranteed',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontSize: 13),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Text(
                  'FloatSense processes all extracted text locally on your device. No data is ever sent to external servers.',
                  style: TextStyle(fontSize: 11, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorOption(Color color, String name) {
    final isSelected = _bubbleColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          _bubbleColor = color;
        });
      },
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: 20,
            child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
          ),
          const SizedBox(height: 4),
          Text(name, style: TextStyle(fontSize: 11, color: isSelected ? Colors.black : Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.teal, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ],
    );
  }
}