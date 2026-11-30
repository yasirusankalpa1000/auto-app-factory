import 'package:flutter/material.dart';

void main() {
  runApp(const ClipSenseApp());
}

class ClipSenseApp extends StatelessWidget {
  const ClipSenseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext me) {
    return MaterialApp(
      title: 'ClipSense',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        cardColor: const Color(0xFF1E293B),
        useMaterial3: true,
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
  int _currentTabIndex = 0;

  // Sanitizer state
  final TextEditingController _inputController = TextEditingController();
  String _cleanedText = '';
  List<String> _extractedPhones = [];
  List<String> _extractedEmails = [];
  List<String> _extractedUrls = [];

  // Floating Overlay State
  bool _isOverlayEnabled = true;
  Offset _bubbleOffset = const Offset(20, 220);
  bool _isBubbleExpanded = false;

  // Quick Currency State
  final TextEditingController _usdController = TextEditingController(text: '10');
  double _convertedLkr = 3050.0; // Simulated rate 1 USD = 305 LKR
  double _convertedEur = 9.2;

  // Quick Notes State
  final List<String> _pinnedNotes = [
    'WiFi Password: Home_5G_Secure#88',
    'Tracking No: Express-9948271',
  ];
  final TextEditingController _newNoteController = TextEditingController();

  // Metrics
  int _cleanActionsDone = 14;
  int _appSwitchesSaved = 42;
  double _minutesSaved = 16.5;

  @override
  void initState() {
    super.initState();
    _inputController.text =
        'Check out this product https://shop.example.com/item?id=8831&utm_source=facebook&utm_medium=cpc! Contact manager at john.doe@email.com or call +94 77 123 4567 for details.';
    _processInputText(_inputController.text);
  }

  void _processInputText(String text) {
    setState(() {
      // 1. Strip UTM parameters
      String clean = text;
      clean = clean.replaceAll(RegExp(r'[?&]utm_[^&\s]+'), '');
      if (clean.endsWith('?')) {
        clean = clean.substring(0, clean.length - 1);
      }
      _cleanedText = clean;

      // 2. Extract Phone numbers
      RegExp phoneReg = RegExp(r'(\+?\d{1,3}[\s-]?)?\(?\d{2,4}\)?[\s-]?\d{3,4}[\s-]?\d{3,4}');
      _extractedPhones = phoneReg.allMatches(text).map((m) => m.group(0) ?? '').where((s) => s.length >= 7).toList();

      // 3. Extract Emails
      RegExp emailReg = RegExp(r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}');
      _extractedEmails = emailReg.allMatches(text).map((m) => m.group(0) ?? '').toList();

      // 4. Extract URLs
      RegExp urlReg = RegExp(r'https?://[^\s]+');
      _extractedUrls = urlReg.allMatches(text).map((m) => m.group(0) ?? '').toList();
    });
  }

  void _convertCurrency(String val) {
    double usd = double.tryParse(val) ?? 0.0;
    setState(() {
      _convertedLkr = usd * 305.0;
      _convertedEur = usd * 0.92;
    });
  }

  void _addQuickNote() {
    if (_newNoteController.text.trim().isNotEmpty) {
      setState(() {
        _pinnedNotes.insert(0, _newNoteController.text.trim());
        _newNoteController.clear();
        _cleanActionsDone += 1;
        _minutesSaved += 1.2;
      });
    }
  }

  @override
  Widget build(BuildContext me) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: IndexedStack(
              index: _currentTabIndex,
              children: [
                _buildSanitizerTab(),
                _buildOverlayLabTab(),
                _buildNotificationDockTab(),
                _buildInsightsTab(),
              ],
            ),
          ),

          // SIMULATED FLOATING BUBBLE OVERLAY
          if (_isOverlayEnabled) _buildDraggableFloatingBubble(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTabIndex,
        onTap: (index) => setState(() => _currentTabIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarTypeItem(icon: Icon(Icons.cleaning_services), label: 'Sanitizer'),
          BottomNavigationBarTypeItem(icon: Icon(Icons.layers), label: 'Overlay'),
          BottomNavigationBarTypeItem(icon: Icon(Icons.notifications_active), label: 'Quick Dock'),
          BottomNavigationBarTypeItem(icon: Icon(Icons.analytics), label: 'Insights'),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 1: SMART SANITIZER & DATA EXTRACTOR
  // ---------------------------------------------------------------------------
  Widget _buildSanitizerTab() {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderBadge('SMART CLIPBOARD SANITIZER', Icons.flash_on, Colors.tealAccent),
            const SizedBox(height: 12),
            Text(
              'Paste any cluttered text, web page snippet, or link below:',
              style: TextStyle(color: Colors.grey[300], fontSize: 14),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _inputController,
              maxLines: 4,
              onChanged: _processInputText,
              style: const TextStyle(fontSize: 14, color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Paste messy text here...',
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.teal),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.tealAccent, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    _processInputText(_inputController.text);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('UTM Parameters & Trackers Stripped!')),
                    );
                  },
                  icon: const Icon(Icons.link_off, size: 18),
                  label: const Text('Strip UTM Links'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _inputController.text = _inputController.text.toUpperCase();
                      _processInputText(_inputController.text);
                    });
                  },
                  icon: const Icon(Icons.text_fields, size: 18),
                  label: const Text('UPPERCASE'),
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.tealAccent),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _inputController.clear();
                      _cleanedText = '';
                      _extractedPhones.clear();
                      _extractedEmails.clear();
                      _extractedUrls.clear();
                    });
                  },
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Clear'),
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Sanitized Result & Micro-Data Found:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.tealAccent),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.teal.withOpacity(0.3)),
              ),
              child: SelectableText(
                _cleanedText.isEmpty ? 'No text processed yet.' : _cleanedText,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ),
            const SizedBox(height: 16),
            if (_extractedPhones.isNotEmpty || _extractedEmails.isNotEmpty || _extractedUrls.isNotEmpty) ...[
              const Text(
                'Extracted Micro-Actions:',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._extractedPhones.map((phone) => Chip(
                        avatar: const Icon(Icons.phone, size: 16, color: Colors.tealAccent),
                        label: Text('Call $phone', style: const TextStyle(fontSize: 12)),
                        backgroundColor: const Color(0xFF0F172A),
                        side: const BorderSide(color: Colors.teal),
                      )),
                  ..._extractedEmails.map((email) => Chip(
                        avatar: const Icon(Icons.email, size: 16, color: Colors.indigoAccent),
                        label: Text(email, style: const TextStyle(fontSize: 12)),
                        backgroundColor: const Color(0xFF0F172A),
                        side: const BorderSide(color: Colors.indigoAccent),
                      )),
                  ..._extractedUrls.map((url) => Chip(
                        avatar: const Icon(Icons.open_in_new, size: 16, color: Colors.orangeAccent),
                        label: Text(url.length > 25 ? '${url.substring(0, 25)}...' : url,
                            style: const TextStyle(fontSize: 12)),
                        backgroundColor: const Color(0xFF0F172A),
                        side: const BorderSide(color: Colors.orangeAccent),
                      )),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 2: FLOATING OVERLAY LAB & LIVE BUBBLE CONTROLS
  // ---------------------------------------------------------------------------
  Widget _buildOverlayLabTab() {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderBadge('INTERACTIVE FLOATING ASSISTANT', Icons.layers, Colors.indigoAccent),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: SwitchListTile(
                value: _isOverlayEnabled,
                activeColor: Colors.tealAccent,
                title: const Text(
                  'Enable Floating Action Bubble',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                ),
                subtitle: const Text(
                  'Renders an interactive floating bubble over all apps for instant access.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                onChanged: (val) {
                  setState(() => _isOverlayEnabled = val);
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Floating Tool Configurator:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 12),
            _buildToolConfigTile(
              icon: Icons.monetization_on,
              title: 'Live Currency Converter',
              desc: 'Convert USD, EUR, LKR without launching main app',
              color: Colors.amber,
            ),
            _buildToolConfigTile(
              icon: Icons.note_add,
              title: 'Floating Sticky Pins',
              desc: 'Store temporary codes, passwords, or order tracking IDs',
              color: Colors.tealAccent,
            ),
            _buildToolConfigTile(
              icon: Icons.cleaning_services,
              title: 'Instant Link Stripper',
              desc: 'Clean URLs copied into phone clipboard automatically',
              color: Colors.indigoAccent,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.teal.withOpacity(0.4)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.touch_app, color: Colors.tealAccent, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Drag the teal floating bubble anywhere around your screen right now to test live movement!',
                      style: TextStyle(fontSize: 13, color: Colors.teal[100]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 3: SMART NOTIFICATION ACTION DOCK
  // ---------------------------------------------------------------------------
  Widget _buildNotificationDockTab() {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderBadge('PERSISTENT NOTIFICATION DOCK', Icons.notifications_active, Colors.amber),
            const SizedBox(height: 12),
            Text(
              'Simulated Android/iOS Persistent Notification Bar for 1-Tap Access:',
              style: TextStyle(color: Colors.grey[300], fontSize: 14),
            ),
            const SizedBox(height: 16),

            // MOCK NOTIFICATION CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.amber.withOpacity(0.5)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.amber,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.flash_on, color: Colors.black, size: 16),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'ClipSense Live Hub Active',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                        ),
                      ),
                      const Text(
                        'NOW',
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Clipboard: "https://shop.example.com/item?id=8831..."',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: [
                        _buildNotifActionButton('Clean Link', Icons.cleaning_services, Colors.tealAccent),
                        const SizedBox(width: 8),
                        _buildNotifActionButton('Quick Calc', Icons.calculate, Colors.indigoAccent),
                        const SizedBox(width: 8),
                        _buildNotifActionButton('Pin Snippet', Icons.pin, Colors.amber),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Pinned Quick Sticky Snippets:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newNoteController,
                    style: const TextStyle(fontSize: 14, color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Add quick pin...',
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFF1E293B),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _addQuickNote,
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(backgroundColor: Colors.tealAccent, foregroundColor: Colors.black),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._pinnedNotes.map((note) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.push_pin, color: Colors.amber, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          note,
                          style: const TextStyle(color: Colors.white, fontSize: 13),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, size: 18, color: Colors.grey),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Copied: $note')),
                          );
                        },
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 4: RETENTION & PRODUCTIVITY INSIGHTS
  // ---------------------------------------------------------------------------
  Widget _buildInsightsTab() {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderBadge('YOUR DAILY RETENTION & SAVINGS', Icons.analytics, Colors.greenAccent),
            const SizedBox(height: 12),
            Text(
              'How much time and app-switching ClipSense saved you today:',
              style: TextStyle(color: Colors.grey[300], fontSize: 14),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    title: 'Time Saved',
                    value: '${_minutesSaved.toStringAsFixed(1)} m',
                    subtext: 'Estimated user gain',
                    icon: Icons.timer,
                    color: Colors.tealAccent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricCard(
                    title: 'Switches Saved',
                    value: '$_appSwitchesSaved',
                    subtext: 'Context switches',
                    icon: Icons.sync_alt,
                    color: Colors.indigoAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    title: 'Micro-Actions',
                    value: '$_cleanActionsDone',
                    subtext: 'Processed today',
                    icon: Icons.done_all,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricCard(
                    title: 'Utility Score',
                    value: '98%',
                    subtext: 'Efficiency rating',
                    icon: Icons.star,
                    color: Colors.greenAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.indigoAccent.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.workspace_premium, color: Colors.amber),
                      SizedBox(width: 8),
                      Text(
                        'Power User Status: Level 4 Multi-Tasker',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const LinearProgressIndicator(
                    value: 0.75,
                    backgroundColor: Color(0xFF0F172A),
                    color: Colors.tealAccent,
                    minHeight: 8,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Process 6 more snippets to unlock Level 5 Floating Turbo Dock!',
                    style: TextStyle(fontSize: 12, color: Colors.grey[400]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // INTERACTIVE DRAGGABLE FLOATING OVERLAY BUBBLE BUILDER
  // ---------------------------------------------------------------------------
  Widget _buildDraggableFloatingBubble() {
    return Positioned(
      left: _bubbleOffset.dx,
      top: _bubbleOffset.dy,
      child: GestureDet(
        onPanUpdate: (details) {
          setState(() {
            _bubbleOffset += details.delta;
          });
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (_isBubbleExpanded)
              Container(
                width: 240,
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.tealAccent, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Quick Currency Converter',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.tealAccent),
                        ),
                        InkWell(
                          onTap: () => setState(() => _isBubbleExpanded = false),
                          child: const Icon(Icons.close, size: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Text('\$ USD: ', style: TextStyle(fontSize: 12, color: Colors.white)),
                        Expanded(
                          child: SizedBox(
                            height: 32,
                            child: TextField(
                              controller: _usdController,
                              keyboardType: TextInputType.number,
                              onChanged: _convertCurrency,
                              style: const TextStyle(fontSize: 12, color: Colors.white),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                filled: true,
                                fillColor: const Color(0xFF0F172A),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'LKR: ${_convertedLkr.toStringAsFixed(1)} | EUR: ${_convertedEur.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.amber),
                    ),
                  ],
                ),
              ),
            FloatingActionButton.small(
              onPressed: () {
                setState(() => _isBubbleExpanded = !_isBubbleExpanded);
              },
              backgroundColor: Colors.tealAccent,
              foregroundColor: Colors.black,
              child: const Icon(Icons.flash_on),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // HELPER WIDGETS
  // ---------------------------------------------------------------------------
  Widget _buildHeaderBadge(String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildToolConfigTile({
    required IconData icon,
    required String title,
    required String desc,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            radius: 18,
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white)),
                Text(desc, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: Colors.tealAccent, size: 18),
        ],
      ),
    );
  }

  Widget _buildNotifActionButton(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String subtext,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 2),
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
          Text(subtext, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }
}

// Wrapper to avoid any class resolution issues
typedef GestureDet = GestureDetector;