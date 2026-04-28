import 'package:_3dtoycad/widgets/bottomnav.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/toast_overlay.dart';

class DashboardScreen extends StatefulWidget {
  final void Function(int page) onNavigate;

  const DashboardScreen({super.key, required this.onNavigate});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  bool _isStartTab = true;

  // Cards animate in on first load
  late AnimationController _animController;
  late List<Animation<double>> _fadeAnims;

  final List<Map<String, dynamic>> _workItems = [
    {
      'title': 'Lucky Turtle',
      'date': 'Apr 24, 11:38 AM',
      'emoji': '🐢',
      'color': Color(0xFFDFFF00),
    },
    {
      'title': 'Pig & Skate',
      'date': 'Apr 18, 3:59 PM',
      'emoji': '🐷',
      'color': Colors.lightBlueAccent,
    },
    {
      'title': 'Little Fox',
      'date': 'Apr 12, 10:11 AM',
      'emoji': '🦊',
      'color': Colors.orangeAccent,
    },
    {
      'title': 'Zebra',
      'date': 'Apr 10, 8:44 PM',
      'emoji': '🦓',
      'color': Colors.white70,
    },
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    // Stagger 5 elements
    _fadeAnims = List.generate(5, (i) {
      final start = i * 0.12;
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _animController,
          curve: Interval(
            start,
            (start + 0.4).clamp(0, 1),
            curve: Curves.easeOut,
          ),
        ),
      );
    });
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Widget _fadeIn(int index, Widget child) {
    return FadeTransition(
      opacity: _fadeAnims[index.clamp(0, 4)],
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
            .animate(
              CurvedAnimation(parent: _animController, curve: Curves.easeOut),
            ),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    _fadeIn(0, _buildHeader()),
                    const SizedBox(height: 20),
                    _fadeIn(1, _buildToggle()),
                    const SizedBox(height: 28),
                    _fadeIn(2, _buildSectionLabel('Tutorials')),
                    const SizedBox(height: 14),
                    _fadeIn(2, _buildTutorialScroll()),
                    const SizedBox(height: 28),
                    _fadeIn(3, _buildSectionLabel('My Last Work')),
                    const SizedBox(height: 14),
                    _fadeIn(4, _buildWorkGrid()),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 0,
        onNavigate: widget.onNavigate,
        onAddTap: () => widget.onNavigate(1),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Logo
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFE8D300), Color(0xFFDFFF00)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFDFFF00).withOpacity(0.35),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'TC',
            style: GoogleFonts.syne(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ),
        // Full Power button
        InkWell(
          onTap: () => widget.onNavigate(2),
          borderRadius: BorderRadius.circular(50),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const Icon(Icons.bolt, color: Color(0xFFDFFF00), size: 16),
                const SizedBox(width: 6),
                Text(
                  'Full Power',
                  style: GoogleFonts.dmSans(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          _toggleTab(
            'Start',
            _isStartTab,
            () => setState(() => _isStartTab = true),
          ),
          _toggleTab(
            'My Recent',
            !_isStartTab,
            () => setState(() => _isStartTab = false),
          ),
        ],
      ),
    );
  }

  Widget _toggleTab(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? Colors.black : Colors.transparent,
            borderRadius: BorderRadius.circular(46),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 8,
                    ),
                  ]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.dmSans(
              color: active ? Colors.white : AppColors.muted,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: GoogleFonts.dmSans(
        color: AppColors.muted,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.0,
      ),
    );
  }

  Widget _buildTutorialScroll() {
    final tutorials = [
      {
        'title': 'Draw a Chick',
        'color': const Color(0xFFE8D300),
        'emoji': '🐣',
      },
      {
        'title': 'Draw a Teddy Bear',
        'color': const Color(0xFFE06020),
        'emoji': '🧸',
      },
      {
        'title': 'Build a Robot',
        'color': const Color(0xFF3A8FD4),
        'emoji': '🤖',
      },
    ];
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tutorials.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, i) {
          final t = tutorials[i];
          return _TutorialCard(
            title: t['title'] as String,
            emoji: t['emoji'] as String,
            color: t['color'] as Color,
            onTap: () => widget.onNavigate(1),
          );
        },
      ),
    );
  }

  Widget _buildWorkGrid() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.9,
      ),
      itemCount: _workItems.length,
      itemBuilder: (context, i) {
        final w = _workItems[i];
        return _WorkCard(
          title: w['title'] as String,
          date: w['date'] as String,
          emoji: w['emoji'] as String,
          accentColor: w['color'] as Color,
          onTap: () => widget.onNavigate(1),
        );
      },
    );
  }
}

// ── Tutorial Card ──────────────────────────────────────────────────────────────
class _TutorialCard extends StatefulWidget {
  final String title;
  final String emoji;
  final Color color;
  final VoidCallback onTap;

  const _TutorialCard({
    required this.title,
    required this.emoji,
    required this.color,
    required this.onTap,
  });

  @override
  State<_TutorialCard> createState() => _TutorialCardState();
}

class _TutorialCardState extends State<_TutorialCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 155,
        height: 140,
        transform: Matrix4.identity()..scale(_pressed ? 0.95 : 1.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [widget.color, widget.color.withOpacity(0.75)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            Text(
              widget.title,
              style: GoogleFonts.syne(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                color: Colors.black,
                height: 1.2,
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Text(widget.emoji, style: const TextStyle(fontSize: 40)),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Work Card ─────────────────────────────────────────────────────────────────
class _WorkCard extends StatefulWidget {
  final String title;
  final String date;
  final String emoji;
  final Color accentColor;
  final VoidCallback onTap;

  const _WorkCard({
    required this.title,
    required this.date,
    required this.emoji,
    required this.accentColor,
    required this.onTap,
  });

  @override
  State<_WorkCard> createState() => _WorkCardState();
}

class _WorkCardState extends State<_WorkCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _hovered
                  ? AppColors.yellow.withOpacity(0.3)
                  : AppColors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.date,
                style: GoogleFonts.dmSans(fontSize: 9, color: AppColors.muted),
              ),
              const SizedBox(height: 5),
              Text(
                widget.title,
                style: GoogleFonts.syne(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    widget.emoji,
                    style: TextStyle(
                      fontSize: 48,
                      color: widget.accentColor.withOpacity(0.8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
