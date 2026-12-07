import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const ReplyCraftApp());
}

class ReplyCraftApp extends StatelessWidget {
  const ReplyCraftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ReplyCraft',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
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

  final List<Widget> _pages = const [
    ToneStudioPage(),
    ChatSimulatorPage(),
    NotificationPreviewPage(),
    VaultTemplatesPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        backgroundColor: const Color(0xFF1E293B),
        indicatorColor: Colors.indigo,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.tune, color: Colors.white70),
            selectedIcon: Icon(Icons.tune, color: Colors.white),
            label: 'Tone Studio',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum, color: Colors.white70),
            selectedIcon: Icon(Icons.forum, color: Colors.white),
            label: 'Sim Lab',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_active, color: Colors.white70),
            selectedIcon: Icon(Icons.notifications_active, color: Colors.white),
            label: 'Floating View',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_stories, color: Colors.white70),
            selectedIcon: Icon(Icons.auto_stories, color: Colors.white),
            label: 'Quick Vault',
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// PAGE 1: TONE STUDIO
// -----------------------------------------------------------------------------
class ToneStudioPage extends StatefulWidget {
  const ToneStudioPage({super.key});

  @override
  State<ToneStudioPage> createState() => _ToneStudioPageState();
}

class _ToneStudioPageState extends State<ToneStudioPage> {
  final TextEditingController _draftController = TextEditingController(
    text: "I can't come to your event this weekend because I'm exhausted.",
  );

  double _politeness = 80;
  double _firmness = 60;
  double _brevity = 50;
  double _humor = 30;

  String _selectedCategory = 'Declining Invitations';

  final List<String> _categories = [
    'Declining Invitations',
    'Work Boundaries',
    'Awkward Money & Loans',
    'Dating & Banter',
    'Late / Delay Apologies',
  ];

  List<String> _generateVariations() {
    final raw = _draftController.text.trim();
    if (raw.isEmpty) return ["Please enter a draft message above."];

    String pTag = _politeness > 70 ? "super polite" : "direct";
    String fTag = _firmness > 70 ? "rock-solid boundary" : "soft option";
    String bTag = _brevity > 60 ? "short & crisp" : "detailed context";

    return [
      "Option A (Balanced - $pTag):\n\"Hey! Thanks so much for thinking of me. Unfortunately, I won't be able to make it this weekend as I really need to recharge. Hope you all have an amazing time!\"",
      "Option B (Firm & Professional - $fTag):\n\"I appreciate the invitation! However, my schedule is completely maxed out right now, so I'll have to pass this time. Let's catch up soon.\"",
      "Option C (Short & Direct - $bTag):\n\"Hey there! Can't make it this weekend, but thanks for inviting me! Have fun!\"",
      "Option D (Humorous & Casual):\n\"My social battery is at 1% this weekend, so I'm forced into human maintenance mode! Wish I could be there—have extra fun for me!\"",
    ];
  }

  @override
  Widget build(BuildContext context) {
    final variations = _generateVariations();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.psychology, color: Colors.indigoAccent),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Message Tone Rewriter',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  softWrap: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Stop overthinking texts. Draft what you want to say, adjust tones, and get perfect responses.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 16),

