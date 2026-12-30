import 'package:flutter/material.dart';

void main() {
  runApp(const ContextDockApp());
}

class ContextDockApp extends StatelessWidget {
  const ContextDockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ContextDock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      home: const MainDockScreen(),
    );
  }
}

class ShoppingItem {
  final String id;
  final String name;
  final double price;
  final double discountPercent;

  ShoppingItem({
    required this.id,
    required this.name,
    required this.price,
    this.discountPercent = 0,
  });

  double get finalPrice => price * (1 - discountPercent / 100);
}

class StashItem {
  final String id;
  final String content;
  final String category;
  final DateTime createdAt;

  StashItem({
    required this.id,
    required this.content,
    required this.category,
    required this.createdAt,
  });
}

class MainDockScreen extends StatefulWidget {
  const MainDockScreen({super.key});

  @override
  State<MainDockScreen> createState() => _MainDockScreenState();
}

class _MainDockScreenState extends State<MainDockScreen> with SingleTickerProviderStateMixin {
  int _activeTabIndex = 0;
  bool _isFloatingOverlayActive = true;
  String _activeNotification = 'ContextDock active: Floating Assistant Ready';

  // Shopping Guard State
  double _budgetLimit = 100.0;
  final List<ShoppingItem> _shoppingList = [
    ShoppingItem(id: '1', name: 'Fresh Milk', price: 4.50),
    ShoppingItem(id: '2', name: 'Organic Eggs', price: 6.20, discountPercent: 10),
    ShoppingItem(id: '3', name: 'Whole Grain Bread', price: 3.80),
  ];
  final TextEditingController _itemNameController = TextEditingController();
  final TextEditingController _itemPriceController = TextEditingController();

  // Dilemma Matrix State
  double _dilemmaPrice = 45.0;
  double _needRating = 5.0; // 1-10
  double _wantRating = 8.0; // 1-10
  double _regretRisk = 4.0; // 1-10
  String _dilemmaResult = 'Analyzing purchase decision...';
  Color _dilemmaResultColor = Colors.deepPurple;

  // Quick Stash State
  final List<StashItem> _stashList = [
    StashItem(id: '1', content: 'Wifi Pass: Secure#2025!', category: 'Password', createdAt: DateTime.now()),
    StashItem(id: '2', content: 'Delivery PIN: 4892', category: 'Code', createdAt: DateTime.now()),
    StashItem(id: '3', content: 'Order ID: #UX-99201', category: 'Reference', createdAt: DateTime.now()),
  ];
  final TextEditingController _stashInputController = TextEditingController();
  String _selectedStashCategory = 'Snippet';

  @override
  void initState() {
    super.initState();
    _recalculateDilemma();
  }

  @override
  void dispose() {
    _itemNameController.dispose();
    _itemPriceController.dispose();
    _stashInputController.dispose();
    super.dispose();
  }

  double get _totalShoppingCost {
    double total = 0;
    for (var item in _shoppingList) {
      total += item.finalPrice;
    }
    return total;
  }

  void _addShoppingItem() {
    final String name = _itemNameController.text.trim();
    final double? price = double.tryParse(_itemPriceController.text.trim());

    if (name.isNotEmpty && price != null && price > 0) {
      setState(() {
        _shoppingList.add(
          ShoppingItem(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            name: name,
            price: price,
          ),
        );
        _itemNameController.clear();
        _itemPriceController.clear();
        _checkBudgetAlert();
      });
      Navigator.of(context).pop();
    }
  }

  void _checkBudgetAlert() {
    if (_totalShoppingCost > _budgetLimit) {
      _activeNotification = '⚠️ Shopping alert: Over budget by \$${(_totalShoppingCost - _budgetLimit).toStringAsFixed(2)}!';
    } else {
      _activeNotification = 'Shopping Guard: \$${(_budgetLimit - _totalShoppingCost).toStringAsFixed(2)} remaining';
    }
  }

