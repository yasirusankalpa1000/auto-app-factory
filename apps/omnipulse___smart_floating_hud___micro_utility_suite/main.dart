import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const OmniPulseApp());
}

class OmniPulseApp extends StatelessWidget {
  const OmniPulseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OmniPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF10121D),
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

class _MainHomeScreenState extends State<MainHomeScreen> with SingleTickerProviderStateMixin {
  int _selectedTabIndex = 0;

  // Floating HUD Overlay Position
  double _hudX = 20.0;
  double _hudY = 120.0;
  bool _isHudExpanded = false;
  bool _isNightFilterActive = false;
  int _dailyStreakCount = 5;

  @override
  Widget build(BuildContext context) {
    final mediaSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Main Content View
          SafeArea(
            child: Column(
              children: [
                _buildTopAppBar(context),
                Expanded(
                  child: IndexedStack(
                    index: _selectedTabIndex,
                    children: const [
                      DirectToolsTab(),
                      DecisionWheelTab(),
                      TextToolsTab(),
                      EngageArcadeTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Simulated Warm Night Screen Filter Overlay
          if (_isNightFilterActive)
            IgnorePointer(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.orange.withOpacity(0.18),
              ),
            ),

          // Draggable Smart Floating Assistant HUD
          Positioned(
            left: _hudX,
            top: _hudY,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _hudX = (_hudX + details.delta.dx).clamp(10.0, mediaSize.width - 70.0);
                  _hudY = (_hudY + details.delta.dy).clamp(40.0, mediaSize.height - 120.0);
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _isHudExpanded ? 240.0 : 56.0,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade900.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(28.0),
                  border: Border.all(color: Colors.indigoAccent, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: _isHudExpanded ? _buildExpandedHudContent() : _buildCollapsedHudIcon(),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.indigo.shade900, width: 0.8)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedTabIndex,
          onTap: (index) {
            setState(() {
              _selectedTabIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF161928),
          selectedItemColor: Colors.indigoAccent,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 11,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.bolt),
              label: 'Direct Tools',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.pie_chart),
              label: 'Decider',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.content_copy),
              label: 'Text Lab',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.games),
              label: 'Streak Arcade',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      color: const Color(0xFF161928),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: const Icon(Icons.widgets, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'OmniPulse HUD',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.0,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAxisAlignment.center,
            children: [
              Chip(
                avatar: const Icon(Icons.star, color: Colors.amber, size: 16),
                label: Text(
                  'Streak: $_dailyStreakCount d',
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
                backgroundColor: Colors.indigo.shade900,
                padding: EdgeInsets.zero,
              ),
              IconButton(
                icon: Icon(
                  _isNightFilterActive ? Icons.flare : Icons.lightbulb,
                  color: _isNightFilterActive ? Colors.amber : Colors.grey,
                  size: 22,
                ),
                onPressed: () {
                  setState(() {
                    _isNightFilterActive = !_isNightFilterActive;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        _isNightFilterActive ? 'Warm Screen Filter Enabled' : 'Screen Filter Disabled',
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

  Widget _buildCollapsedHudIcon() {
    return InkWell(
      onTap: () {
        setState(() {
          _isHudExpanded = true;
        });
      },
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.tune, color: Colors.amber, size: 26),
        ],
      ),
    );
  }

  Widget _buildExpandedHudContent() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.bolt, color: Colors.amber, size: 18),
                  SizedBox(width: 4),
                  Text(
                    'Smart Floating HUD',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isHudExpanded = false;
                  });
                },
                child: const Icon(Icons.close, color: Colors.white70, size: 18),
              ),
            ],
          ),
          const Divider(color: Colors.indigoAccent, height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo.shade800,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  maximumSize: const Size(100, 36),
                ),
                onPressed: () {
                  setState(() => _selectedTabIndex = 0);
                },
                icon: const Icon(Icons.chat, size: 14, color: Colors.white),
                label: const FittedBox(child: Text('Direct Chat', style: TextStyle(fontSize: 10))),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo.shade800,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  maximumSize: const Size(100, 36),
                ),
                onPressed: () {
                  setState(() => _selectedTabIndex = 1);
                },
                icon: const Icon(Icons.pie_chart, size: 14, color: Colors.amber),
                label: const FittedBox(child: Text('Decider', style: TextStyle(fontSize: 10))),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// TAB 1: Direct Tools (WhatsApp Launcher, True Unit Price Comparator, Screen Ruler)
class DirectToolsTab extends StatefulWidget {
  const DirectToolsTab({Key? key}) : super(key: key);

  @override
  State<DirectToolsTab> createState() => _DirectToolsTabState();
}

class _DirectToolsTabState extends State<DirectToolsTab> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _msgController = TextEditingController();

  // Unit Price Comparator variables
  final TextEditingController _priceAController = TextEditingController();
  final TextEditingController _qtyAController = TextEditingController();
  final TextEditingController _priceBController = TextEditingController();
  final TextEditingController _qtyBController = TextEditingController();

  String _comparisonResult = 'Enter prices & quantities to find true savings value.';

  void _calculateBestValue() {
    final pA = double.tryParse(_priceAController.text);
    final qA = double.tryParse(_qtyAController.text);
    final pB = double.tryParse(_priceBController.text);
    final qB = double.tryParse(_qtyBController.text);

    if (pA != null && qA != null && pB != null && qB != null && qA > 0 && qB > 0) {
      final unitA = pA / qA;
      final unitB = pB / qB;

      setState(() {
        if (unitA < unitB) {
          final savings = ((unitB - unitA) / unitB * 100).toStringAsFixed(1);
          _comparisonResult = 'Option A is BETTER value!\n(\$$savings% cheaper per unit)';
        } else if (unitB < unitA) {
          final savings = ((unitA - unitB) / unitA * 100).toStringAsFixed(1);
          _comparisonResult = 'Option B is BETTER value!\n(\$$savings% cheaper per unit)';
        } else {
          _comparisonResult = 'Both options offer equal value per unit.';
        }
      });
    } else {
      setState(() {
        _comparisonResult = 'Please enter valid positive numbers for price and quantity.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section 1: Direct Launcher without saving contact
            _buildCardHeader(Icons.chat, 'Direct Message Launcher (No Save)', Colors.green),
            const SizedBox(height: 8),
            Card(
              color: const Color(0xFF1E2235),
              child: Padding(
                const EdgeInsets.all(14.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number (with country code)',
                        hintText: '+1234567890',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.phone, color: Colors.green),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _msgController,
                      decoration: const InputDecoration(
                        labelText: 'Optional Quick Message',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.chat, color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {
                          if (_phoneController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Please enter a valid phone number.')),
                            );
                            return;
                          }
                          final numStr = _phoneController.text.replaceAll(RegExp(r'[^0-9]'), '');
                          final msg = Uri.encodeComponent(_msgController.text);
                          final link = 'https://wa.me/$numStr?text=$msg';

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Direct Chat Link Generated: $link'),
                              action: SnackBarAction(
                                label: 'COPY LINK',
                                textColor: Colors.amber,
                                onPressed: () {},
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.share, color: Colors.white),
                        label: const Text('Generate Instant Direct Link', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Section 2: True Value Unit Price Calculator
            _buildCardHeader(Icons.calculate, 'True Price Unit Value Comparator', Colors.teal),
            const SizedBox(height: 8),
            Card(
              color: const Color(0xFF1E2235),
              child: Padding(
                const EdgeInsets.all(14.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Option A (Standard)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.tealAccent)),
                              const SizedBox(height: 6),
                              TextField(
                                controller: _priceAController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Price (\$)',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                controller: _qtyAController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Qty (g/ml/pcs)',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Option B (Bulk Pack)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amberAccent)),
                              const SizedBox(height: 6),
                              TextField(
                                controller: _priceBController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Price (\$)',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                controller: _qtyBController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Qty (g/ml/pcs)',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal.shade700,
                        minimumSize: const Size(double.infinity, 44),
                      ),
                      onPressed: _calculateBestValue,
                      icon: const Icon(Icons.monetization_on, color: Colors.white),
                      label: const Text('Compare True Unit Savings', style: TextStyle(color: Colors.white)),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _comparisonResult,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Section 3: Visual On-Screen Ruler
            _buildCardHeader(Icons.straighten, 'On-Screen Precision Ruler Tape', Colors.amber),
            const SizedBox(height: 8),
            Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.amber.shade900.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber),
              ),
              child: CustomPaint(
                painter: RulerPainter(),
                child: const Center(
                  child: Text(
                    'Visual mm Scale Guide',
                    style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardHeader(IconData icon, String title, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// Ruler Custom Painter
class RulerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.amber
      ..strokeWidth = 1.5;

    double x = 0;
    int step = 0;
    while (x < size.width) {
      double height = (step % 10 == 0) ? 25.0 : ((step % 5 == 0) ? 16.0 : 8.0);
      canvas.drawLine(Offset(x, 0), Offset(x, height), paint);
      canvas.drawLine(Offset(x, size.height), Offset(x, size.height - height), paint);
      x += 8.0;
      step++;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// TAB 2: Decision Engine (Wheel of Choice)
class DecisionWheelTab extends StatefulWidget {
  const DecisionWheelTab({Key? key}) : super(key: key);

  @override
  State<DecisionWheelTab> createState() => _DecisionWheelTabState();
}

class _DecisionWheelTabState extends State<DecisionWheelTab> with SingleTickerProviderStateMixin {
  final List<String> _options = ['Order Pizza', 'Cook Meal', 'Salad Bowl', 'Sushi Box', 'Burger Meal'];
  final TextEditingController _optionInputController = TextEditingController();

  late AnimationController _controller;
  late Animation<double> _animation;
  double _currentAngle = 0.0;
  String _selectedOption = 'Spin the wheel to solve indecision!';

  final List<Color> _wheelColors = [
    Colors.purple,
    Colors.indigo,
    Colors.blue,
    Colors.teal,
    Colors.green,
    Colors.orange,
    Colors.deepOrange,
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.decelerate);
    _controller.addListener(() {
      setState(() {
        _currentAngle = _animation.value;
      });
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _calculateWinner();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _optionInputController.dispose();
    super.dispose();
  }

  void _spinWheel() {
    if (_options.isEmpty) return;
    final randomRotations = 4 + math.Random().nextDouble() * 5;
    final targetAngle = _currentAngle + (randomRotations * 2 * math.pi);

    _animation = Tween<double>(begin: _currentAngle, end: targetAngle).animate(
      CurvedAnimation(parent: _controller, curve: Curves.decelerate),
    );

    _controller.forward(from: 0.0);
  }

  void _calculateWinner() {
    if (_options.isEmpty) return;
    final normalizedAngle = _currentAngle % (2 * math.pi);
    final sliceAngle = (2 * math.pi) / _options.length;
    final winningIndex = ((2 * math.pi - normalizedAngle) / sliceAngle).floor() % _options.length;

    setState(() {
      _selectedOption = 'DECISION: ${_options[winningIndex]}!';
    });
  }

  void _addOption() {
    final text = _optionInputController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _options.add(text);
        _optionInputController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Micro-Decision Solver Wheel',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 6),
            const Text(
              'Cannot decide daily choices? Let the engine pick instantly.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 16),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 220,
                  height: 220,
                  child: Transform.rotate(
                    angle: _currentAngle,
                    child: CustomPaint(
                      painter: WheelPainter(_options, _wheelColors),
                    ),
                  ),
                ),
                const Positioned(
                  top: 0,
                  child: Icon(Icons.arrow_drop_down, size: 40, color: Colors.amber),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              _selectedOption,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amberAccent),
            ),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigoAccent,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              onPressed: _spinWheel,
              icon: const Icon(Icons.refresh, color: Colors.white),
              label: const Text('SPIN WHEEL NOW', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _optionInputController,
                    decoration: const InputDecoration(
                      hintText: 'Add custom choice...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  style: IconButton.styleFrom(backgroundColor: Colors.indigo),
                  icon: const Icon(Icons.add, color: Colors.white),
                  onPressed: _addOption,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              children: List.generate(_options.length, (index) {
                return Chip(
                  label: Text(_options[index], style: const TextStyle(fontSize: 11, color: Colors.white)),
                  backgroundColor: _wheelColors[index % _wheelColors.length].withOpacity(0.6),
                  onDeleted: _options.length > 2
                      ? () {
                          setState(() {
                            _options.removeAt(index);
                          });
                        }
                      : null,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

// Wheel Painter Widget
class WheelPainter extends CustomPainter {
  final List<String> options;
  final List<Color> colors;

  WheelPainter(this.options, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    if (options.isEmpty) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final sweepAngle = (2 * math.pi) / options.length;

    for (int i = 0; i < options.length; i++) {
      final startAngle = i * sweepAngle;
      final paint = Paint()
        ..color = colors[i % colors.length]
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        paint,
      );

      // Draw Option Label Text
      final textAngle = startAngle + (sweepAngle / 2);
      final textX = center.dx + (radius * 0.6) * math.cos(textAngle);
      final textY = center.dy + (radius * 0.6) * math.sin(textAngle);

      final textSpan = TextSpan(
        text: options[i],
        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
      );

      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(textX - textPainter.width / 2, textY - textPainter.height / 2));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// TAB 3: Smart Text & Clipboard Tools
class TextToolsTab extends StatefulWidget {
  const TextToolsTab({Key? key}) : super(key: key);

  @override
  State<TextToolsTab> createState() => _TextToolsTabState();
}

class _TextToolsTabState extends State<TextToolsTab> {
  final TextEditingController _inputController = TextEditingController();
  String _processedOutput = '';

  void _cleanUrls() {
    final text = _inputController.text;
    final regExp = RegExp(r'https?://[^\s]+');
    final matches = regExp.allMatches(text).map((m) => m.group(0)).join('\n');
    setState(() {
      _processedOutput = matches.isNotEmpty ? matches : 'No URLs detected in text.';
    });
  }

  void _extractPhoneNumbers() {
    final text = _inputController.text;
    final regExp = RegExp(r'\+?[0-9]{8,15}');
    final matches = regExp.allMatches(text).map((m) => m.group(0)).join('\n');
    setState(() {
      _processedOutput = matches.isNotEmpty ? matches : 'No phone numbers extracted.';
    });
  }

  void _convertCase(bool uppercase) {
    setState(() {
      _processedOutput = uppercase ? _inputController.text.toUpperCase() : _inputController.text.toLowerCase();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Clipboard & Text Lab',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 6),
            const Text(
              'Clean copied text, sanitize URLs, or extract emergency numbers instantly.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _inputController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Paste messy clipboard text here...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: _cleanUrls,
                  icon: const Icon(Icons.share, size: 16),
                  label: const Text('Sanitize URLs'),
                ),
                ElevatedButton.icon(
                  onPressed: _extractPhoneNumbers,
                  icon: const Icon(Icons.phone, size: 16),
                  label: const Text('Extract Phones'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _convertCase(true),
                  icon: const Icon(Icons.text_fields, size: 16),
                  label: const Text('UPPERCASE'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _convertCase(false),
                  icon: const Icon(Icons.text_format, size: 16),
                  label: const Text('lowercase'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Processed Result:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2235),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.indigo.shade800),
              ),
              child: SelectableText(
                _processedOutput.isEmpty ? 'Your processed text result will show up here.' : _processedOutput,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// TAB 4: Engage Arcade & Streak Tools (Engagement Keep-Alive Feature)
class EngageArcadeTab extends StatefulWidget {
  const EngageArcadeTab({Key? key}) : super(key: key);

  @override
  State<EngageArcadeTab> createState() => _EngageArcadeTabState();
}

class _EngageArcadeTabState extends State<EngageArcadeTab> {
  bool _isScratchRevealed = false;
  int _reactionTimeMs = 0;
  bool _isGameActive = false;
  DateTime? _startTime;
  String _gameStatus = 'Tap START to test your reflex response speed!';

  void _startReflexGame() {
    setState(() {
      _isGameActive = true;
      _gameStatus = 'GET READY... Tap when screen turns GREEN!';
    });

    final delay = 1500 + math.Random().nextInt(2000);
    Future.delayed(Duration(milliseconds: delay), () {
      if (mounted && _isGameActive) {
        setState(() {
          _startTime = DateTime.now();
          _gameStatus = 'TAP NOW!';
        });
      }
    });
  }

  void _onReflexTap() {
    if (_isGameActive && _startTime != null) {
      final elapsed = DateTime.now().difference(_startTime!).inMilliseconds;
      setState(() {
        _reactionTimeMs = elapsed;
        _gameStatus = 'Reflex Score: ${elapsed}ms!';
        _isGameActive = false;
        _startTime = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Daily Anti-Burnout Micro Arcade',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 4),
            const Text(
              'Quick brain rest tools to reset daily phone fatigue.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 16),

            // Card 1: Daily Scratch Bonus
            const Text('Daily Loyalty Scratch Card', style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isScratchRevealed = true;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 110,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: _isScratchRevealed ? Colors.indigo.shade900 : Colors.grey.shade800,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber),
                ),
                child: Center(
                  child: _isScratchRevealed
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.stars, color: Colors.amber, size: 36),
                            SizedBox(height: 4),
                            Text(
                              'Scratch Reward: +100 Daily Pulse XP!',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ],
                        )
                      : const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.touch_app, color: Colors.grey, size: 32),
                            SizedBox(height: 4),
                            Text('TAP TO SCRATCH DAILY CARD', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                          ],
                        ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Card 2: Reflex Reaction Game
            const Text('Focus & Reflex Speedometer', style: TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _startTime != null ? _onReflexTap : null,
              child: Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: _startTime != null ? Colors.green.shade800 : const Color(0xFF1E2235),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.tealAccent),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _gameStatus,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 12),
                        if (!_isGameActive)
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                            onPressed: _startReflexGame,
                            child: const Text('START REFLEX TEST', style: TextStyle(color: Colors.white)),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}