          // Category Selector
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((cat) {
                final isSelected = cat == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: Colors.indigo,
                    backgroundColor: const Color(0xFF1E293B),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontSize: 12,
                    ),
                    onSelected: (val) {
                      setState(() {
                        _selectedCategory = cat;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          // Input Box
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.indigo.withOpacity(0.4)),
            ),
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _draftController,
              maxLines: 3,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: const InputDecoration(
                hintText: 'Type your rough thought here...',
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          const SizedBox(height: 20),

          // Tone Sliders
          const Text(
            'Fine-Tune Tone Sliders',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),

          _buildSliderTile('Politeness', _politeness, Colors.teal, (val) {
            setState(() => _politeness = val);
          }),
          _buildSliderTile('Firmness / Boundaries', _firmness, Colors.amber, (val) {
            setState(() => _firmness = val);
          }),
          _buildSliderTile('Brevity (Shortness)', _brevity, Colors.blue, (val) {
            setState(() => _brevity = val);
          }),
          _buildSliderTile('Humor / Playfulness', _humor, Colors.purpleAccent, (val) {
            setState(() => _humor = val);
          }),

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Crafted Output Variants',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '${variations.length} Options',
                style: const TextStyle(color: Colors.indigoAccent, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Output Cards
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: variations.length,
            itemBuilder: (context, index) {
              final text = variations[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text,
                      style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
                      softWrap: true,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.copy, color: Colors.tealAccent, size: 20),
                          tooltip: 'Copy Text',
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: text));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Copied response to clipboard!'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.share, color: Colors.blueAccent, size: 20),
                          tooltip: 'Quick Share',
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Simulated sharing action!')),
                            );
                          },
                        ),
                      ],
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

  Widget _buildSliderTile(
    String label,
    double value,
    Color activeColor,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            Text('${value.round()}%', style: TextStyle(color: activeColor, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: 100,
          activeColor: activeColor,
          inactiveColor: Colors.white70,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// PAGE 2: CHAT SIMULATOR (ROLEPLAY LAB)
// -----------------------------------------------------------------------------
class ChatSimulatorPage extends StatefulWidget {
  const ChatSimulatorPage({super.key});

  @override
  State<ChatSimulatorPage> createState() => _ChatSimulatorPageState();
}

class _ChatSimulatorPageState extends State<ChatSimulatorPage> {
  String _selectedPersona = 'Boss (Overtime Request)';
  final TextEditingController _msgInputController = TextEditingController();

  final List<Map<String, String>> _personas = [
    {
      'title': 'Boss (Overtime Request)',
      'initial': 'Hey, I need you to work on this proposal over Saturday and Sunday.',
    },
    {
      'title': 'Friend (Asking Money Loan)',
      'initial': 'Bro, can you transfer me \$200? I swear I will pay you back next Monday.',
    },
    {
      'title': 'Landlord (Unannounced Visit)',
      'initial': 'I will be coming by the house in 20 minutes to inspect the apartment.',
    },
  ];

  late List<Map<String, String>> _messages;

  @override
  void initState() {
    super.initState();
    _resetChat();
  }

  void _resetChat() {
    final current = _personas.firstWhere((p) => p['title'] == _selectedPersona);
    _messages = [
      {'sender': 'them', 'text': current['initial']!},
    ];
  }

  void _sendMessage() {
    final text = _msgInputController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add({'sender': 'me', 'text': text});
      _msgInputController.clear();
    });

    // Simulate smart partner response
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        if (_selectedPersona.contains('Boss')) {
          _messages.add({
            'sender': 'them',
            'text': 'I understand your position. Can you at least wrap up the summary deck on Monday morning first thing?'
          });
        } else if (_selectedPersona.contains('Friend')) {
          _messages.add({
            'sender': 'them',
            'text': 'Alright no problem, thanks for letting me know upfront. Hope everything is cool!'
          });
        } else {
          _messages.add({
            'sender': 'them',
            'text': 'Okay, let us reschedule for tomorrow afternoon at 4 PM then.'
          });
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          color: const Color(0xFF1E293B),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Conversation Roleplay Lab',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'Practice tricky text conversations safely before replying in real life.',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 12),
              DropdownButton<String>(
                value: _selectedPersona,
                isExpanded: true,
                dropdownColor: const Color(0xFF1E293B),
                style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold),
                items: _personas.map((p) {
                  return DropdownMenuItem<String>(
                    value: p['title'],
                    child: Text(p['title']!),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      _selectedPersona = val;
                      _resetChat();
                    });
                  }
                },
              ),
            ],
          ),
        ),

        // Chat Stream
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _messages.length,
            itemBuilder: (context, index) {
              final msg = _messages[index];
              final isMe = msg['sender'] == 'me';
              return Align(
                alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                  ),
                  decoration: BoxDecoration(
                    color: isMe ? Colors.indigo : const Color(0xFF334155),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(12),
                      topRight: const Radius.circular(12),
                      bottomLeft: Radius.circular(isMe ? 12 : 0),
                      bottomRight: Radius.circular(isMe ? 0 : 12),
                    ),
                  ),
                  child: Text(
                    msg['text']!,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    softWrap: true,
                  ),
                ),
              );
            },
          ),
        ),

        // Input row
        Container(
          padding: const EdgeInsets.all(12),
          color: const Color(0xFF1E293B),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _msgInputController,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: const InputDecoration(
                    hintText: 'Type your trial response...',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: Colors.indigoAccent),
                onPressed: _sendMessage,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// PAGE 3: NOTIFICATION & FLOATING BUBBLE SIMULATOR
// -----------------------------------------------------------------------------
class NotificationPreviewPage extends StatefulWidget {
  const NotificationPreviewPage({super.key});

  @override
  State<NotificationPreviewPage> createState() => _NotificationPreviewPageState();
}

class _NotificationPreviewPageState extends State<NotificationPreviewPage> {
  bool _showFloatingOverlay = true;
  bool _showBannerNotification = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.notifications_active, color: Colors.tealAccent),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Floating Assist & Notification Preview',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  softWrap: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Check how your message looks as a notification banner before sending it to ensure maximum clarity.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 20),

          // Switches
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Simulate Lockscreen Banner', style: TextStyle(color: Colors.white, fontSize: 14)),
                  value: _showBannerNotification,
                  activeColor: Colors.tealAccent,
                  onChanged: (val) => setState(() => _showBannerNotification = val),
                ),
                const Divider(color: Colors.white70),
                SwitchListTile(
                  title: const Text('Simulate Floating Quick Assistant Bubble', style: TextStyle(color: Colors.white, fontSize: 14)),
                  value: _showFloatingOverlay,
                  activeColor: Colors.tealAccent,
                  onChanged: (val) => setState(() => _showFloatingOverlay = val),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Live Screen Context Simulation',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 12),

          // Simulated Phone Frame
          Container(
            height: 380,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey.withOpacity(0.4), width: 3),
            ),
            child: Stack(
              children: [
                // Mock App background inside phone frame
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.chat_bubble_outline, color: Colors.white70, size: 48),
                      const SizedBox(height: 8),
                      Text(
                        'WhatsApp / Messages Context',
                        style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 12),
                      ),
                    ],
                  ),
                ),

                // Banner Preview
                if (_showBannerNotification)
                  Positioned(
                    top: 16,
                    left: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B).withOpacity(0.95),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(color: Colors.black87, blurRadius: 10, offset: Offset(0, 4)),
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.indigo,
                            radius: 16,
                            child: const Icon(Icons.person, color: Colors.white, size: 18),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Outgoing Preview', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                                SizedBox(height: 2),
                                Text(
                                  'Hey! Thanks so much for thinking of me. Unfortunately...',
                                  style: TextStyle(color: Colors.grey, fontSize: 11),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Floating Bubble Simulation
                if (_showFloatingOverlay)
                  Positioned(
                    bottom: 20,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.teal,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.tealAccent, blurRadius: 8, spreadRadius: 1),
                        ],
                      ),
                      child: const Icon(Icons.auto_fix_high, color: Colors.white, size: 24),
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
// PAGE 4: QUICK VAULT & TEMPLATES
// -----------------------------------------------------------------------------
class VaultTemplatesPage extends StatefulWidget {
  const VaultTemplatesPage({super.key});