  void _recalculateDilemma() {
    // Value score calculation engine
    double valueScore = (_needRating * 1.5) - (_wantRating * 0.5) - (_regretRisk * 0.8) - (_dilemmaPrice / 50.0);
    
    setState(() {
      if (valueScore > 4.0) {
        _dilemmaResult = 'HIGH VALUE BUY: Essential item with strong utility return!';
        _dilemmaResultColor = Colors.green;
      } else if (valueScore >= 0.0) {
        _dilemmaResult = 'MODERATE BUY: Wait 24 hours before completing purchase.';
        _dilemmaResultColor = Colors.orange;
      } else {
        _dilemmaResult = 'SKIP PURCHASE: High impulse risk with low practical value.';
        _dilemmaResultColor = Colors.red;
      }
    });
  }

  void _addStashItem() {
    final text = _stashInputController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _stashList.insert(
          0,
          StashItem(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            content: text,
            category: _selectedStashCategory,
            createdAt: DateTime.now(),
          ),
        );
        _stashInputController.clear();
        _activeNotification = 'Pasted to floating stash clipboard!';
      });
    }
  }

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Shopping Item'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _itemNameController,
                decoration: const InputDecoration(
                  labelText: 'Item Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _itemPriceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Estimated Price (\$)',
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
            onPressed: _addShoppingItem,
            child: const Text('Add Item'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.layers, color: Colors.deepPurple),
            SizedBox(width: 8),
            Text(
              'ContextDock',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isFloatingOverlayActive ? Icons.notifications_active : Icons.notifications_off,
              color: _isFloatingOverlayActive ? Colors.deepPurple : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _isFloatingOverlayActive = !_isFloatingOverlayActive;
                _activeNotification = _isFloatingOverlayActive 
                    ? 'Floating Overlay Dock Enabled' 
                    : 'Floating Overlay Paused';
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Floating Notification Banner Bar
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              color: _totalShoppingCost > _budgetLimit ? Colors.red[700] : Colors.deepPurple[800],
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Row(
                children: [
                  const Icon(Icons.touch_app, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _activeNotification,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Floating Assistive Hub Active')),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'DOCK HUD',
                        style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  )
                ],
              ),
            ),

            // Top Mode Selection Bar
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildDockTabButton(0, 'Shopping Guard', Icons.shopping_cart),
                    _buildDockTabButton(1, 'Buy/Skip Dilemma', Icons.psychology),
                    _buildDockTabButton(2, 'Quick Stash', Icons.content_paste),
                    _buildDockTabButton(3, 'Floating Controller', Icons.tune),
                  ],
                ),
              ),
            ),

            const Divider(height: 1),

            // Main Active Content Section
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: _buildActiveDockBody(),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _activeTabIndex == 0
          ? FloatingActionButton.extended(
              onPressed: _showAddItemDialog,
              backgroundColor: Colors.deepPurple,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('Add Cart Item', style: TextStyle(color: Colors.white)),
            )
          : null,
    );
  }

  Widget _buildDockTabButton(int index, String title, IconData icon) {
    final bool isSelected = _activeTabIndex == index;
    return Padding(
      padding: const EdgeInsets.horizontal(4.0),
      child: ChoiceChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : Colors.deepPurple,
            ),
            const SizedBox(width: 6),
            Text(title),
          ],
        ),
        selected: isSelected,
        selectedColor: Colors.deepPurple,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        onSelected: (selected) {
          if (selected) {
            setState(() {
              _activeTabIndex = index;
            });
          }
        },
      ),
    );
  }

  Widget _buildActiveDockBody() {
    switch (_activeTabIndex) {
      case 0:
        return _buildShoppingGuardView();
      case 1:
        return _buildDilemmaMatrixView();
      case 2:
        return _buildQuickStashView();
      case 3:
        return _buildFloatingControllerView();
      default:
        return _buildShoppingGuardView();
    }
  }

  // --- TAB 1: SHOPPING BUDGET GUARD ---
  Widget _buildShoppingGuardView() {
    final double progress = (_budgetLimit > 0) ? (_totalShoppingCost / _budgetLimit).clamp(0.0, 1.0) : 0.0;
    final bool isOverBudget = _totalShoppingCost > _budgetLimit;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Flexible(
                      child: Text(
                        'Live Shopping Tally',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Chip(
                      backgroundColor: isOverBudget ? Colors.red[100] : Colors.green[100],
                      label: Text(
                        isOverBudget ? 'OVER BUDGET' : 'WITHIN BUDGET',
                        style: TextStyle(
                          color: isOverBudget ? Colors.red[900] : Colors.green[900],
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Spent: \$${_totalShoppingCost.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isOverBudget ? Colors.red : Colors.deepPurple,
                      ),
                    ),
                    Text(
                      'Limit: \$${_budgetLimit.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: Colors.grey[200],
                    color: isOverBudget ? Colors.red : (progress > 0.8 ? Colors.orange : Colors.green),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('Adjust Budget: ', style: TextStyle(fontWeight: FontWeight.w500)),
                    Expanded(
                      child: Slider(
                        value: _budgetLimit,
                        min: 20,
                        max: 500,
                        divisions: 48,
                        label: '\$${_budgetLimit.toStringAsFixed(0)}',
                        activeColor: Colors.deepPurple,
                        onChanged: (val) {
                          setState(() {
                            _budgetLimit = val;
                            _checkBudgetAlert();
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Cart Items (${_shoppingList.length})',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            if (_shoppingList.isNotEmpty)
              TextButton(
                onPressed: () {
                  setState(() {
                    _shoppingList.clear();
                    _checkBudgetAlert();
                  });
                },
                child: const Text('Clear Cart', style: TextStyle(color: Colors.red)),
              ),
          ],
        ),
        const SizedBox(height: 8),
        _shoppingList.isEmpty
            ? Container(
                padding: const EdgeInsets.all(32),
                alignment: Alignment.center,
                child: Column(
                  children: const [
                    Icon(Icons.shopping_bag_outlined, size: 48, color: Colors.grey),
                    SizedBox(height: 8),
                    Text('Your live supermarket cart is empty', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              )
            : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _shoppingList.length,
                itemBuilder: (context, index) {
                  final item = _shoppingList[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8.0),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.deepPurple[50],
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: item.discountPercent > 0
                          ? Text('Original: \$${item.price.toStringAsFixed(2)} (${item.discountPercent.toStringAsFixed(0)}% OFF)')
                          : null,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '\$${item.finalPrice.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.grey, size: 20),
                            onPressed: () {
                              setState(() {
                                _shoppingList.removeAt(index);
                                _checkBudgetAlert();
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ],
    );
  }

  // --- TAB 2: BUY VS SKIP DILEMMA MATRIX ---
  Widget _buildDilemmaMatrixView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.psychology, color: Colors.deepPurple),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Micro-Dilemma Decision Engine',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Stuck on buying something online or in-store? Calculate value score before wasting money.',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const Divider(height: 24),

                // Item Price Slider
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Item Cost:', style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('\$${_dilemmaPrice.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                Slider(
                  value: _dilemmaPrice,
                  min: 5,
                  max: 500,
                  divisions: 99,
                  activeColor: Colors.deepPurple,
                  onChanged: (v) {
                    setState(() {
                      _dilemmaPrice = v;
                      _recalculateDilemma();
                    });
                  },
                ),

                // Need Score Slider
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Practical Need Level (1-10):', style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('${_needRating.toStringAsFixed(0)} / 10', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                Slider(
                  value: _needRating,
                  min: 1,
                  max: 10,
                  divisions: 9,
                  activeColor: Colors.teal,
                  onChanged: (v) {
                    setState(() {
                      _needRating = v;
                      _recalculateDilemma();
                    });
                  },
                ),

                // Impulse Want Slider
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Impulse Desire (1-10):', style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('${_wantRating.toStringAsFixed(0)} / 10', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                Slider(
                  value: _wantRating,
                  min: 1,
                  max: 10,
                  divisions: 9,
                  activeColor: Colors.orange,
                  onChanged: (v) {
                    setState(() {
                      _wantRating = v;
                      _recalculateDilemma();
                    });
                  },
                ),

                // Regret Risk Slider
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Potential Regret Risk (1-10):', style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('${_regretRisk.toStringAsFixed(0)} / 10', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                Slider(
                  value: _regretRisk,
                  min: 1,
                  max: 10,
                  divisions: 9,
                  activeColor: Colors.red,
                  onChanged: (v) {
                    setState(() {
                      _regretRisk = v;
                      _recalculateDilemma();
                    });
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Verdict Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _dilemmaResultColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _dilemmaResultColor, width: 2),
          ),
          child: Column(
            children: [
              Icon(
                _dilemmaResultColor == Colors.green
                    ? Icons.check_circle
                    : (_dilemmaResultColor == Colors.orange ? Icons.warning : Icons.cancel),
                color: _dilemmaResultColor,
                size: 36,
              ),
              const SizedBox(height: 10),
              Text(
                'RECOMMENDED VERDICT',
                style: TextStyle(
                  color: _dilemmaResultColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _dilemmaResult,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[900],
                ),
                softWrap: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- TAB 3: QUICK STASH & SNIPPET DRAWER ---
  Widget _buildQuickStashView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Quick Clipboard & Memory Stash',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Store temporary wifi keys, tracking numbers, or notes for fast 1-tap copying across apps.',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _stashInputController,
                  decoration: const InputDecoration(
                    hintText: 'Enter note, code, or text snippet...',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAxisAlignment.center,
                  children: [
                    const Text('Category:', style: TextStyle(fontWeight: FontWeight.w600)),
                    ChoiceChip(
                      label: const Text('Snippet'),
                      selected: _selectedStashCategory == 'Snippet',
                      onSelected: (s) => setState(() => _selectedStashCategory = 'Snippet'),
                    ),
                    ChoiceChip(
                      label: const Text('Code'),
                      selected: _selectedStashCategory == 'Code',
                      onSelected: (s) => setState(() => _selectedStashCategory = 'Code'),
                    ),
                    ChoiceChip(
                      label: const Text('Password'),
                      selected: _selectedStashCategory == 'Password',
                      onSelected: (s) => setState(() => _selectedStashCategory = 'Password'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _addStashItem,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    icon: const Icon(Icons.bookmark_add),
                    label: const Text('Save To Floating Stash'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Stashed Items (${_stashList.length})',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        _stashList.isEmpty
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(24.0),
                  child: Text('No saved snippets in floating stash.'),
                ),
              )
            : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _stashList.length,
                itemBuilder: (context, index) {
                  final item = _stashList[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8.0),
                    child: ListTile(
                      leading: Icon(
                        item.category == 'Password'
                            ? Icons.lock
                            : (item.category == 'Code' ? Icons.qr_code : Icons.short_text),
                        color: Colors.deepPurple,
                      ),
                      title: SelectableText(
                        item.content,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        'Category: ${item.category}',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.copy, color: Colors.deepPurple),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Copied: "${item.content}" to clipboard!'),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.grey),
                            onPressed: () {
                              setState(() {
                                _stashList.removeAt(index);
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ],
    );
  }

  // --- TAB 4: FLOATING CONTROLLER & HUD SIMULATOR ---
  Widget _buildFloatingControllerView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.widgets, color: Colors.deepPurple),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Floating Assistive HUD Manager',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Simulate system permissions and dynamic quick-access overlay controls.',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const Divider(height: 24),

                SwitchListTile(
                  title: const Text('Display Above Other Apps', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text('Keeps mini decision dock accessible everywhere'),
                  value: _isFloatingOverlayActive,
                  activeColor: Colors.deepPurple,
                  onChanged: (val) {
                    setState(() {
                      _isFloatingOverlayActive = val;
                      _activeNotification = val ? 'Floating Assistive Dock Running' : 'Overlay Paused';
                    });
                  },
                ),

                const Divider(),

                const Text('Quick Trigger Actions:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _activeNotification = '⚡ Rapid Cart Tally Triggered';
                        });
                      },
                      icon: const Icon(Icons.add_shopping_cart, size: 18),
                      label: const Text('Quick Cart Add'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _activeNotification = '💡 Quick Dilemma Scanner Active';
                        });
                      },
                      icon: const Icon(Icons.bolt, size: 18),
                      label: const Text('Instant Verdict'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _activeNotification = '📋 Clipboard Stashed';
                        });
                      },
                      icon: const Icon(Icons.paste, size: 18),
                      label: const Text('Auto-Paste Stash'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Live HUD Engagement Stats
        Card(
          color: Colors.deepPurple[900],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.stars, color: Colors.amber),
                    SizedBox(width: 8),
                    Text(
                      'Daily Engagement Stats',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildEngagementMetric('Impulse Saved', '\$140.00'),
                    _buildEngagementMetric('Decisions Made', '28'),
                    _buildEngagementMetric('Stash Items', '${_stashList.length}'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEngagementMetric(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}