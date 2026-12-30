import 'package:flutter/material.dart';

void main() {
  runApp(const SnapPulseApp());
}

class SnapPulseApp extends StatelessWidget {
  const SnapPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnapPulse Assistant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFAFAFAF),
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

  // Global State for Snippets Vault
  final List<Map<String, String>> _savedSnippets = [
    {
      'title': 'Home Address',
      'content': '124 Palm Avenue, Suite 4B, Metro City',
      'tag': 'Address',
    },
    {
      'title': 'Guest Wi-Fi Pass',
      'content': 'SecureWiFi_2025!#Pass',
      'tag': 'Tech',
    },
    {
      'title': 'Bank Account Swift',
      'content': 'ACC: 9988-2211-0041 | SWIFT: METROUS33',
      'tag': 'Finance',
    },
  ];

  void _addSnippet(String title, String content, String tag) {
    setState(() {
      _savedSnippets.insert(0, {
        'title': title.isEmpty ? 'Quick Note' : title,
        'content': content,
        'tag': tag.isEmpty ? 'General' : tag,
      });
    });
  }

  void _removeSnippet(int index) {
    setState(() {
      _savedSnippets.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      LinkCleanerPage(
        onSaveToVault: (cleanedUrl) {
          _addSnippet('Cleaned Link', cleanedUrl, 'Links');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Saved cleaned link to Vault!')),
          );
        },
      ),
      TextStylistPage(
        onSaveToVault: (styledText) {
          _addSnippet('Styled Chat Text', styledText, 'Text');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Saved styled text to Vault!')),
          );
        },
      ),
      PriceExtractorPage(
        onSaveToVault: (summaryText) {
          _addSnippet('Cost Breakdown', summaryText, 'Finance');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Saved cost breakdown to Vault!')),
          );
        },
      ),
      FloatingHudVaultPage(
        snippets: _savedSnippets,
        onDeleteSnippet: _removeSnippet,
        onAddSnippet: _addSnippet,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 2,
        title: Row(
          children: const [
            Icon(Icons.bolt, color: Colors.amber, size: 28),
            SizedBox(width: 8),
            Text(
              'SnapPulse Assistant',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 19,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () => _showAboutDialog(context),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey.shade600,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.cleaning_services),
            label: 'Link Cleaner',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Text Stylist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Price Splitter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Vault & HUD',
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('About SnapPulse Assistant'),
        content: const SingleChildScrollView(
          child: Text(
            'SnapPulse is designed to sit alongside your daily mobile routine. Clean tracking URLs, format messaging text, extract numbers from receipts, and access dynamic pinned clipboard vault items effortlessly.',
            style: TextStyle(fontSize: 14),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

// ================= TAB 1: LINK CLEANER =================
class LinkCleanerPage extends StatefulWidget {
  final Function(String) onSaveToVault;

  const LinkCleanerPage({super.key, required this.onSaveToVault});

  @override
  State<LinkCleanerPage> createState() => _LinkCleanerPageState();
}

class _LinkCleanerPageState extends State<LinkCleanerPage> {
  final TextEditingController _urlController = TextEditingController();
  String _cleanedUrl = '';
  int _removedParamsCount = 0;
  bool _autoCopy = true;

  void _cleanLink() {
    final rawText = _urlController.text.trim();
    if (rawText.isEmpty) {
      setState(() {
        _cleanedUrl = '';
        _removedParamsCount = 0;
      });
      return;
    }

    try {
      final uri = Uri.parse(rawText);
      if (!uri.hasQuery) {
        setState(() {
          _cleanedUrl = rawText;
          _removedParamsCount = 0;
        });
        return;
      }

      final Map<String, String> queryParams = Map.from(uri.queryParameters);
      final initialCount = queryParams.length;

      // Filter out tracking parameters
      queryParams.removeWhere((key, value) {
        final lowerKey = key.toLowerCase();
        return lowerKey.startsWith('utm_') ||
            lowerKey.startsWith('fbclid') ||
            lowerKey.startsWith('gclid') ||
            lowerKey.startsWith('igshid') ||
            lowerKey == 'ref' ||
            lowerKey == 'source';
      });

      final cleanedUri = uri.replace(queryParameters: queryParams.isEmpty ? null : queryParams);
      final result = cleanedUri.toString();

      setState(() {
        _cleanedUrl = result;
        _removedParamsCount = initialCount - queryParams.length;
      });

      if (_autoCopy && result.isNotEmpty) {
        _copyToClipboard(result);
      }
    } catch (e) {
      // Fallback simple regex cleaning if Uri parse fails
      String fallback = rawText.replaceAll(RegExp(r'(\?|&)(utm_[^&]+|fbclid=[^&]+|gclid=[^&]+)'), '');
      setState(() {
        _cleanedUrl = fallback;
        _removedParamsCount = 1;
      });
    }
  }

  void _copyToClipboard(String text) {
    // Clipboard interaction feedback snippet
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied: ${text.length > 30 ? "${text.substring(0, 30)}..." : text}'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.teal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Card
          Card(
            color: Colors.indigo.shade50,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.indigo.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined, color: Colors.indigo, size: 36),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Smart Link Sanitizer',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.indigo),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Strips junk tracking tags (utm_, fbclid, igshid) before sharing links!',
                          style: TextStyle(fontSize: 12, color: Colors.black87),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Input Box
          TextField(
            controller: _urlController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Paste messy website link here...\ne.g. https://shop.com/item?utm_source=fb&fbclid=98765',
              labelText: 'Raw URL Link',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _urlController.clear();
                  setState(() => _cleanedUrl = '');
                },
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Toggle Auto copy
          Row(
            children: [
              Switch(
                value: _autoCopy,
                activeColor: Colors.indigo,
                onChanged: (val) => setState(() => _autoCopy = val),
              ),
              const Expanded(
                child: Text(
                  'Auto-copy cleaned link immediately',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Action Button
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: _cleanLink,
            icon: const Icon(Icons.cleaning_services),
            label: const Text('Clean & Strip Tracking Tags', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20),

          // Output Container
          if (_cleanedUrl.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade400, width: 1.5),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 20),
                      const SizedBox(width: 6),
                      Text(
                        'Clean Link Ready ($_removedParamsCount tracker removed)',
                        style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SelectableText(
                    _cleanedUrl,
                    style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500),
                  ),
                  const Divider(height: 24),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                        onPressed: () => _copyToClipboard(_cleanedUrl),
                        icon: const Icon(Icons.copy, size: 16),
                        label: const Text('Copy Clean Link'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => widget.onSaveToVault(_cleanedUrl),
                        icon: const Icon(Icons.bookmark_add, size: 16),
                        label: const Text('Save to Vault'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ================= TAB 2: TEXT STYLIST =================
class TextStylistPage extends StatefulWidget {
  final Function(String) onSaveToVault;

  const TextStylistPage({super.key, required this.onSaveToVault});

  @override
  State<TextStylistPage> createState() => _TextStylistPageState();
}

class _TextStylistPageState extends State<TextStylistPage> {
  final TextEditingController _textController = TextEditingController();

  String _transformText(String text, String mode) {
    if (text.isEmpty) return '';
    switch (mode) {
      case 'WA_BOLD':
        return '*$text*';
      case 'WA_ITALIC':
        return '_${text}_';
      case 'WA_MONO':
        return '```$text```';
      case 'WA_STRIKE':
        return '~$text~';
      case 'BOXED':
        return '[ $text ]';
      case 'UPPER':
        return text.toUpperCase();
      case 'SPACED':
        return text.split('').join(' ');
      case 'QUOTE':
        return '> "$text"';
      default:
        return text;
    }
  }

  void _applyQuickTemplate(String tpl) {
    _textController.text = tpl;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final rawText = _textController.text;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Card
          Card(
            color: Colors.purple.shade50,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.purple.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                children: [
                  const Icon(Icons.style, color: Colors.purple, size: 36),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Chat Text Stylist & Formatter',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.purple),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Instantly style text for WhatsApp, Telegram & Instagram.',
                          style: TextStyle(fontSize: 12, color: Colors.black87),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Dynamic Preset Templates
          const Text('Quick Message Starters:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildTemplateChip('On my way! 🏃'),
                _buildTemplateChip('Please call when free 📞'),
                _buildTemplateChip('Here is my bank account details:'),
                _buildTemplateChip('Meeting confirmed at 4:00 PM 🕒'),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Input Text
          TextField(
            controller: _textController,
            maxLines: 3,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Type your message here...',
              labelText: 'Message Input',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _textController.clear();
                  setState(() {});
                },
              ),
            ),
          ),
          const SizedBox(height: 16),

          const Text('Styled Variations (Tap to Copy):', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 10),

          // Styled Variants List
          _buildStyleCard('WhatsApp Bold', _transformText(rawText, 'WA_BOLD')),
          _buildStyleCard('WhatsApp Italic', _transformText(rawText, 'WA_ITALIC')),
          _buildStyleCard('WhatsApp Monospace', _transformText(rawText, 'WA_MONO')),
          _buildStyleCard('WhatsApp Strikethrough', _transformText(rawText, 'WA_STRIKE')),
          _buildStyleCard('Enclosed Frame', _transformText(rawText, 'BOXED')),
          _buildStyleCard('Spaced Out Accent', _transformText(rawText, 'SPACED')),
          _buildStyleCard('Smart Quote Format', _transformText(rawText, 'QUOTE')),
        ],
      ),
    );
  }

  Widget _buildTemplateChip(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      child: ActionChip(
        label: Text(text, style: const TextStyle(fontSize: 12)),
        backgroundColor: Colors.white,
        side: BorderSide(color: Colors.grey.shade300),
        onPressed: () => _applyQuickTemplate(text),
      ),
    );
  }

  Widget _buildStyleCard(String title, String output) {
    if (output.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
          const SizedBox(height: 4),
          SelectableText(
            output,
            style: const TextStyle(fontSize: 14, color: Colors.black),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                onPressed: () {
                  widget.onSaveToVault(output);
                },
                icon: const Icon(Icons.bookmark_add, size: 16, color: Colors.indigo),
                label: const Text('Vault', style: TextStyle(fontSize: 12, color: Colors.indigo)),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple.shade600,
                  foregroundColor: Colors.white,
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Copied formatted text!'), backgroundColor: Colors.purple),
                  );
                },
                icon: const Icon(Icons.copy, size: 14),
                label: const Text('Copy', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ================= TAB 3: PRICE EXTRACTOR & SPLITTER =================
class PriceExtractorPage extends StatefulWidget {
  final Function(String) onSaveToVault;

  const PriceExtractorPage({super.key, required this.onSaveToVault});

  @override
  State<PriceExtractorPage> createState() => _PriceExtractorPageState();
}

class _PriceExtractorPageState extends State<PriceExtractorPage> {
  final TextEditingController _rawTextController = TextEditingController();
  List<double> _extractedPrices = [];
  double _splitPeople = 2;
  double _tipPercentage = 10;
  double _discountPercentage = 0;

  void _parsePrices() {
    final text = _rawTextController.text;
    if (text.isEmpty) {
      setState(() => _extractedPrices = []);
      return;
    }

    // Matches numbers with dollar signs or plain currency numbers
    final RegExp priceRegex = RegExp(r'\$?\s*(\d+(\.\d{1,2})?)');
    final matches = priceRegex.allMatches(text);

    List<double> found = [];
    for (final match in matches) {
      final str = match.group(1);
      if (str != null) {
        final val = double.tryParse(str);
        if (val != null && val > 0 && val < 100000) {
          found.add(val);
        }
      }
    }

    setState(() {
      _extractedPrices = found;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double subtotal = _extractedPrices.fold(0.0, (sum, item) => sum + item);
    final double discountAmount = subtotal * (_discountPercentage / 100);
    final double afterDiscount = subtotal - discountAmount;
    final double tipAmount = afterDiscount * (_tipPercentage / 100);
    final double grandTotal = afterDiscount + tipAmount;
    final double perPerson = _splitPeople > 0 ? grandTotal / _splitPeople : grandTotal;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Card(
            color: Colors.teal.shade50,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.teal.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                children: [
                  const Icon(Icons.receipt_long, color: Colors.teal, size: 36),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Smart Price & Receipt Extractor',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.teal),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Paste receipt notes or chat messages to extract amounts & calculate splits!',
                          style: TextStyle(fontSize: 12, color: Colors.black87),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Raw Input Area
          TextField(
            controller: _rawTextController,
            maxLines: 3,
            onChanged: (_) => _parsePrices(),
            decoration: InputDecoration(
              hintText: 'Paste receipt text...\ne.g. Pizza \$24.50, Drinks \$8.00, Dessert \$12.00',
              labelText: 'Paste Receipt / Bill Text',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _rawTextController.clear();
                  _parsePrices();
                },
              ),
            ),
          ),
          const SizedBox(height: 16),

          if (_extractedPrices.isNotEmpty) ...[
            // Extracted Chips
            const Text('Detected Amounts:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: _extractedPrices
                  .map((p) => Chip(
                        avatar: const Icon(Icons.attach_money, size: 16, color: Colors.teal),
                        label: Text('\$${p.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        backgroundColor: Colors.white,
                        side: BorderSide(color: Colors.teal.shade300),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 16),

            // Adjustments Section
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Calculation Adjustments', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 10),

                    // Split among people
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Split People: ${_splitPeople.toInt()}'),
                        Slider(
                          value: _splitPeople,
                          min: 1,
                          max: 12,
                          divisions: 11,
                          label: '${_splitPeople.toInt()} people',
                          activeColor: Colors.teal,
                          onChanged: (val) => setState(() => _splitPeople = val),
                        ),
                      ],
                    ),

                    // Tip Slider
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Tip / Tax: ${_tipPercentage.toInt()}%'),
                        Slider(
                          value: _tipPercentage,
                          min: 0,
                          max: 30,
                          divisions: 6,
                          label: '${_tipPercentage.toInt()}%',
                          activeColor: Colors.teal,
                          onChanged: (val) => setState(() => _tipPercentage = val),
                        ),
                      ],
                    ),

                    // Discount Slider
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Discount: ${_discountPercentage.toInt()}%'),
                        Slider(
                          value: _discountPercentage,
                          min: 0,
                          max: 50,
                          divisions: 10,
                          label: '${_discountPercentage.toInt()}%',
                          activeColor: Colors.teal,
                          onChanged: (val) => setState(() => _discountPercentage = val),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Calculated Summary Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal.shade700,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Subtotal:', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      Text('\$${subtotal.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Grand Total (with Tip/Discount):', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      Text('\$${grandTotal.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                  const Divider(color: Colors.white70, height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('EACH PERSON PAYS:', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 14)),
                      Text(
                        '\$${perPerson.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.teal.shade900,
                      minimumSize: const Size.fromHeight(40),
                    ),
                    onPressed: () {
                      final summary = 'Bill Breakdown: Total \$${grandTotal.toStringAsFixed(2)} | ${_splitPeople.toInt()} People -> \$${perPerson.toStringAsFixed(2)} each';
                      widget.onSaveToVault(summary);
                    },
                    icon: const Icon(Icons.bookmark_add, size: 18),
                    label: const Text('Save Split Summary to Vault'),
                  ),
                ],
              ),
            ),
          ] else ...[
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 30),
                child: Text(
                  'Enter or paste text above containing numbers to extract bill details.',
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ================= TAB 4: FLOATING HUD & VAULT =================
class FloatingHudVaultPage extends StatefulWidget {
  final List<Map<String, String>> snippets;
  final Function(int) onDeleteSnippet;
  final Function(String, String, String) onAddSnippet;

  const FloatingHudVaultPage({
    super.key,
    required this.snippets,
    required this.onDeleteSnippet,
    required this.onAddSnippet,
  });

  @override
  State<FloatingHudVaultPage> createState() => _FloatingHudVaultPageState();
}

class _FloatingHudVaultPageState extends State<FloatingHudVaultPage> {
  bool _overlayPermissionEnabled = true;
  bool _notificationStatusEnabled = true;

  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _contentCtrl = TextEditingController();
  final TextEditingController _tagCtrl = TextEditingController();

  void _showAddSnippetDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Transient Snippet'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Title (e.g. WiFi Key)'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _contentCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Content / Text to copy'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _tagCtrl,
                decoration: const InputDecoration(labelText: 'Tag (e.g. Passwords, Home, Work)'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
            onPressed: () {
              if (_contentCtrl.text.isNotEmpty) {
                widget.onAddSnippet(_titleCtrl.text, _contentCtrl.text, _tagCtrl.text);
                _titleCtrl.clear();
                _contentCtrl.clear();
                _tagCtrl.clear();
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add Snippet'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Simulated System Floating Overlay Bar
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.layers, color: Colors.indigo),
                          SizedBox(width: 8),
                          Text(
                            'Floating Overlay Assistant (HUD)',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ],
                      ),
                      Switch(
                        value: _overlayPermissionEnabled,
                        activeColor: Colors.indigo,
                        onChanged: (val) => setState(() => _overlayPermissionEnabled = val),
                      ),
                    ],
                  ),
                  const Text(
                    'Simulates displaying a persistent interactive bubble on top of other apps.',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  if (_overlayPermissionEnabled) ...[
                    const SizedBox(height: 12),
                    // Floating Bar Simulation Box
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade900,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, offset: const Offset(0, 3)),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.amber,
                                child: Icon(Icons.bolt, size: 16, color: Colors.black),
                              ),
                              SizedBox(width: 8),
                              Text(
                                'SnapPulse Dynamic Widget Active',
                                style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.content_copy, color: Colors.white, size: 18),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Quick copied last vault item from Floating HUD!')),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Notification Status Bar Simulation Toggle
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Persistent Status Notification', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        SizedBox(height: 2),
                        Text('Pin top snippet to system notification shade for 1-tap copy.', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Switch(
                    value: _notificationStatusEnabled,
                    activeColor: Colors.teal,
                    onChanged: (val) => setState(() => _notificationStatusEnabled = val),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Snippet Vault Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Snippet Vault (Transient Notes)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                onPressed: _showAddSnippetDialog,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add Snippet'),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Snippets List
          if (widget.snippets.isEmpty) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text('Vault is empty. Add quick text snippets for fast access!'),
              ),
            ),
          ] else ...[
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.snippets.length,
              itemBuilder: (ctx, idx) {
                final item = widget.snippets[idx];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  elevation: 1,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item['title'] ?? 'Snippet',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.indigo.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item['tag'] ?? 'General',
                            style: const TextStyle(fontSize: 10, color: Colors.indigo, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        item['content'] ?? '',
                        style: const TextStyle(fontSize: 13, color: Colors.black87),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.copy, color: Colors.teal, size: 20),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Copied: ${item['title']}'), backgroundColor: Colors.teal),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                          onPressed: () => widget.onDeleteSnippet(idx),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}