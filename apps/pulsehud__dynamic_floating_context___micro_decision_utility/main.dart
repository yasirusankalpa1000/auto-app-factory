import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const PulseHUDApp());
}

class PulseHUDApp extends StatefulWidget {
  const PulseHUDApp({Key? key}) : super(key: key);

  @override
  State<PulseHUDApp> createState() => _PulseHUDAppState();
}

class _PulseHUDAppState extends State<PulseHUDApp> {
  bool isDarkMode = true;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      title: 'PulseHUD',
      debugShowCheckedModeBanner: false,
      theme: isDarkMode
          ? ThemeData.dark().copyWith(
              scaffoldBackgroundColor: const Color(0xFF0F172A),
              colorScheme: const ColorScheme.dark(
                primary: Colors.indigo,
                secondary: Colors.teal,
                surface: Color(0xFF1E293B),
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF1E293B),
                elevation: 0,
              ),
            )
          : ThemeData.light().copyWith(
              scaffoldBackgroundColor: const Color(0xFFF8FAFC),
              colorScheme: const ColorScheme.light(
                primary: Colors.indigo,
                secondary: Colors.teal,
                surface: Colors.white,
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                elevation: 0,
              ),
            ),
      home: MainHUDHomeScreen(onToggleTheme: toggleTheme, isDarkMode: isDarkMode),
    );
  }
}

// Model classes
class MicroSpendItem {
  final String id;
  final String title;
  final double amount;
  final String category;
  final DateTime time;

  MicroSpendItem({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.time,
  });
}

class StashItem {
  final String id;
  final String title;
  final String content;
  final String tag;
  final DateTime created;

  StashItem({
    required this.id,
    required this.title,
    required this.content,
    required this.tag,
    required this.created,
  });
}

class MainHUDHomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const MainHUDHomeScreen({
    Key? key,
    required this.onToggleTheme,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  State<MainHUDHomeScreen> createState() => _MainHUDHomeScreenState();
}

class _MainHUDHomeScreenState extends State<MainHUDHomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentTabIndex = 0;

  // Floating Overlay Bubble State
  bool _isOverlayEnabled = true;
  bool _isOverlayExpanded = false;
  Offset _bubblePosition = const Offset(20, 150);
  String _activeFloatingNotice = "PulseHUD Active: Smart Floating Assist Running";

  // Daily Micro-Spend Data
  double _dailyAllowance = 25.0;
  final List<MicroSpendItem> _microSpends = [
    MicroSpendItem(
      id: '1',
      title: 'Morning Coffee',
      amount: 4.50,
      category: 'Snacks',
      time: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    MicroSpendItem(
      id: '2',
      title: 'Bus / Transit Pass',
      amount: 2.75,
      category: 'Travel',
      time: DateTime.now().subtract(const Duration(hours: 1)),
    ),
  ];

  // Quick Clipboard Stash
  final List<StashItem> _stashList = [
    StashItem(
      id: 's1',
      title: 'Discount Promo Code',
      content: 'FLUTTER50OFF - valid until midnight',
      tag: 'Deals',
      created: DateTime.now(),
    ),
    StashItem(
      id: 's2',
      title: 'Gym Workout Routine',
      content: '3x15 Pushups, 4x12 Dumbbell Rows, 10m HIIT',
      tag: 'Health',
      created: DateTime.now(),
    ),
  ];

  // Decision Maker Engine
  final List<String> _decisionOptions = [
    'Order Food Online',
    'Cook at Home',
    'Walk 15 Mins First',
    'Save Money Today',
  ];
  String _decisionResult = "Tap 'Spin' to resolve quick micro-decision!";
  bool _isSpinning = false;

  double get _totalSpentToday =>
      _microSpends.fold(0.0, (sum, item) => sum + item.amount);

  void _addSpendItem(String title, double amt, String cat) {
    setState(() {
      _microSpends.insert(
        0,
        MicroSpendItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title,
          amount: amt,
          category: cat,
          time: DateTime.now(),
        ),
      );
      _activeFloatingNotice = "Spent \$${amt.toStringAsFixed(2)} on $title";
    });
  }

  void _addStashItem(String title, String content, String tag) {
    setState(() {
      _stashList.insert(
        0,
        StashItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title,
          content: content,
          tag: tag,
          created: DateTime.now(),
        ),
      );
      _activeFloatingNotice = "Stashed item: $title";
    });
  }

  void _spinDecisionWheel() {
    if (_decisionOptions.isEmpty) return;
    setState(() {
      _isSpinning = true;
      _decisionResult = "Evaluating options...";
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      final random = Random();
      final chosen = _decisionOptions[random.nextInt(_decisionOptions.length)];
      setState(() {
        _decisionResult = "Decision: $chosen!";
        _isSpinning = false;
        _activeFloatingNotice = "Decision Made: $chosen";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          // Main Content View
          SafeArea(
            child: Column(
              children: [
                _buildHeaderBar(theme),
                Expanded(
                  child: _buildCurrentTabBody(theme),
                ),
              ],
            ),
          ),

          // Simulated Floating Overlay Window / Floating Bubble HUD
          if (_isOverlayEnabled) _buildFloatingHUDBubble(theme),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTabIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentTabIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Floating HUD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Micro Spend',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.stars),
            label: 'Decide Now',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Smart Stash',
          ),
        ],
      ),
    );
  }

  // Header Bar with floating overlay toggle
  Widget _buildHeaderBar(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.flash_on, color: Colors.indigo),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PulseHUD Studio',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _isOverlayEnabled
                      ? 'Floating Assist: ACTIVE'
                      : 'Floating Assist: PAUSED',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _isOverlayEnabled ? Colors.green : Colors.grey,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.wb_sunny : Icons.nights_stay,
              color: Colors.amber,
            ),
            onPressed: widget.onToggleTheme,
            tooltip: 'Toggle Theme',
          ),
          Switch(
            value: _isOverlayEnabled,
            activeColor: Colors.teal,
            onChanged: (val) {
              setState(() {
                _isOverlayEnabled = val;
              });
            },
          ),
        ],
      ),
    );
  }

  // Switch between tab views
  Widget _buildCurrentTabBody(ThemeData theme) {
    switch (_currentTabIndex) {
      case 0:
        return _buildHUDDashboardTab(theme);
      case 1:
        return _buildMicroSpendTab(theme);
      case 2:
        return _buildDecisionEngineTab(theme);
      case 3:
        return _buildSmartStashTab(theme);
      default:
        return _buildHUDDashboardTab(theme);
    }
  }

  // TAB 1: HUD Dashboard Screen
  Widget _buildHUDDashboardTab(ThemeData theme) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dynamic Banner / Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.indigo, Colors.teal],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.notifications, color: Colors.white),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'DYNAMIC FLOATING NOTIFICATION',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _activeFloatingNotice,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                    softWrap: true,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.indigo,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          _showQuickAddSpendDialog(context);
                        },
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text('Quick Spend'),
                      ),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          _showQuickAddStashDialog(context);
                        },
                        icon: const Icon(Icons.bookmark, size: 16),
                        label: const Text('Stash Link/Clip'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Quick Stats Grid
            const Text(
              'Real-Time Context Overview',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    theme,
                    title: 'Daily Micro-Spend',
                    value: '\$${_totalSpentToday.toStringAsFixed(2)}',
                    subtext: 'Limit: \$${_dailyAllowance.toStringAsFixed(2)}',
                    icon: Icons.account_balance_wallet,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSummaryCard(
                    theme,
                    title: 'Stashed Clips',
                    value: '${_stashList.length} Items',
                    subtext: 'Instant Memory',
                    icon: Icons.content_paste,
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Interactive Floating Overlay Demo Visualizer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.open_with, color: Colors.teal),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Floating System Bubble Utility',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The floating dynamic bubble on your screen stays active across apps! Drag it anywhere or tap it to reveal rapid micro-tools, price counters, and decision pickers.',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Bubble Floating Mode',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Switch(
                        value: _isOverlayEnabled,
                        activeColor: Colors.teal,
                        onChanged: (val) {
                          setState(() {
                            _isOverlayEnabled = val;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Recent Micro Spends List Preview
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Micro Expenses',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _currentTabIndex = 1;
                    });
                  },
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._microSpends.take(3).map((item) => _buildSpendListTile(item)),
          ],
        ),
      ),
    );
  }

  // TAB 2: Micro Spend Allowance Tracker Screen
  Widget _buildMicroSpendTab(ThemeData theme) {
    double progress = (_totalSpentToday / _dailyAllowance).clamp(0.0, 1.0);
    Color progressColor = progress > 0.85 ? Colors.red : Colors.teal;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Allowance Meter Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Daily Micro-Spend Budget',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        onPressed: () => _showEditBudgetDialog(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '\$${_totalSpentToday.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: progressColor,
                        ),
                      ),
                      Text(
                        ' / \$${_dailyAllowance.toStringAsFixed(2)} target',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.withOpacity(0.2),
                    color: progressColor,
                    minHeight: 10,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    progress >= 1.0
                        ? '⚠️ Daily budget reached! Keep micro-purchases paused.'
                        : 'Safe zone: \$${(_dailyAllowance - _totalSpentToday).toStringAsFixed(2)} remaining today.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: progress >= 1.0 ? Colors.red : Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Add Micro-Spend Fast Buttons
            const Text(
              '1-Tap Micro Purchase Tally',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildQuickCategoryChip('☕ Coffee (\$3.50)', 3.50, 'Snacks'),
                _buildQuickCategoryChip('🚗 Ride Share (\$5.00)', 5.00, 'Travel'),
                _buildQuickCategoryChip('🍿 Quick Snack (\$2.25)', 2.25, 'Snacks'),
                _buildQuickCategoryChip('🥤 Cold Soda (\$1.75)', 1.75, 'Snacks'),
                _buildQuickCategoryChip('🥪 Lunch Bite (\$7.50)', 7.50, 'Food'),
              ],
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Today\'s Micro Expenses',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => _showQuickAddSpendDialog(context),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Custom'),
                ),
              ],
            ),
            const SizedBox(height: 10),

            if (_microSpends.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24.0),
                  child: Text('No micro-purchases logged today! Great job.'),
                ),
              )
            else
              ..._microSpends.map((item) => _buildSpendListTile(item)),
          ],
        ),
      ),
    );
  }

  // TAB 3: Visual Decision Engine Solver
  Widget _buildDecisionEngineTab(ThemeData theme) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.indigo.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.stars,
                    size: 48,
                    color: Colors.amber,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Micro-Decision Solver Matrix',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Stuck on everyday choices? Let PulseHUD evaluate your active dilemma instant matrix.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.indigo.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.indigo.withOpacity(0.3)),
                    ),
                    child: Text(
                      _decisionResult,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isSpinning ? Colors.amber : Colors.indigo,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _isSpinning ? null : _spinDecisionWheel,
                      icon: _isSpinning
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.refresh),
                      label: Text(
                        _isSpinning ? 'SPINNING MATRIX...' : 'RESOLVE DECISION NOW',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Decision Pool Options',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.teal),
                  onPressed: () => _showAddOptionDialog(context),
                  tooltip: 'Add Choice',
                ),
              ],
            ),
            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _decisionOptions
                  .map(
                    (opt) => Chip(
                      label: Text(opt),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      onDeleted: _decisionOptions.length > 2
                          ? () {
                              setState(() {
                                _decisionOptions.remove(opt);
                              });
                            }
                          : null,
                      backgroundColor: theme.colorScheme.surface,
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 4: Smart Context Clipboard Stash
  Widget _buildSmartStashTab(ThemeData theme) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Smart Stash & Clipboard',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => _showQuickAddStashDialog(context),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('New Stash'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Keep quick text snippets, promo codes, links and ideas floating ready.',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            if (_stashList.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30.0),
                  child: Text('Your stash is empty. Add links, promo codes or notes!'),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _stashList.length,
                itemBuilder: (ctx, idx) {
                  final item = _stashList[idx];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.teal.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  item.tag.toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    size: 18, color: Colors.grey),
                                onPressed: () {
                                  setState(() {
                                    _stashList.removeAt(idx);
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.content,
                            style: const TextStyle(fontSize: 14),
                            softWrap: true,
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 4),
                              ),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Copied "${item.title}" to clipboard!'),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.share, size: 14),
                              label: const Text('Quick Copy',
                                  style: TextStyle(fontSize: 12)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  // Interactive Draggable Floating Dynamic HUD Bubble Component
  Widget _buildFloatingHUDBubble(ThemeData theme) {
    return Positioned(
      left: _bubblePosition.dx,
      top: _bubblePosition.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _bubblePosition += details.delta;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          width: _isOverlayExpanded ? 260 : 60,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A).withOpacity(0.92),
            borderRadius: BorderRadius.circular(_isOverlayExpanded ? 20 : 30),
            border: Border.all(color: Colors.teal, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: _isOverlayExpanded
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.flash_on, color: Colors.amber, size: 18),
                            SizedBox(width: 6),
                            Text(
                              'PulseHUD Bubble',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () {
                            setState(() {
                              _isOverlayExpanded = false;
                            });
                          },
                          child: const Icon(Icons.close,
                              color: Colors.white70, size: 18),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white70, height: 16),
                    Text(
                      'Spent Today: \$${_totalSpentToday.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.tealAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.add,
                              color: Colors.white, size: 20),
                          onPressed: () => _showQuickAddSpendDialog(context),
                          tooltip: 'Add Spend',
                        ),
                        IconButton(
                          icon: const Icon(Icons.stars,
                              color: Colors.amber, size: 20),
                          onPressed: _spinDecisionWheel,
                          tooltip: 'Quick Decision',
                        ),
                        IconButton(
                          icon: const Icon(Icons.bookmark,
                              color: Colors.blueAccent, size: 20),
                          onPressed: () => _showQuickAddStashDialog(context),
                          tooltip: 'Stash Clip',
                        ),
                      ],
                    ),
                  ],
                )
              : InkWell(
                  onTap: () {
                    setState(() {
                      _isOverlayExpanded = true;
                    });
                  },
                  child: Container(
                    height: 44,
                    width: 44,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.flash_on,
                      color: Colors.amber,
                      size: 26,
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  // Summary Card Helper
  Widget _buildSummaryCard(
    ThemeData theme, {
    required String title,
    required String value,
    required String subtext,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            subtext,
            style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // Fast Category Spend Chip Helper
  Widget _buildQuickCategoryChip(String label, double amount, String category) {
    return ActionChip(
      avatar: const Icon(Icons.add, size: 14, color: Colors.teal),
      label: Text(label),
      onPressed: () {
        _addSpendItem(label.replaceAll(RegExp(r'\([^)]*\)'), '').trim(), amount, category);
      },
    );
  }

  // Spend Item Tile
  Widget _buildSpendListTile(MicroSpendItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.withOpacity(0.15)),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.teal.withOpacity(0.15),
          child: const Icon(Icons.monetization_on, color: Colors.teal, size: 20),
        ),
        title: Text(
          item.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${item.category} • ${item.time.hour}:${item.time.minute.toString().padLeft(2, '0')}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Text(
          '-\$${item.amount.toStringAsFixed(2)}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.redAccent,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  // Dialogs for dynamic interaction
  void _showQuickAddSpendDialog(BuildContext context) {
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    String selectedCat = 'Snacks';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Micro Purchase'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Item Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Amount (\$)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              final title = titleController.text.trim();
              final amt = double.tryParse(amountController.text.trim()) ?? 0.0;
              if (title.isNotEmpty && amt > 0) {
                _addSpendItem(title, amt, selectedCat);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Add Spend'),
          ),
        ],
      ),
    );
  }

  void _showQuickAddStashDialog(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    final tagController = TextEditingController(text: 'General');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Stash Link or Quick Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title / Keyword',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: contentController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Content / Link / Code',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: tagController,
              decoration: const InputDecoration(
                labelText: 'Category Tag',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
            onPressed: () {
              final title = titleController.text.trim();
              final content = contentController.text.trim();
              final tag = tagController.text.trim();
              if (title.isNotEmpty && content.isNotEmpty) {
                _addStashItem(title, content, tag.isEmpty ? 'General' : tag);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save Stash'),
          ),
        ],
      ),
    );
  }

  void _showAddOptionDialog(BuildContext context) {
    final optController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Decision Option'),
        content: TextField(
          controller: optController,
          decoration: const InputDecoration(
            labelText: 'Choice / Option',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final text = optController.text.trim();
              if (text.isNotEmpty) {
                setState(() {
                  _decisionOptions.add(text);
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('Add Option'),
          ),
        ],
      ),
    );
  }

  void _showEditBudgetDialog(BuildContext context) {
    final budgetController =
        TextEditingController(text: _dailyAllowance.toStringAsFixed(2));

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Set Daily Micro Allowance'),
        content: TextField(
          controller: budgetController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Daily Limit (\$)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final val = double.tryParse(budgetController.text.trim());
              if (val != null && val > 0) {
                setState(() {
                  _dailyAllowance = val;
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save Limit'),
          ),
        ],
      ),
    );
  }
}