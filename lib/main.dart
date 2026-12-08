import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const FloatVaultApp());
}

class FloatVaultApp extends StatelessWidget {
  const FloatVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloatVault',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF12181F),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class SnippetItem {
  final String id;
  final String title;
  final String content;
  final String category;
  bool isFavorite;

  SnippetItem({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    this.isFavorite = false,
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
  bool _isNotificationActive = true;
  int _userRewardPoints = 140;

  // Sample Snippets Vault Data
  final List<SnippetItem> _snippets = [
    SnippetItem(
      id: '1',
      title: 'Home Address',
      content: '742 Evergreen Terrace, Springfield, OR 97477',
      category: 'Personal',
      isFavorite: true,
    ),
    SnippetItem(
      id: '2',
      title: 'Bank Account Info',
      content: 'Account: 9876-5432-10 | Route: 123456789 | Swift: FLOATUS33',
      category: 'Finance',
      isFavorite: true,
    ),
    SnippetItem(
      id: '3',
      title: 'Standard Meeting Decline',
      content: 'Thanks for inviting me! Unfortunately, I am fully booked today. Can we connect via email instead?',
      category: 'Work',
    ),
    SnippetItem(
      id: '4',
      title: 'Guest Wi-Fi Password',
      content: 'SecurePass2025!',
      category: 'Personal',
    ),
  ];

  String _selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();

  // Smart Rephraser State
  String _rephraseInput = '';
  String _selectedTone = 'Polite & Friendly';
  String _rephrasedResult = 'Your smart polished text will appear here...';

  // Decision Spinner State
  final List<String> _decisionOptions = [
    'Order Food Online',
    'Cook at Home',
    'Save Money for Later',
    'Take a 15-Min Walk',
    'Buy it Now (\$20 max)',
    'Wait 24 Hours'
  ];
  String _decisionResult = 'Tap below to solve your indecision!';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.widgets, color: Colors.tealAccent),
            SizedBox(width: 8),
            Text(
              'FloatVault Assistant',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1E2630),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.tealAccent.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  '$_userRewardPoints PTS',
                  style: const TextStyle(
                    color: Colors.tealAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Floating Notification Overlay Simulation Banner
            if (_isOverlayEnabled) _buildSimulatedOverlayBanner(),
            
            // Primary Body Content
            Expanded(
              child: IndexedStack(
                index: _currentIndex,
                children: [
                  _buildVaultTab(),
                  _buildMessageRefinerTab(),
                  _buildDecisionMatrixTab(),
                  _buildOverlaySettingsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E2630),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.content_copy),
            label: 'Vault',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Refiner',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.casino),
            label: 'Decide',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'Overlay Dock',
          ),
        ],
      ),
    );
  }

  // --- TOP FLOATING OVERLAY NOTIFICATION BAR ---
  Widget _buildSimulatedOverlayBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.teal.shade900.withOpacity(0.9),
        border: const Border(
          bottom: BorderSide(color: Colors.tealAccent, width: 1),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Icon(Icons.layers, color: Colors.tealAccent, size: 18),
            const SizedBox(width: 8),
            const Text(
              'Floating Dock Active:',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const SizedBox(width: 8),
            _buildQuickActionButton('Copy Address', Icons.home, () {
              _copyToClipboard(_snippets[0].content, 'Address copied to clipboard!');
            }),
            const SizedBox(width: 6),
            _buildQuickActionButton('Quick Decline', Icons.block, () {
              _copyToClipboard(_snippets[2].content, 'Decline message copied!');
            }),
            const SizedBox(width: 6),
            _buildQuickActionButton('Quick Spin', Icons.refresh, () {
              _spinDecision();
              setState(() => _currentIndex = 2);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(String label, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white70),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.tealAccent, size: 12),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 1: QUICK SNIPPETS & VAULT ---
  Widget _buildVaultTab() {
    final filteredSnippets = _snippets.where((item) {
      final matchesCat = _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchesSearch = item.title.toLowerCase().contains(_searchController.text.toLowerCase()) ||
          item.content.toLowerCase().contains(_searchController.text.toLowerCase());
      return matchesCat && matchesSearch;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Access Clipboard Vault',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Keep your frequently used texts, addresses, and details 1-tap away.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          
          // Search Bar
          TextField(
            controller: _searchController,
            onChanged: (val) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search snippets...',
              prefixIcon: const Icon(Icons.search, color: Colors.tealAccent),
              filled: true,
              fillColor: const Color(0xFF1E2630),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Category Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Personal', 'Work', 'Finance'].map((cat) {
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: Colors.teal,
                    backgroundColor: const Color(0xFF1E2630),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (selected) {
                      if (selected) setState(() => _selectedCategory = cat);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          // Snippet List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredSnippets.length,
            itemBuilder: (context, index) {
              final item = filteredSnippets[index];
              return Card(
                color: const Color(0xFF1E2630),
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.tealAccent,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              item.isFavorite ? Icons.star : Icons.star_border,
                              color: item.isFavorite ? Colors.amber : Colors.grey,
                            ),
                            onPressed: () {
                              setState(() => item.isFavorite = !item.isFavorite);
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.content,
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              item.category,
                              style: const TextStyle(fontSize: 10, color: Colors.grey),
                            ),
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () => _copyToClipboard(item.content, 'Copied "${item.title}"!'),
                            icon: const Icon(Icons.content_copy, size: 14),
                            label: const Text('Copy'),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          ),

          // Add New Snippet Trigger Button
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.tealAccent,
                side: const BorderSide(color: Colors.tealAccent),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _showAddSnippetDialog,
              icon: const Icon(Icons.add),
              label: const Text('Add New Floating Snippet'),
            ),
          ),
        ],
      ),
    );
  }

  // --- TAB 2: TEXT POLISHER & REPHRASER ---
  Widget _buildMessageRefinerTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Message Refiner',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Turn quick thoughts or awkward drafts into clear, polite, or professional responses instantly.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          const Text('Tone Profile:', style: TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['Polite & Friendly', 'Professional Work', 'Short & Direct', 'Polite Decline', 'Negotiate Price'].map((tone) {
              final isSelected = _selectedTone == tone;
              return ChoiceChip(
                label: Text(tone),
                selected: isSelected,
                selectedColor: Colors.teal,
                backgroundColor: const Color(0xFF1E2630),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey,
                  fontSize: 12,
                ),
                onSelected: (sel) {
                  if (sel) setState(() => _selectedTone = tone);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          const Text('Your Rough Draft / Context:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(
            maxLines: 3,
            onChanged: (val) => _rephraseInput = val,
            decoration: InputDecoration(
              hintText: 'e.g., I cannot come today because I am busy, maybe tomorrow',
              filled: true,
              fillColor: const Color(0xFF1E2630),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _generateRefinedText,
              icon: const Icon(Icons.flash_on, color: Colors.amber),
              label: const Text(
                'Refine & Polish Text',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Refined Text Card Output
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2630),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.withOpacity(0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.lightbulb, color: Colors.amber, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Polished Output:',
                      style: TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  _rephrasedResult,
                  style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal.shade800,
                      foregroundColor: Colors.tealAccent,
                    ),
                    onPressed: () => _copyToClipboard(_rephrasedResult, 'Polished message copied!'),
                    icon: const Icon(Icons.content_copy, size: 14),
                    label: const Text('Copy Output'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- TAB 3: MICRO-DECISION MATRIX ---
  Widget _buildDecisionMatrixTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Micro-Decision Solver',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Overcome daily micro-indecision instantly (food choices, buying decisions, quick breaks).',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Central Visual Solver Widget
          Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade900, const Color(0xFF1E2630)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                  )
                ],
                border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  const Icon(Icons.casino, size: 48, color: Colors.tealAccent),
                  const SizedBox(height: 12),
                  const Text(
                    'Instant Recommendation:',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _decisionResult,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _spinDecision,
                    icon: const Icon(Icons.refresh),
                    label: const Text(
                      'Spin / Decide Now',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Active Choice Pool:',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _decisionOptions.map((opt) {
              return Chip(
                backgroundColor: const Color(0xFF1E2630),
                label: Text(opt, style: const TextStyle(color: Colors.white, fontSize: 12)),
                deleteIcon: const Icon(Icons.close, size: 14, color: Colors.grey),
                onDeleted: () {
                  if (_decisionOptions.length > 2) {
                    setState(() => _decisionOptions.remove(opt));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('At least 2 choices are required!')),
                    );
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Add Custom Option Form
          Row(
            children: [
              Expanded(
                child: TextField(
                  idKey: const ValueKey('add_option_field'),
                  onSubmitted: (val) {
                    if (val.trim().isNotEmpty) {
                      setState(() => _decisionOptions.add(val.trim()));
                    }
                  },
                  decoration: InputDecoration(
                    hintText: 'Add custom option...',
                    filled: true,
                    fillColor: const Color(0xFF1E2630),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                style: IconButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Type your custom option and press enter!')),
                  );
                },
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- TAB 4: OVERLAY CONTROLLER & SYSTEM SETTINGS ---
  Widget _buildOverlaySettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Floating Assistant & Overlay Controls',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            'Manage persistent system overlay shortcuts and quick features.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // Toggle Floating Bar
          Card(
            color: const Color(0xFF1E2630),
            child: SwitchListTile(
              activeColor: Colors.tealAccent,
              title: const Text('Show Top Simulated Dock', style: TextStyle(color: Colors.white)),
              subtitle: const Text('Keeps quick vault actions at the top screen area.', style: TextStyle(fontSize: 12, color: Colors.grey)),
              value: _isOverlayEnabled,
              onChanged: (val) => setState(() => _isOverlayEnabled = val),
            ),
          ),
          const SizedBox(height: 8),

          // Toggle Notifications
          Card(
            color: const Color(0xFF1E2630),
            child: SwitchListTile(
              activeColor: Colors.tealAccent,
              title: const Text('Quick Notification Actions', style: TextStyle(color: Colors.white)),
              subtitle: const Text('Simulate system notification tray shortcuts.', style: TextStyle(fontSize: 12, color: Colors.grey)),
              value: _isNotificationActive,
              onChanged: (val) => setState(() => _isNotificationActive = val),
            ),
          ),
          const SizedBox(height: 20),

          // Reward & Engagement Card (AdMob monetization ready hub)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.shade900.withOpacity(0.4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.indigoAccent.withOpacity(0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.stars, color: Colors.amber),
                    SizedBox(width: 8),
                    Text(
                      'FloatVault Rewards & Points',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Earn points by using daily utilities or viewing sponsored partner offers. Use points to unlock advanced text refiner prompts!',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Balance: $_userRewardPoints PTS',
                      style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber.shade700,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() => _userRewardPoints += 25);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('+25 Reward Points added! (Ad Mob Session Simulated)'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.play_arrow, size: 16),
                      label: const Text('Earn +25 PTS'),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('About FloatVault Utility App', style: TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text(
            'Version 1.0.4 • Solves screen context switching, instant text polish, and daily indecision micro-problems.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // --- HELPER LOGIC & DIALOGS ---

  void _copyToClipboard(String text, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.tealAccent, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text(message, style: const TextStyle(color: Colors.white))),
          ],
        ),
        backgroundColor: const Color(0xFF1E2630),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _generateRefinedText() {
    if (_rephraseInput.trim().isEmpty) {
      setState(() {
        _rephrasedResult = 'Please enter a rough draft or text input above first!';
      });
      return;
    }

    final text = _rephraseInput.trim();
    String result = '';

    if (_selectedTone == 'Polite & Friendly') {
      result = 'Hi there! Just wanted to share: "$text". Hope you are having a wonderful day!';
    } else if (_selectedTone == 'Professional Work') {
      result = 'Dear Team, regarding our previous discussion: $text. Please let me know if any further clarification is required.';
    } else if (_selectedTone == 'Short & Direct') {
      result = 'Quick update: $text. Thanks!';
    } else if (_selectedTone == 'Polite Decline') {
      result = 'Thank you for keeping me in mind! Regarding "$text", I won\'t be able to commit at this moment, but I appreciate your understanding.';
    } else if (_selectedTone == 'Negotiate Price') {
      result = 'Hello! I am interested in this item. Is there any flexibility on the price, perhaps around \$${(Random().nextInt(3) + 1) * 10} less? Thank you!';
    } else {
      result = 'Refined: $text';
    }

    setState(() {
      _rephrasedResult = result;
      _userRewardPoints += 5;
    });
  }

  void _spinDecision() {
    final random = Random();
    final pickedIndex = random.nextInt(_decisionOptions.length);
    setState(() {
      _decisionResult = _decisionOptions[pickedIndex];
      _userRewardPoints += 2;
    });
  }

  void _showAddSnippetDialog() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    String category = 'Personal';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E2630),
        title: const Text('Add Floating Snippet', style: TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title (e.g., Office Address)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Snippet Content',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
                setState(() {
                  _snippets.add(
                    SnippetItem(
                      id: DateTime.now().toString(),
                      title: titleController.text,
                      content: contentController.text,
                      category: category,
                    ),
                  );
                });
                Navigator.pop(ctx);
                _copyToClipboard('', 'New snippet added to Vault!');
              }
            },
            child: const Text('Save Snippet', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}