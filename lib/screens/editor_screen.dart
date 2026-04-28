import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/toast_overlay.dart';

class EditorScreen extends StatefulWidget {
  final void Function(int page) onNavigate;

  const EditorScreen({super.key, required this.onNavigate});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen>
    with TickerProviderStateMixin {
  // Floating animation for the 3D character
  late AnimationController _floatController;
  late Animation<double> _floatAnim;

  // Rotation animation when user drags the character
  late AnimationController _rotateController;
  double _rotateY = 0.0;
  double _dragStartX = 0.0;

  int _activeToolIndex = 1; // Boolean selected by default

  final List<Map<String, dynamic>> _tools = [
    {'icon': Icons.copy_outlined, 'label': 'Duplicate', 'toast': 'Duplicated!'},
    {
      'icon': Icons.tonality,
      'label': 'Boolean',
      'toast': 'Boolean union selected',
    },
    {'icon': Icons.open_with, 'label': 'Loose', 'toast': 'Move mode on'},
    {'icon': Icons.group_work_outlined, 'label': 'Group', 'toast': 'Grouped!'},
    {
      'icon': Icons.view_in_ar_outlined,
      'label': 'Studs',
      'toast': 'Studs visible',
    },
  ];

  @override
  void initState() {
    super.initState();

    // Gentle float up/down loop
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    _floatAnim = Tween<double>(begin: 0, end: -14).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _rotateController = AnimationController(
      vsync: this,
      duration: Duration.zero,
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  void _onDragStart(DragStartDetails d) {
    _floatController.stop();
    _dragStartX = d.globalPosition.dx;
  }

  void _onDragUpdate(DragUpdateDetails d) {
    final delta = (d.globalPosition.dx - _dragStartX) * 0.5;
    setState(() => _rotateY = delta * math.pi / 180);
  }

  void _onDragEnd(DragEndDetails _) {
    setState(() => _rotateY = 0);
    _floatController.repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // Dot grid background
          const _GridBackground(),

          // Status bar area spacer
          SafeArea(child: Container()),

          // Header
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _IconButton(
                    icon: Icons.arrow_back,
                    onTap: () => widget.onNavigate(0),
                  ),
                  Text(
                    'Lucky Turtle',
                    style: GoogleFonts.syne(
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      _PillChip(label: '100%'),
                      const SizedBox(width: 8),
                      _PillChip(label: 'Front'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 3D Floating Character (center stage)
          Center(
            child: AnimatedBuilder(
              animation: _floatAnim,
              builder: (_, child) {
                return Transform.translate(
                  offset: Offset(0, _floatAnim.value),
                  child: child,
                );
              },
              child: GestureDetector(
                onHorizontalDragStart: _onDragStart,
                onHorizontalDragUpdate: _onDragUpdate,
                onHorizontalDragEnd: _onDragEnd,
                child: _CharacterWithBoundingBox(rotateY: _rotateY),
              ),
            ),
          ),

          // Editor Toolbar at bottom
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: _EditorToolbar(
              tools: _tools,
              activeIndex: _activeToolIndex,
              onToolTap: (i) {
                setState(() => _activeToolIndex = i);
                ToastOverlay.show(context, _tools[i]['toast'] as String);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Grid Background ──────────────────────────────────────────────────────────
class _GridBackground extends StatelessWidget {
  const _GridBackground();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(child: CustomPaint(painter: _GridPainter()));
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 1;
    const step = 28.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

// ── 3D Character with Bounding Box ───────────────────────────────────────────
class _CharacterWithBoundingBox extends StatelessWidget {
  final double rotateY;

  const _CharacterWithBoundingBox({required this.rotateY});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 320,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Bounding box selection indicator
          CustomPaint(
            size: const Size(240, 300),
            painter: _BoundingBoxPainter(),
          ),

          // Dimension labels
          const Positioned(
            bottom: 6,
            left: 0,
            right: 0,
            child: Center(child: _DimLabel(text: '180px')),
          ),
          const Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Center(
              child: RotatedBox(
                quarterTurns: 1,
                child: _DimLabel(text: '224px'),
              ),
            ),
          ),

          // The 3D character sphere
          Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(rotateY),
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const RadialGradient(
                  center: Alignment(-0.3, -0.3),
                  radius: 0.85,
                  colors: [
                    Color(0xFFF5EF80),
                    Color(0xFFDFFF00),
                    Color(0xFFAACC00),
                    Color(0xFF7A9900),
                  ],
                  stops: [0.0, 0.4, 0.7, 1.0],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                  BoxShadow(
                    color: const Color(0xFFDFFF00).withOpacity(0.2),
                    blurRadius: 40,
                    spreadRadius: 5,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text('🐢', style: TextStyle(fontSize: 90)),
            ),
          ),

          // Ground shadow (shrinks as character floats up — handled by parent)
          Positioned(
            bottom: 20,
            child: Container(
              width: 120,
              height: 18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(60),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 18,
                    spreadRadius: 6,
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

class _BoundingBoxPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Corner handles
    final handlePaint = Paint()..color = Colors.white;
    final borderPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const h = 10.0;
    final corners = [
      Offset(-h / 2, -h / 2),
      Offset(size.width - h / 2, -h / 2),
      Offset(-h / 2, size.height - h / 2),
      Offset(size.width - h / 2, size.height - h / 2),
    ];
    for (final c in corners) {
      final rect = Rect.fromLTWH(c.dx, c.dy, h, h);
      canvas.drawRect(rect, handlePaint);
      canvas.drawRect(rect, borderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

class _DimLabel extends StatelessWidget {
  final String text;
  const _DimLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFDFFF00).withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFDFFF00).withOpacity(0.4)),
      ),
      child: Text(
        text,
        style: GoogleFonts.dmSans(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: const Color(0xFFDFFF00),
        ),
      ),
    );
  }
}

// ── Editor Toolbar ────────────────────────────────────────────────────────────
class _EditorToolbar extends StatelessWidget {
  final List<Map<String, dynamic>> tools;
  final int activeIndex;
  final void Function(int) onToolTap;

  const _EditorToolbar({
    required this.tools,
    required this.activeIndex,
    required this.onToolTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A).withOpacity(0.92),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(tools.length, (i) {
            final t = tools[i];
            final active = i == activeIndex;
            return GestureDetector(
              onTap: () => onToolTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: active
                            ? const Color(0xFFDFFF00).withOpacity(0.2)
                            : Colors.white.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(13),
                        border: active
                            ? Border.all(
                                color: const Color(0xFFDFFF00).withOpacity(0.4),
                              )
                            : null,
                      ),
                      child: Icon(
                        t['icon'] as IconData,
                        color: active
                            ? const Color(0xFFDFFF00)
                            : AppColors.muted,
                        size: 18,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      t['label'] as String,
                      style: GoogleFonts.dmSans(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: active
                            ? const Color(0xFFDFFF00)
                            : AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ── Small reusable widgets ────────────────────────────────────────────────────
class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

class _PillChip extends StatelessWidget {
  final String label;
  const _PillChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.muted,
          ),
        ),
      ),
    );
  }
}
