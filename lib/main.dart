// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';

// void main() {
//   runApp(
//     DevicePreview(
//       enabled: !kReleaseMode,
//       builder: (context) => const ToyCadApp(),
//     ),
//   );
// }

// class ToyCadApp extends StatelessWidget {
//   const ToyCadApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       useInheritedMediaQuery: true, // Required for Device Preview
//       locale: DevicePreview.locale(context),
//       builder: DevicePreview.appBuilder,
//       theme: ThemeData.dark().copyWith(
//         scaffoldBackgroundColor: Colors.grey[900],
//         primaryColor: const Color(0xFFDFFF00),
//       ),
//       home: const MainNavigationScreen(),
//     );
//   }
// }

// // --- NAVIGATION ---

// class MainNavigationScreen extends StatefulWidget {
//   const MainNavigationScreen({super.key});

//   @override
//   State<MainNavigationScreen> createState() => _MainNavigationScreenState();
// }

// class _MainNavigationScreenState extends State<MainNavigationScreen> {
//   final PageController _controller = PageController(initialPage: 0);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: PageView(
//         controller: _controller,
//         children: const [DashboardPage(), EditorPage(), PaywallPage()],
//       ),
//     );
//   }
// }

// // --- PAGE 1: DASHBOARD ---

// class DashboardPage extends StatelessWidget {
//   const DashboardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 10),
//               _buildHeader(),
//               const SizedBox(height: 20),
//               _buildToggleSwitch(),
//               const SizedBox(height: 30),
//               const Text(
//                 "Tutorials",
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 15),
//               _buildTutorialScroll(),
//               const SizedBox(height: 30),
//               const Text(
//                 "My Last Work",
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 15),
//               Expanded(child: _buildWorkGrid()),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: _buildBottomNav(),
//     );
//   }

