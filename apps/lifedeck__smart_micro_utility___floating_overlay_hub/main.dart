import 'package:flutter/material.dart';

void main() {
  runApp(const LifeDeckApp());
}

class LifeDeckApp extends StatelessWidget {
  const LifeDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeDeck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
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
  int _currentIndex = 0;
  bool _isOverlayActive = true;
  bool _showFloatingHead = true;

  // Global Quick Notes Data
  final List<String> _quickNotes = [
    'Wi-Fi Code: FastInternet#2025',
    'Parking Locker: #B-402',
    'Discount Code: SAVE20NOW',
  ];

  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.layers, color: Colors.deepPurpleAccent),
            SizedBox(width: 8),
            Text(
              'LifeDeck Hub',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isOverlayActive ? Icons.notifications_active : Icons.notifications_off,
              color: _isOverlayActive ? Colors.green : Colors.grey,
            ),
            tooltip: 'Toggle Overlay Service',
            onPressed: () {
              setState(() {
                _isOverlayActive = !_isOverlayActive;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _isOverlayActive
                        ? 'Floating Overlay Simulator Activated!'
                        : 'Floating Overlay Deactivated',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            IndexedStack(
              index: _currentIndex,
              children: [
                _buildOverlayTab(),
                _buildBargainMatrixTab(),
                _buildBillSplitterTab(),
                _buildDecisionEngineTab(),
              ],
            ),
            if (_isOverlayActive && _showFloatingHead)
              Positioned(
                bottom: 80,
                right: 16,
                child: GestureDetector(
                  onTap: () {
                    _showQuickOverlayDialog(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurpleAccent,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.widgets,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Deck Hub',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart),
            label: 'Bargain Matrix',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long),
            label: 'Split Smart',
          ),
          NavigationDestination(
            icon: Icon(Icons.alt_route),
            label: 'Decision Radar',
          ),
        ],
      ),
    );
  }

  // TAB 1: OVERLAY CONTROLLER & QUICK LAUNCHER
  Widget _buildOverlayTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Status Card
          Card(
            color: Colors.deepPurple.shade900.withOpacity(0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.deepPurpleAccent, width: 1),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.bolt, color: Colors.amber, size: 30),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Floating Widget HUD',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              _isOverlayActive
                                  ? 'Active - Quick Access Bubble On'
                                  : 'Disabled - Tap Bell Icon to Enable',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _showFloatingHead,
                        onChanged: (val) {
                          setState(() {
                            _showFloatingHead = val;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Quick Floating Vault',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Keep daily pin codes, addresses, or temporary texts handy for one-tap copying.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _noteController,
                  decoration: const InputDecoration(
                    hintText: 'Add quick snippet...',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  if (_noteController.text.trim().isNotEmpty) {
                    setState(() {
                      _quickNotes.add(_noteController.text.trim());
                      _noteController.clear();
                    });
                  }
                },
                child: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _quickNotes.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: ListTile(
                  leading: const Icon(Icons.copy, color: Colors.tealAccent),
                  title: Text(
                    _quickNotes[index],
                    style: const TextStyle(fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () {
                      setState(() {
                        _quickNotes.removeAt(index);
                      });
                    },
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Copied: ${_quickNotes[index]}'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 2: BARGAIN & PRICE-PER-UNIT MATRIX
  Widget _buildBargainMatrixTab() {
    return const BargainMatrixWidget();
  }

  // TAB 3: DYNAMIC BILL SPLITTER
  Widget _buildBillSplitterTab() {
    return const BillSplitterWidget();
  }

  // TAB 4: DECISION RADAR
  Widget _buildDecisionEngineTab() {
    return const DecisionEngineWidget();
  }

  // Quick Dialog for Floating Bubble Tap
  void _showQuickOverlayDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.touch_app, color: Colors.deepPurpleAccent),
                      SizedBox(width: 8),
                      Text(
                        'LifeDeck Overlay Menu',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  const Text(
                    'Instant Snippets:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _quickNotes.map((note) {
                      return ActionChip(
                        avatar: const Icon(Icons.content_copy, size: 14),
                        label: Text(
                          note,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Copied: $note')),
                          );
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(45),
                    ),
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Close Deck Assistant'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// -----------------------------------------------------------------------------
// WIDGET: BARGAIN MATRIX (Price Per Unit & Discount Solver)
// -----------------------------------------------------------------------------
class BargainMatrixWidget extends StatefulWidget {
  const BargainMatrixWidget({super.key});

  @override
  State<BargainMatrixWidget> createState() => _BargainMatrixWidgetState();
}

class _BargainMatrixWidgetState extends State<BargainMatrixWidget> {
  final TextEditingController _priceAController = TextEditingController(text: '12.50');
  final TextEditingController _qtyAController = TextEditingController(text: '500');
  final TextEditingController _priceBController = TextEditingController(text: '19.99');
  final TextEditingController _qtyBController = TextEditingController(text: '900');

  double _unitPriceA = 0.0;
  double _unitPriceB = 0.0;
  String _resultText = '';
  Color _resultColor = Colors.grey;

  @override
  void initState() {
    super.initState();
    _calculate();
  }

  void _calculate() {
    final priceA = double.tryParse(_priceAController.text) ?? 0.0;
    final qtyA = double.tryParse(_qtyAController.text) ?? 0.0;
    final priceB = double.tryParse(_priceBController.text) ?? 0.0;
    final qtyB = double.tryParse(_qtyBController.text) ?? 0.0;

    if (qtyA > 0 && qtyB > 0) {
      _unitPriceA = priceA / qtyA;
      _unitPriceB = priceB / qtyB;

      if ((_unitPriceA - _unitPriceB).abs() < 0.00001) {
        _resultText = 'Both options offer identical value!';
        _resultColor = Colors.blue;
      } else if (_unitPriceA < _unitPriceB) {
        final diff = ((_unitPriceB - _unitPriceA) / _unitPriceB) * 100;
        _resultText = 'Option A is ${diff.toStringAsFixed(1)}% CHEAPER per unit!';
        _resultColor = Colors.green;
      } else {
        final diff = ((_unitPriceA - _unitPriceB) / _unitPriceA) * 100;
        _resultText = 'Option B is ${diff.toStringAsFixed(1)}% CHEAPER per unit!';
        _resultColor = Colors.tealAccent;
      }
    } else {
      _resultText = 'Enter valid quantity values.';
      _resultColor = Colors.orange;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Bargain & Unit-Price Solver',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Compare two store package options to find true savings.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          // Option A Card
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Option A (e.g. Small Pack)',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purpleAccent),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _priceAController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(10),
                          ),
                          onChanged: (_) => _calculate(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _qtyAController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Qty (g/ml/pcs)',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(10),
                          ),
                          onChanged: (_) => _calculate(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Unit Cost: \$${_unitPriceA.toStringAsFixed(4)} / unit',
                    style: const TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Option B Card
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Option B (e.g. Bulk Pack)',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amberAccent),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _priceBController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Price (\$)',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(10),
                          ),
                          onChanged: (_) => _calculate(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _qtyBController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Qty (g/ml/pcs)',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(10),
                          ),
                          onChanged: (_) => _calculate(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Unit Cost: \$${_unitPriceB.toStringAsFixed(4)} / unit',
                    style: const TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Recommendation Result Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _resultColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _resultColor, width: 1.5),
            ),
            child: Row(
              children: [
                Icon(Icons.stars, color: _resultColor, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _resultText,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: _resultColor,
                    ),
                    softWrap: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// WIDGET: SMART BILL SPLITTER & TIP SOLVER
// -----------------------------------------------------------------------------
class BillSplitterWidget extends StatefulWidget {
  const BillSplitterWidget({super.key});

  @override
  State<BillSplitterWidget> createState() => _BillSplitterWidgetState();
}

class _BillSplitterWidgetState extends State<BillSplitterWidget> {
  final TextEditingController _totalBillController = TextEditingController(text: '85.00');
  double _tipPercentage = 15.0;
  double _taxPercentage = 8.0;
  int _peopleCount = 3;

  @override
  Widget build(BuildContext context) {
    final bill = double.tryParse(_totalBillController.text) ?? 0.0;
    final taxAmount = bill * (_taxPercentage / 100);
    final tipAmount = bill * (_tipPercentage / 100);
    final grandTotal = bill + taxAmount + tipAmount;
    final perPerson = _peopleCount > 0 ? grandTotal / _peopleCount : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Itemized Bill Splitter',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Instantly calculate tax, tip, and equal per-person shares.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _totalBillController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Base Bill Amount (\$)',
              prefixIcon: Icon(Icons.attach_money),
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          // Tip Slider
          Text('Tip: ${_tipPercentage.toInt()}% (\$${tipAmount.toStringAsFixed(2)})'),
          Slider(
            value: _tipPercentage,
            min: 0,
            max: 30,
            divisions: 30,
            label: '${_tipPercentage.toInt()}%',
            onChanged: (val) {
              setState(() {
                _tipPercentage = val;
              });
            },
          ),
          // Tax Slider
          Text('Tax: ${_taxPercentage.toInt()}% (\$${taxAmount.toStringAsFixed(2)})'),
          Slider(
            value: _taxPercentage,
            min: 0,
            max: 20,
            divisions: 20,
            label: '${_taxPercentage.toInt()}%',
            onChanged: (val) {
              setState(() {
                _taxPercentage = val;
              });
            },
          ),
          const SizedBox(height: 8),
          // People Count Row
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
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: _peopleCount > 1
                        ? () => setState(() => _peopleCount--)
                        : null,
                  ),
                  Text(
                    '$_peopleCount',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () => setState(() => _peopleCount++),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Summary Card
          Card(
            color: Colors.blueGrey.shade900,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Grand Total:'),
                      Text(
                        '\$${grandTotal.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Each Person Pays:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.tealAccent,
                        ),
                      ),
                      Text(
                        '\$${perPerson.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.tealAccent,
                        ),
                      ),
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
}

// -----------------------------------------------------------------------------
// WIDGET: MICRO-DECISION RADAR SOLVER
// -----------------------------------------------------------------------------
class DecisionEngineWidget extends StatefulWidget {
  const DecisionEngineWidget({super.key});

  @override
  State<DecisionEngineWidget> createState() => _DecisionEngineWidgetState();
}

class _DecisionEngineWidgetState extends State<DecisionEngineWidget> {
  final TextEditingController _optionAController = TextEditingController(text: 'Buy Brand A');
  final TextEditingController _optionBController = TextEditingController(text: 'Buy Brand B');

  double _joyA = 7;
  double _costValueA = 5;
  double _joyB = 9;
  double _costValueB = 3;

  @override
  Widget build(BuildContext context) {
    final scoreA = (_joyA * 0.6) + (_costValueA * 0.4);
    final scoreB = (_joyB * 0.6) + (_costValueB * 0.4);

    String winnerText = '';
    if ((scoreA - scoreB).abs() < 0.1) {
      winnerText = 'Both choices are equally balanced!';
    } else if (scoreA > scoreB) {
      winnerText = 'Recommendation: "${_optionAController.text}" wins!';
    } else {
      winnerText = 'Recommendation: "${_optionBController.text}" wins!';
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Micro-Decision Radar',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Stuck between choices? Weight joy vs financial value to decide.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          // Option A Inputs
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _optionAController,
                    decoration: const InputDecoration(
                      labelText: 'Option A Title',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 8),
                  Text('Utility/Joy level: ${_joyA.toInt()}/10'),
                  Slider(
                    value: _joyA,
                    min: 1,
                    max: 10,
                    divisions: 9,
                    onChanged: (v) => setState(() => _joyA = v),
                  ),
                  Text('Price Value/Affordability: ${_costValueA.toInt()}/10'),
                  Slider(
                    value: _costValueA,
                    min: 1,
                    max: 10,
                    divisions: 9,
                    onChanged: (v) => setState(() => _costValueA = v),
                  ),
                  Text(
                    'Option Score: ${scoreA.toStringAsFixed(1)} / 10',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Option B Inputs
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _optionBController,
                    decoration: const InputDecoration(
                      labelText: 'Option B Title',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 8),
                  Text('Utility/Joy level: ${_joyB.toInt()}/10'),
                  Slider(
                    value: _joyB,
                    min: 1,
                    max: 10,
                    divisions: 9,
                    onChanged: (v) => setState(() => _joyB = v),
                  ),
                  Text('Price Value/Affordability: ${_costValueB.toInt()}/10'),
                  Slider(
                    value: _costValueB,
                    min: 1,
                    max: 10,
                    divisions: 9,
                    onChanged: (v) => setState(() => _costValueB = v),
                  ),
                  Text(
                    'Option Score: ${scoreB.toStringAsFixed(1)} / 10',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orangeAccent),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Result Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepPurpleAccent),
            ),
            child: Row(
              children: [
                const Icon(Icons.tune, color: Colors.amberAccent),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    winnerText,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    softWrap: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}