  @override
  State<VaultTemplatesPage> createState() => _VaultTemplatesPageState();
}

class _VaultTemplatesPageState extends State<VaultTemplatesPage> {
  final List<Map<String, String>> _vault = [
    {
      'title': 'Polite Payment Reminder',
      'text': 'Hi [Name], hope you are well! Just checking in regarding the pending \$150 from last week. Let me know when you can send it over. Thanks!',
      'tag': 'Finance',
    },
    {
      'title': 'Declining Weekend Work',
      'text': 'Hi team, I am currently away from my workspace for the weekend without laptop access. I will review this first thing Monday morning!',
      'tag': 'Work',
    },
    {
      'title': 'Canceling Plans Last Minute',
      'text': 'Hey! I am so sorry, but something unexpected came up and I won\'t be able to make it today. Can we reschedule for next week?',
      'tag': 'Social',
    },
    {
      'title': 'Setting Boundary on Calls',
      'text': 'Hey! I am in back-to-back meetings right now. Please drop a text message here with the details and I will reply as soon as I am free.',
      'tag': 'Boundary',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.auto_stories, color: Colors.amberAccent),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Quick Response Vault',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  softWrap: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Ready-to-use micro-templates for everyday awkward situations.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _vault.length,
            itemBuilder: (context, index) {
              final item = _vault[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white70),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            item['title']!,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                            softWrap: true,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.indigo.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item['tag']!,
                            style: const TextStyle(color: Colors.indigoAccent, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['text']!,
                      style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.3),
                      softWrap: true,
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        icon: const Icon(Icons.copy, size: 16, color: Colors.tealAccent),
                        label: const Text('Copy Response', style: TextStyle(color: Colors.tealAccent, fontSize: 12)),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: item['text']!));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Copied template to clipboard!'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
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
}