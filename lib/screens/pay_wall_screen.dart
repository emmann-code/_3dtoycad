import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/toast_overlay.dart';

class PaywallScreen extends StatefulWidget {
  final void Function(int page) onNavigate;

  const PaywallScreen({super.key, required this.onNavigate});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen>
    with SingleTickerProviderStateMixin {
  bool _yearlySelected = true;

  late AnimationController _btnController;
  late Animation<double> _btnScale;

  @override
  void initState() {
    super.initState();
    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.96,
      upperBound: 1.0,
      value: 1.0,
    );
    _btnScale = _btnController;
  }

  @override
  void dispose() {
    _btnController.dispose();
    super.dispose();
  }

  void _handleSubscribe() async {
    await _btnController.reverse();
    await _btnController.forward();
    if (!mounted) return;
    ToastOverlay.show(context, '🎉 Welcome to ToyCad Pro!');
    await Future.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    widget.onNavigate(0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paywallBg,
      body: Column(
        children: [
          // White top section
          _buildTopSection(),
          // Pricing + CTA
          Expanded(child: _buildBottomSection(context)),
        ],
      ),
    );
  }

  Widget _buildTopSection() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 12, 28, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar with Get Started
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () => widget.onNavigate(0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.yellow,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Text(
                        'Get Started',
                        style: GoogleFonts.dmSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Discover\nToyCad\'s Full\nPotential',
                style: GoogleFonts.syne(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Subscribe today to enjoy Premium Access',
                style: GoogleFonts.dmSans(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 22),
              _CheckItem(text: 'Save and Download Your Creations'),
              _CheckItem(text: 'Exclusive Toys Library'),
              _CheckItem(text: 'Step-by-Step Tutorials'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        children: [
          // Price cards
          Row(
            children: [
              Expanded(
                child: _PriceCard(
                  title: 'Monthly',
                  price: '\$6.99',
                  subtitle: 'Month-to-month.\nCancel anytime!',
                  isYearly: false,
                  isSelected: !_yearlySelected,
                  onTap: () => setState(() => _yearlySelected = false),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _PriceCard(
                  title: 'Yearly',
                  price: '\$49.99',
                  subtitle: 'Save more with an\nannual subscription.',
                  isYearly: true,
                  isSelected: _yearlySelected,
                  onTap: () => setState(() => _yearlySelected = true),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Subscribe Button
          ScaleTransition(
            scale: _btnScale,
            child: GestureDetector(
              onTap: _handleSubscribe,
              child: Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.yellow,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.yellow.withOpacity(0.3),
                      blurRadius: 30,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.layers_outlined,
                      color: Colors.black,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Subscribe',
                      style: GoogleFonts.syne(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'By subscribing you agree to our Terms & Conditions',
            textAlign: TextAlign.center,
            style: GoogleFonts.dmSans(
              fontSize: 9,
              color: const Color(0xFF444444),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Check Item ────────────────────────────────────────────────────────────────
class _CheckItem extends StatelessWidget {
  final String text;
  const _CheckItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: AppColors.yellow,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, size: 13, color: Colors.black),
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: GoogleFonts.dmSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Price Card ────────────────────────────────────────────────────────────────
class _PriceCard extends StatelessWidget {
  final String title;
  final String price;
  final String subtitle;
  final bool isYearly;
  final bool isSelected;
  final VoidCallback onTap;

  const _PriceCard({
    required this.title,
    required this.price,
    required this.subtitle,
    required this.isYearly,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 160,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isYearly ? Colors.transparent : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isSelected ? AppColors.yellow : Colors.transparent,
            width: isSelected ? 2.5 : 0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.yellow.withOpacity(0.15),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ]
              : [],
        ),
        child: Stack(
          children: [
            if (isYearly)
              Positioned(
                top: -30,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '-40%',
                      style: GoogleFonts.dmSans(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isYearly ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  price,
                  style: GoogleFonts.syne(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: isYearly ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dmSans(
                    fontSize: 9,
                    color: Colors.grey,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