//   Widget _buildHeader() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         const Icon(Icons.blur_on, color: Color(0xFFDFFF00), size: 40),
//         TextButton.icon(
//           onPressed: () {},
//           icon: const Icon(Icons.bolt, color: Colors.white, size: 18),
//           label: const Text(
//             "Full Power",
//             style: TextStyle(color: Colors.white),
//           ),
//           style: TextButton.styleFrom(
//             backgroundColor: Colors.white12,
//             shape: const StadiumBorder(),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildToggleSwitch() {
//     return Container(
//       padding: const EdgeInsets.all(4),
//       decoration: BoxDecoration(
//         color: Colors.white10,
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.symmetric(vertical: 12),
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(25),
//               ),
//               child: const Text(
//                 "Start",
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Container(
//               alignment: Alignment.center,
//               child: const Text(
//                 "My Recent",
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTutorialScroll() {
//     return SizedBox(
//       height: 140,
//       child: ListView(
//         scrollDirection: Axis.horizontal,
//         children: [
//           _tutorialCard("Draw a Chick", Colors.yellow.shade700, Icons.egg),
//           _tutorialCard(
//             "Draw a Teddy Bear",
//             Colors.orange.shade800,
//             Icons.toys,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _tutorialCard(String title, Color color, IconData icon) {
//     return Container(
//       width: 160,
//       margin: const EdgeInsets.only(right: 15),
//       padding: const EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(24),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               color: Colors.black,
//               fontWeight: FontWeight.bold,
//               fontSize: 18,
//             ),
//           ),
//           const Spacer(),
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Icon(icon, size: 40, color: Colors.black26),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildWorkGrid() {
//     return GridView.count(
//       crossAxisCount: 2,
//       mainAxisSpacing: 15,
//       crossAxisSpacing: 15,
//       children: [
//         _workCard("Lucky Turtle", "Apr 24, 11:38 AM", const Color(0xFFDFFF00)),
//         _workCard("Pig and Skate", "Apr 18, 3:59 PM", Colors.lightBlueAccent),
//       ],
//     );
//   }

//   Widget _workCard(String title, String date, Color accent) {
//     return Container(
//       padding: const EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         color: Colors.white10,
//         borderRadius: BorderRadius.circular(24),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(date, style: const TextStyle(fontSize: 10, color: Colors.grey)),
//           const SizedBox(height: 5),
//           Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
//           const Spacer(),
//           Center(
//             child: Icon(
//               Icons.cruelty_free,
//               size: 50,
//               color: accent.withOpacity(0.5),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBottomNav() {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 20),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           const Icon(Icons.grid_view_rounded, color: Colors.white),
//           const Icon(Icons.layers, color: Colors.grey),
//           const CircleAvatar(
//             backgroundColor: Colors.white,
//             child: Icon(Icons.add, color: Colors.black),
//           ),
//           const Icon(Icons.chat_bubble_outline, color: Colors.grey),
//           const Icon(Icons.person_outline, color: Colors.grey),
//         ],
//       ),
//     );
//   }
// }

// // --- PAGE 2: EDITOR ---

// class EditorPage extends StatelessWidget {
//   const EditorPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           CustomPaint(painter: GridPainter(), child: Container()),
//           Positioned(
//             top: 60,
//             left: 20,
//             right: 20,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const CircleAvatar(
//                   backgroundColor: Colors.white12,
//                   child: Icon(Icons.arrow_back, color: Colors.white),
//                 ),
//                 const Text(
//                   "Lucky Turtle",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                 ),
//                 const Icon(Icons.menu, color: Colors.white),
//               ],
//             ),
//           ),
//           Center(
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 // The "3D Character" Placeholder
//                 Container(
//                   width: 180,
//                   height: 180,
//                   decoration: const BoxDecoration(
//                     color: Color(0xFFDFFF00),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.face_retouching_natural,
//                     size: 120,
//                     color: Colors.black,
//                   ),
//                 ),
//                 _buildBoundingBox(),
//               ],
//             ),
//           ),
//           Positioned(
//             bottom: 40,
//             left: 0,
//             right: 0,
//             child: _buildEditorToolbar(),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBoundingBox() {
//     return Container(
//       width: 240,
//       height: 300,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.white38, style: BorderStyle.solid),
//       ),
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: List.generate(
//           4,
//           (index) => Positioned(
//             top: index < 2 ? -6 : null,
//             bottom: index >= 2 ? -6 : null,
//             left: index % 2 == 0 ? -6 : null,
//             right: index % 2 != 0 ? -6 : null,
//             child: Container(
//               width: 12,
//               height: 12,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.all(color: Colors.black, width: 2),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildEditorToolbar() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         _toolIcon(Icons.copy, "Duplicate"),
//         _toolIcon(Icons.tonality, "Boolean"),
//         _toolIcon(Icons.open_with, "Loose"),
//         _toolIcon(Icons.group_work, "Group"),
//         _toolIcon(Icons.layers, "Studs"),
//       ],
//     );
//   }

//   Widget _toolIcon(IconData icon, String label) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, color: Colors.white70, size: 24),
//         const SizedBox(height: 6),
//         Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
//       ],
//     );
//   }
// }

// // --- PAGE 3: PAYWALL ---

// class PaywallPage extends StatelessWidget {
//   const PaywallPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF1A1A00),
//       body: Column(
//         children: [
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(30, 80, 30, 40),
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(40),
//                 bottomRight: Radius.circular(40),
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Discover\nToyCad's Full\nPotential",
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontSize: 36,
//                     fontWeight: FontWeight.bold,
//                     height: 1.1,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 const Text(
//                   "Subscribe today to enjoy Premium Access",
//                   style: TextStyle(color: Colors.grey, fontSize: 16),
//                 ),
//                 const SizedBox(height: 25),
//                 _checkItem("Save and Download Your Creations"),
//                 _checkItem("Exclusive Toys Library"),
//                 _checkItem("Step-by-Step Tutorials"),
//               ],
//             ),
//           ),
//           const Spacer(),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Row(
//               children: [
//                 _priceCard(
//                   "Monthly",
//                   "\$6.99",
//                   "Month-to-month subscription. Cancel anytime!",
//                   false,
//                 ),
//                 const SizedBox(width: 15),
//                 _priceCard(
//                   "Yearly",
//                   "\$49.99",
//                   "Save more with an annual subscription.",
//                   true,
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 30),
//           _subscribeButton(),
//           const SizedBox(height: 40),
//         ],
//       ),
//     );
//   }

//   Widget _checkItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12.0),
//       child: Row(
//         children: [
//           const Icon(Icons.check_circle, color: Color(0xFFDFFF00), size: 22),
//           const SizedBox(width: 12),
//           Text(
//             text,
//             style: const TextStyle(
//               color: Colors.black,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _priceCard(String title, String price, String sub, bool isYearly) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         height: 160,
//         decoration: BoxDecoration(
//           color: isYearly ? Colors.transparent : Colors.white,
//           borderRadius: BorderRadius.circular(24),
//           border: isYearly
//               ? Border.all(color: const Color(0xFFDFFF00), width: 2)
//               : null,
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (isYearly)
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFDFFF00),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Text(
//                   "-40%",
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontSize: 10,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             Text(
//               title,
//               style: TextStyle(
//                 color: isYearly ? Colors.white : Colors.black,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               price,
//               style: TextStyle(
//                 color: isYearly ? Colors.white : Colors.black,
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               sub,
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Colors.grey, fontSize: 9),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _subscribeButton() {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.symmetric(horizontal: 20),
//       height: 65,
//       child: ElevatedButton.icon(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: const Color(0xFFDFFF00),
//           foregroundColor: Colors.black,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(25),
//           ),
//         ),
//         onPressed: () {},
//         icon: const Icon(Icons.edit_outlined),
//         label: const Text(
//           "Subscribe",
//           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
//         ),
//       ),
//     );
//   }
// }

// // --- UTILS: GRID PAINTER ---

// class GridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.white.withOpacity(0.05)
//       ..strokeWidth = 1;
//     for (double i = 0; i <= size.width; i += 25) {
//       canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
//     }
//     for (double i = 0; i <= size.height; i += 25) {
//       canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/main_navigation.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const ToyCadApp(),
    ),
  );
}

class ToyCadApp extends StatelessWidget {
  const ToyCadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToyCad',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      home: const MainNavigationScreen(),
    );
  }
}
