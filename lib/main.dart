import 'package:flutter/material.dart';

void main() {
  runApp(const SnapHUDApp());
}

class SnapHUDApp extends StatefulWidget {
  const SnapHUDApp({Key? key}) : super(key: key);

  @override
  State<SnapHUDApp> createState() => _SnapHUDAppState();
}

class _SnapHUDAppState extends State<SnapHUDApp> {
  bool _isDarkMode = true;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnapHUD',
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode
          ? ThemeData.dark(useMaterial3: true).copyWith(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.teal,
                brightness: Brightness.dark,
              ),
              scaffoldBackgroundColor: const Color(0xFF12181F),
            )
          : ThemeData.light(useMaterial3: true).copyWith(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.teal,
                brightness: Brightness.light,
              ),
              scaffoldBackgroundColor: const Color(0xFFF4F6F9),
            ),
      home: MainHUDScreen(
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class MainHUDScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const MainHUDScreen({
    Key? key,
    required this.isDarkMode,
    required this.onToggleTheme,
  }) : super(key: key);

  @override
  State<MainHUDScreen> createState() => _MainHUDScreenState();
}

class _MainHUDScreenState extends State<MainHUDScreen> {
  int _currentTabIndex = 0;
  bool _isOverlayActive = true;

  // Unit Price Scanner State
  final TextEditingController _priceAController = TextEditingController(text: '12.50');
  final TextEditingController _qtyAController = TextEditingController(text: '400');
  final TextEditingController _priceBController = TextEditingController(text: '18.90');
  final TextEditingController _qtyBController = TextEditingController(text: '650');

  // Decision Score State
  final TextEditingController _itemDecisionController = TextEditingController(text: 'New Wireless Earbuds');
  double _costValue = 49.0;
  double _joyRating = 4.0;
  double _needRating = 2.0;

  // Stash State
  final List<String> _stashItems = [
    'PROMO2025_SAVE15',
    '742 Evergreen Terrace, Apt 4B',
    'WiFi Password: SmartHUD#8899',
  ];
  final TextEditingController _newStashController = TextEditingController();

  // Bill Split State
  double _totalBill = 85.0;
  double _tipPercentage = 15.0;
  int _peopleCount = 3;
  bool _includeTax = true;

  @override
  void dispose() {
    _priceAController.dispose();
    _qtyAController.dispose();
    _priceBController.dispose();
    _qtyBController.dispose();
    _itemDecisionController.dispose();
    _newStashController.dispose();
    super.dispose();
  }

