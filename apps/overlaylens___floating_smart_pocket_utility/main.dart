import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const OverlayLensApp());
}

class OverlayLensApp extends StatelessWidget {
  const OverlayLensApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OverlayLens',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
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
  int _currentIndex = 0;
  bool _isOverlayEnabled = true;
  
  // Floating Bubble Position
  Offset _bubblePosition = const Offset(20, 200);
  bool _isBubbleExpanded = false;

  // Usage Stats (Engagement Hook)
  int _actionsPerformed = 14;
  int _activeMinutesToday = 28;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Main Navigation Content
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex,
                    children: [
                      _buildDashboardTab(),
                      const TextCleanerTab(),
                      const QuickSplitterTab(),
                      const SnippetVaultTab(),
                      const ScreenRulerTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Simulated Interactive Floating Overlay Bubble
          if (_isOverlayEnabled)
            Positioned(
              left: _bubblePosition.dx,
              top: _bubblePosition.dy,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    double newX = _bubblePosition.dx + details.delta.dx;
                    double newY = _bubblePosition.dy + details.delta.dy;
                    
                    // Clamp to screen edges
                    newX = newX.clamp(10.0, size.width - 70.0);
                    newY = newY.clamp(50.0, size.height - 120.0);
                    
                    _bubblePosition = Offset(newX, newY);
                  });
                },
                onTap: () {
                  setState(() {
                    _isBubbleExpanded = !_isBubbleExpanded;
                  });
                },
                child: Material(
                  elevation: 8,
                  shape: const CircleBorder(),
                  color: Colors.indigo,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.indigo, Colors.blueAccent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Icon(
                      _isBubbleExpanded ? Icons.close : Icons.widgets,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),

          // Floating Bubble Expanded Quick Menu
          if (_isOverlayEnabled && _isBubbleExpanded)
            Positioned(
              left: (_bubblePosition.dx > size.width / 2)
                  ? _bubblePosition.dx - 180
                  : _bubblePosition.dx + 60,
              top: _bubblePosition.dy,
              child: Material(
                elevation: 10,
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
                child: Container(
                  width: 180,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.indigo.shade100),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Floating HUD',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.indigo,
                        ),
                      ),
                      const Divider(height: 12),
                      _buildOverlayQuickAction(
                        icon: Icons.cleaning_services,
                        label: 'Clean Text',
                        onTap: () {
                          setState(() {
                            _currentIndex = 1;
                            _isBubbleExpanded = false;
                          });
                        },
                      ),
                      _buildOverlayQuickAction(
                        icon: Icons.calculate,
                        label: 'Split Bill',
                        onTap: () {
                          setState(() {
                            _currentIndex = 2;
                            _isBubbleExpanded = false;
                          });
                        },
                      ),
                      _buildOverlayQuickAction(
                        icon: Icons.difference,
                        label: 'Ruler Tool',
                        onTap: () {
                          setState(() {
                            _currentIndex = 4;
                            _isBubbleExpanded = false;
                          });
                        },
                      ),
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
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.content_paste_go), label: 'Clean Text'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Quick Split'),
          BottomNavigationBarItem(icon: Icon(Icons.folder_special), label: 'Snippets'),
          BottomNavigationBarItem(icon: Icon(Icons.straighten), label: 'Ruler'),
        ],
      ),
    );
  }

  Widget _buildOverlayQuickAction({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.indigo),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.layers, color: Colors.indigo, size: 24),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'OverlayLens',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  'Ambient Pocket Utility Hub',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Row(
            children: [
              const Text(
                'HUD Bubble',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              Switch(
                value: _isOverlayEnabled,
                onChanged: (val) {
                  setState(() {
                    _isOverlayEnabled = val;
                  });
                },
                activeColor: Colors.indigo,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Active Banner Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.indigo, Colors.blueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Flexible(
                      child: Text(
                        'System Overlay Status: ACTIVE',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white70,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.bolt, color: Colors.amber, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Ready',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Drag the floating HUD icon anywhere on screen to trigger instant text cleaning, calculations, or notes over any app.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // User Engagement & Retention Stats
          const Text(
            'Daily Utility Performance',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'Actions Saved',
                  value: '$_actionsPerformed',
                  icon: Icons.check_circle_outline,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'Active Time',
                  value: '$_activeMinutesToday min',
                  icon: Icons.schedule,
                  color: Colors.amber.shade800,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Quick Launch Hub
          const Text(
            'Instant Pocket Tools',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          _buildToolTile(
            icon: Icons.cleaning_services,
            color: Colors.deepPurple,
            title: 'URL Tracking & Text Cleaner',
            subtitle: 'Strip affiliate tags, clean formatting, extract phones & emails.',
            onTap: () => setState(() => _currentIndex = 1),
          ),
          _buildToolTile(
            icon: Icons.calculate,
            color: Colors.teal,
            title: 'Smart Micro Bill & Tip Splitter',
            subtitle: 'Calculate exact shares, tips, and instant summary messages.',
            onTap: () => setState(() => _currentIndex = 2),
          ),
          _buildToolTile(
            icon: Icons.folder_special,
            color: Colors.orange,
            title: 'Quick Snippets & Address Vault',
            subtitle: '1-Tap fast copy for bank accounts, emails, and templates.',
            onTap: () => setState(() => _currentIndex = 3),
          ),
          _buildToolTile(
            icon: Icons.straighten,
            color: Colors.blue,
            title: 'On-Screen Calibrated Ruler',
            subtitle: 'Measure small physical objects directly against your display.',
            onTap: () => setState(() => _currentIndex = 4),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          FittedBox(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildToolTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile,
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
    );
  }
}

// ==========================================
// TAB 1: Smart Text & URL Cleaner Tool
// ==========================================
class TextCleanerTab extends StatefulWidget {
  const TextCleanerTab({Key? key}) : super(key: key);

  @override
  State<TextCleanerTab> createState() => _TextCleanerTabState();
}

class _TextCleanerTabState extends State<TextCleanerTab> {
  final TextEditingController _inputController = TextEditingController();
  String _cleanedOutput = '';
  String _detectedInfo = '';

  void _cleanText() {
    String text = _inputController.text;
    if (text.isEmpty) return;

    // Remove URL tracking parameters like ?utm_source=... or &fbclid=...
    String cleaned = text.replaceAll(RegExp(r'(\?|&)(utm_[^&]+|fbclid=[^&]+|gclid=[^&]+)'), '');
    
    // Normalize excessive spaces
    cleaned = cleaned.replaceAll(RegExp(r'[ \t]+'), ' ').trim();

    // Find extracted phone numbers / emails
    final emailRegex = RegExp(r'[a-zA-Z0-9.\_%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}');
    final phoneRegex = RegExp(r'\+?[0-9]{8,15}');

    final emails = emailRegex.allMatches(text).map((m) => m.group(0)).toList();
    final phones = phoneRegex.allMatches(text).map((m) => m.group(0)).toList();

    StringBuffer infoBuffer = StringBuffer();
    if (emails.isNotEmpty) {
      infoBuffer.writeln('Extracted Emails: ${emails.join(", ")}');
    }
    if (phones.isNotEmpty) {
      infoBuffer.writeln('Extracted Phones: ${phones.join(", ")}');
    }

    setState(() {
      _cleanedOutput = cleaned;
      _detectedInfo = infoBuffer.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Clipboard & URL Cleaner',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Paste any link or dirty text to strip tracking tags, cleanup spacing, or extract contacts.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _inputController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Paste link or raw text here...',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _cleanText,
                  icon: const Icon(Icons.auto_fix_high),
                  label: const Text('Clean & Analyze'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  _inputController.clear();
                  setState(() {
                    _cleanedOutput = '';
                    _detectedInfo = '';
                  });
                },
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Clear',
              ),
            ],
          ),

          if (_cleanedOutput.isNotEmpty) ...[
            const SizedBox(height: 20),
            const Text(
              'Cleaned Result:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: SelectableText(
                _cleanedOutput,
                style: const TextStyle(fontSize: 13, height: 1.4),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: _cleanedOutput));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Cleaned text copied to clipboard!')),
                  );
                },
                icon: const Icon(Icons.copy, size: 16),
                label: const Text('Copy Cleaned Text'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],

          if (_detectedInfo.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Text(
                _detectedInfo,
                style: const TextStyle(fontSize: 12, color: Colors.black87),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ==========================================
// TAB 2: Quick Bill & Tip Splitter
// ==========================================
class QuickSplitterTab extends StatefulWidget {
  const QuickSplitterTab({Key? key}) : super(key: key);

  @override
  State<QuickSplitterTab> createState() => _QuickSplitterTabState();
}

class _QuickSplitterTabState extends State<QuickSplitterTab> {
  final TextEditingController _amountController = TextEditingController(text: '45.00');
  double _tipPercentage = 10.0;
  int _peopleCount = 3;

  @override
  Widget build(BuildContext context) {
    double totalAmount = double.tryParse(_amountController.text) ?? 0.0;
    double tipAmount = totalAmount * (_tipPercentage / 100);
    double grandTotal = totalAmount + tipAmount;
    double perPerson = _peopleCount > 0 ? grandTotal / _peopleCount : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Instant Bill & Tip Splitter',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Calculate micro-splits during dining or outings and share summary instantly.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (val) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: 'Total Bill Amount',
                      prefixText: '\$ ',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tip Percentage: ${_tipPercentage.toInt()}%',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        '+\$${tipAmount.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Slider(
                    value: _tipPercentage,
                    min: 0,
                    max: 30,
                    divisions: 6,
                    activeColor: Colors.indigo,
                    onChanged: (val) => setState(() => _tipPercentage = val),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Number of People:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: _peopleCount > 1
                                ? () => setState(() => _peopleCount--)
                                : null,
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text(
                            '$_peopleCount',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            onPressed: () => setState(() => _peopleCount++),
                            icon: const Icon(Icons.add_circle_outline),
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

          // Result Summary Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.indigo.shade100),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Grand Total (incl. Tip):', style: TextStyle(fontSize: 13)),
                    Text(
                      '\$${grandTotal.toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                const Divider(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Each Person Pays:',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                String summary =
                    'Bill Share: Total \$${grandTotal.toStringAsFixed(2)} split among $_peopleCount people = \$${perPerson.toStringAsFixed(2)} each.';
                Clipboard.setData(ClipboardData(text: summary));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Split summary copied for sharing!')),
                );
              },
              icon: const Icon(Icons.share, size: 18),
              label: const Text('Copy Shareable Summary'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// TAB 3: Quick Snippets & Address Vault
// ==========================================
class SnippetVaultTab extends StatefulWidget {
  const SnippetVaultTab({Key? key}) : super(key: key);

  @override
  State<SnippetVaultTab> createState() => _SnippetVaultTabState();
}

class _SnippetVaultTabState extends State<SnippetVaultTab> {
  final List<Map<String, String>> _snippets = [
    {
      'title': 'Home Delivery Address',
      'content': '742 Evergreen Terrace, Sector 4, Highrise Apartments, NY 10001',
    },
    {
      'title': 'Bank Account Quick Info',
      'content': 'Bank: Global Trust | Acc: 4092-8819-0021 | IFSC/Routing: GTB00912',
    },
    {
      'title': 'Standard Email Reply',
      'content': 'Hi! Thanks for reaching out. I have received your message and will get back to you shortly.',
    },
  ];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  void _addSnippet() {
    if (_titleController.text.isEmpty || _contentController.text.isEmpty) return;
    setState(() {
      _snippets.add({
        'title': _titleController.text.trim(),
        'content': _contentController.text.trim(),
      });
      _titleController.clear();
      _contentController.clear();
    });
    Navigator.of(context).pop();
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Quick Snippet'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title (e.g., Work Address)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _contentController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Content / Text Snippet',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: _addSnippet,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
            child: const Text('Save Snippet'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        backgroundColor: Colors.indigo,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('New Snippet', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quick Snippets Vault',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Store frequently used addresses, accounts, or templates for 1-tap floating copy.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _snippets.length,
              itemBuilder: (context, index) {
                final item = _snippets[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                item['title'] ?? '',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 18, color: Colors.grey),
                              onPressed: () {
                                setState(() {
                                  _snippets.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['content'] ?? '',
                          style: TextStyle(fontSize: 13, color: Colors.grey.shade800),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: item['content'] ?? ''));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('${item['title']} copied to clipboard!')),
                              );
                            },
                            icon: const Icon(Icons.content_copy, size: 14),
                            label: const Text('1-Tap Copy'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.indigo.shade50,
                              foregroundColor: Colors.indigo,
                              elevation: 0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TAB 4: Calibrated Screen Ruler Tool
// ==========================================
class ScreenRulerTab extends StatefulWidget {
  const ScreenRulerTab({Key? key}) : super(key: key);

  @override
  State<ScreenRulerTab> createState() => _ScreenRulerTabState();
}

class _ScreenRulerTabState extends State<ScreenRulerTab> {
  double _dragWidth = 150.0;

  @override
  Widget build(BuildContext context) {
    // Standard estimation: ~160 logical pixels per inch on standard devices
    double inches = _dragWidth / 160.0;
    double centimeters = inches * 2.54;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Interactive Screen Ruler',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Place physical micro items (keys, cards, coins) on screen to measure.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Ruler Display Area
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text('Centimeters', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        Text(
                          '${centimeters.toStringAsFixed(1)} cm',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('Inches', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        Text(
                          '${inches.toStringAsFixed(2)} in',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Interactive Measurer Box
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      setState(() {
                        _dragWidth = (_dragWidth + details.delta.dx).clamp(40.0, 300.0);
                      });
                    },
                    child: Container(
                      width: _dragWidth,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade100,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                        border: Border.all(color: Colors.indigo, width: 2),
                      ),
                      child: Stack(
                        children: [
                          const Positioned(
                            right: 8,
                            top: 28,
                            child: Icon(Icons.drag_handle, color: Colors.indigo),
                          ),
                          Positioned(
                            left: 8,
                            bottom: 8,
                            child: Text(
                              '${_dragWidth.toInt()} px',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.indigo),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  '<- Drag the right edge of the blue box to match item length ->',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}