  void _showSnackBar(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.widgets, color: Colors.teal),
            const SizedBox(width: 8),
            const Text(
              'SnapHUD',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.wb_sunny : Icons.nightlight_round),
            onPressed: widget.onToggleTheme,
            tooltip: 'Toggle Theme',
          ),
          IconButton(
            icon: Icon(
              _isOverlayActive ? Icons.layers : Icons.layers_clear,
              color: _isOverlayActive ? Colors.teal : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _isOverlayActive = !_isOverlayActive;
              });
              _showSnackBar(
                _isOverlayActive
                    ? 'Floating Overlay Preview Enabled'
                    : 'Floating Overlay Preview Disabled',
              );
            },
            tooltip: 'Toggle Floating Dock',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (_isOverlayActive) _buildFloatingDockBanner(),
            Expanded(
              child: IndexedStack(
                index: _currentTabIndex,
                children: [
                  _buildBargainScannerTab(),
                  _buildDecisionMatrixTab(),
                  _buildQuickStashTab(),
                  _buildBillSplitTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTabIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentTabIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag, color: Colors.teal),
            label: 'Deal Scanner',
          ),
          NavigationDestination(
            icon: Icon(Icons.psychology_outlined),
            selectedIcon: Icon(Icons.psychology, color: Colors.teal),
            label: 'Decision Score',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_paste_outlined),
            selectedIcon: Icon(Icons.content_paste, color: Colors.teal),
            label: 'Quick Stash',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate, color: Colors.teal),
            label: 'Split & Tip',
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingDockBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.teal.withOpacity(0.15),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.teal,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.bolt, color: Colors.white, size: 16),
            ),
            const SizedBox(width: 8),
            const Text(
              'HUD Floating Mode Active:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(width: 12),
            Wrap(
              spacing: 6,
              crossAxisAlignment: WrapCrossAxisAlignment.center,
              children: [
                _buildDockChip('Bargain', Icons.price_check, 0),
                _buildDockChip('Decision', Icons.rule, 1),
                _buildDockChip('Stash (${_stashItems.length})', Icons.folder_zip, 2),
                _buildDockChip('Split', Icons.pie_chart, 3),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDockChip(String label, IconData icon, int tabIndex) {
    final bool isSelected = _currentTabIndex == tabIndex;
    return InkWell(
      onTap: () {
        setState(() {
          _currentTabIndex = tabIndex;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal : Colors.grey.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: isSelected ? Colors.white : Colors.teal,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.white : null,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 1: DEAL & UNIT PRICE SCANNER
  // ---------------------------------------------------------------------------
  Widget _buildBargainScannerTab() {
    final double priceA = double.tryParse(_priceAController.text) ?? 0.0;
    final double qtyA = double.tryParse(_qtyAController.text) ?? 0.0;
    final double priceB = double.tryParse(_priceBController.text) ?? 0.0;
    final double qtyB = double.tryParse(_qtyBController.text) ?? 0.0;

    final double unitCostA = (qtyA > 0 && priceA > 0) ? (priceA / qtyA) : 0.0;
    final double unitCostB = (qtyB > 0 && priceB > 0) ? (priceB / qtyB) : 0.0;

    String winnerText = 'Enter prices & quantities to compare';
    double savingsPercent = 0.0;
    bool isA = false;
    bool isB = false;

    if (unitCostA > 0 && unitCostB > 0) {
      if (unitCostA < unitCostB) {
        isA = true;
        savingsPercent = ((unitCostB - unitCostA) / unitCostB) * 100;
        winnerText = 'Option A is ${savingsPercent.toStringAsFixed(1)}% CHEAPER per unit!';
      } else if (unitCostB < unitCostA) {
        isB = true;
        savingsPercent = ((unitCostA - unitCostB) / unitCostA) * 100;
        winnerText = 'Option B is ${savingsPercent.toStringAsFixed(1)}% CHEAPER per unit!';
      } else {
        winnerText = 'Both options offer identical unit value!';
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: 'Unit Price Deal Detector',
            subtitle: 'Solve supermarket sizing tricks instantly. Compare cost per gram/oz/ml.',
            icon: Icons.shopping_cart,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildPackageCard(
                  title: 'Option A',
                  isWinner: isA,
                  priceController: _priceAController,
                  qtyController: _qtyAController,
                  unitCost: unitCostA,
                  accentColor: Colors.teal,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPackageCard(
                  title: 'Option B',
                  isWinner: isB,
                  priceController: _priceBController,
                  qtyController: _qtyBController,
                  unitCost: unitCostB,
                  accentColor: Colors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        isA || isB ? Icons.stars : Icons.info_outline,
                        color: isA || isB ? Colors.amber : Colors.grey,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          winnerText,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                  if (savingsPercent > 0) ...[
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: (savingsPercent / 100).clamp(0.0, 1.0),
                      backgroundColor: Colors.grey.withOpacity(0.2),
                      color: Colors.green,
                      minHeight: 8,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPackageCard({
    required String title,
    required bool isWinner,
    required TextEditingController priceController,
    required TextEditingController qtyController,
    required double unitCost,
    required Color accentColor,
  }) {
    return Card(
      elevation: isWinner ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isWinner ? Colors.green : Colors.transparent,
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, color: accentColor),
                ),
                if (isWinner)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'BEST VALUE',
                      style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Price (\$) ',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: qtyController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Qty/Weight',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            FittedBox(
              child: Text(
                'Unit Cost: \$${(unitCost * 100).toStringAsFixed(2)} / 100 units',
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 2: MICRO-DECISION MATRIX
  // ---------------------------------------------------------------------------
  Widget _buildDecisionMatrixTab() {
    // Score formula: (Need*3 + Joy*2) - (Cost/15)
    final double calculatedScore = ((_needRating * 3) + (_joyRating * 2)) - (_costValue / 15);
    
    String decisionText = 'Strong Pass - Save Your Money!';
    Color decisionColor = Colors.red;
    IconData decisionIcon = Icons.cancel;

    if (calculatedScore >= 12) {
      decisionText = 'Green Light - Worth Purchasing!';
      decisionColor = Colors.green;
      decisionIcon = Icons.check_circle;
    } else if (calculatedScore >= 6) {
      decisionText = 'Wait 24-Hours Rule - Sleep on it!';
      decisionColor = Colors.orange;
      decisionIcon = Icons.schedule;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: 'Impulse Buy Guard',
            subtitle: 'Stops emotional spending. Weigh cost against real daily joy & necessity.',
            icon: Icons.psychology,
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _itemDecisionController,
                    decoration: const InputDecoration(
                      labelText: 'What are you considering buying/doing?',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.edit),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Estimated Cost: \$${_costValue.toStringAsFixed(0)}'),
                  Slider(
                    value: _costValue,
                    min: 5,
                    max: 300,
                    divisions: 59,
                    activeColor: Colors.teal,
                    label: '\$${_costValue.toStringAsFixed(0)}',
                    onChanged: (val) {
                      setState(() {
                        _costValue = val;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text('Long-Term Joy / Happiness: ${_joyRating.toStringAsFixed(1)} / 5.0'),
                  Slider(
                    value: _joyRating,
                    min: 1,
                    max: 5,
                    divisions: 8,
                    activeColor: Colors.amber,
                    onChanged: (val) {
                      setState(() {
                        _joyRating = val;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text('Daily Necessity / Utility: ${_needRating.toStringAsFixed(1)} / 5.0'),
                  Slider(
                    value: _needRating,
                    min: 1,
                    max: 5,
                    divisions: 8,
                    activeColor: Colors.blue,
                    onChanged: (val) {
                      setState(() {
                        _needRating = val;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 3,
            color: decisionColor.withOpacity(0.15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: decisionColor, width: 2),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(decisionIcon, color: decisionColor, size: 40),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'HUD Recommendation',
                          style: TextStyle(
                            fontSize: 12,
                            color: decisionColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          decisionText,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          softWrap: true,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Micro Score: ${calculatedScore.toStringAsFixed(1)} pts',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 3: QUICK STASH (CLIPBOARD HUD)
  // ---------------------------------------------------------------------------
  Widget _buildQuickStashTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: 'Floating Screen Stash',
            subtitle: 'Temporarily stash texts, addresses & promo codes while switching apps.',
            icon: Icons.content_paste,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _newStashController,
                  decoration: const InputDecoration(
                    hintText: 'Type or paste quick note/code...',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                onPressed: () {
                  if (_newStashController.text.trim().isNotEmpty) {
                    setState(() {
                      _stashItems.insert(0, _newStashController.text.trim());
                      _newStashController.clear();
                    });
                    _showSnackBar('Pinned to Stash');
                  }
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Pin'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_stashItems.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Text('Stash is empty. Add quick snippets above!'),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _stashItems.length,
              itemBuilder: (context, index) {
                final item = _stashItems[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: const Icon(Icons.bookmark, color: Colors.teal),
                    title: Text(
                      item,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                    trailing: Wrap(
                      spacing: 4,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.copy, size: 20),
                          onPressed: () {
                            _showSnackBar('Copied to clipboard: "$item"');
                          },
                          tooltip: 'Copy',
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _stashItems.removeAt(index);
                            });
                            _showSnackBar('Snippet removed');
                          },
                          tooltip: 'Remove',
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

  // ---------------------------------------------------------------------------
  // TAB 4: SPLIT & TIP HUD
  // ---------------------------------------------------------------------------
  Widget _buildBillSplitTab() {
    final double tax = _includeTax ? (_totalBill * 0.08) : 0.0;
    final double tipAmount = _totalBill * (_tipPercentage / 100);
    final double grandTotal = _totalBill + tax + tipAmount;
    final double perPerson = _peopleCount > 0 ? (grandTotal / _peopleCount) : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: 'Instant Bill Splitter',
            subtitle: 'Fair & lightning fast bill breakdown for group dining or shared expenses.',
            icon: Icons.calculate,
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total Bill Amount', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      prefixText: '\$ ',
                      border: OutlineInputBorder(),
                    ),
                    controller: TextEditingController(text: _totalBill.toStringAsFixed(2)),
                    onChanged: (val) {
                      final parsed = double.tryParse(val);
                      if (parsed != null) {
                        setState(() {
                          _totalBill = parsed;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tip: ${_tipPercentage.toStringAsFixed(0)}% (\$' + tipAmount.toStringAsFixed(2) + ')'),
                      Wrap(
                        spacing: 6,
                        children: [10, 15, 18, 20].map((percent) {
                          final isSel = _tipPercentage == percent.toDouble();
                          return ChoiceChip(
                            label: Text('\$$percent%'),
                            selected: isSel,
                            selectedColor: Colors.teal,
                            labelStyle: TextStyle(
                              color: isSel ? Colors.white : null,
                              fontSize: 12,
                            ),
                            onSelected: (selected) {
                              if (selected) {
                                setState(() {
                                  _tipPercentage = percent.toDouble();
                                });
                              }
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Split among: $_peopleCount people'),
                      Row(
                        children: [
                          IconButton.outlined(
                            icon: const Icon(Icons.remove),
                            onPressed: _peopleCount > 1
                                ? () {
                                    setState(() {
                                      _peopleCount--;
                                    });
                                  }
                                : null,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              '$_peopleCount',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          IconButton.outlined(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              setState(() {
                                _peopleCount++;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    title: const Text('Include estimated tax (8%)'),
                    value: _includeTax,
                    activeColor: Colors.teal,
                    onChanged: (val) {
                      setState(() {
                        _includeTax = val;
                      });
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 3,
            color: Colors.teal.withOpacity(0.15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.teal, width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    'EACH PERSON PAYS',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    child: Text(
                      '\$${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSummarySubItem('Base', '\$${_totalBill.toStringAsFixed(2)}'),
                      _buildSummarySubItem('Tip', '\$${tipAmount.toStringAsFixed(2)}'),
                      _buildSummarySubItem('Grand Total', '\$${grandTotal.toStringAsFixed(2)}'),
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

  Widget _buildSummarySubItem(String label, String amount) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // HELPER HEADER CARD
  // ---------------------------------------------------------------------------
  Widget _buildHeaderCard({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.teal.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                  softWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}