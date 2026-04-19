import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'menu_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with TickerProviderStateMixin {
  late AnimationController _fallController;
  late List<Animation<double>> _fallingAnimations;

  @override
  void initState() {
    super.initState();
    _fallController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8), // Slow animation
    );

    _fallingAnimations = List.generate(15, (index) {
      return Tween<double>(begin: -100, end: 1200).animate(
        CurvedAnimation(
          parent: _fallController,
          curve: Interval(index * 0.05, 0.8 + (index * 0.01), curve: Curves.linear),
        ),
      );
    });

    _fallController.repeat(); // Loop the falling icons
  }

  @override
  void dispose() {
    _fallController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> options = [
    {'title': 'TAKE AWAY', 'icon': Icons.shopping_bag, 'subtitle': 'Order & pick up'},
    {'title': 'DINE IN', 'icon': Icons.restaurant, 'subtitle': 'Enjoy your meal'},
    {'title': 'ONLINE DELIVERY', 'icon': Icons.delivery_dining, 'subtitle': 'Doorstep delivery'},
    {'title': 'BOOKING', 'icon': Icons.event, 'subtitle': 'Table reservation'},
    {'title': 'TRIP REPORT', 'icon': Icons.assessment, 'subtitle': 'Daily analytics'},
    {'title': 'POS BALANCE', 'icon': Icons.account_balance_wallet, 'subtitle': 'Check status'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Restaurant POS',
          style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: CircleAvatar(
              backgroundColor: Colors.white24,
              child: Icon(Icons.logout, color: Colors.white, size: 20),
            ),
            onPressed: () {
              // Sign out logic
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1877F2),
              Color(0xFF0052D4),
              Color(0xFF9CECFB),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Falling Animations (Fish, Chicken, Burger)
            ...List.generate(15, (index) {
              return AnimatedBuilder(
                animation: _fallController,
                builder: (context, child) {
                  IconData icon;
                  if (index % 3 == 0) icon = Icons.lunch_dining_outlined; // Burger
                  else if (index % 3 == 1) icon = Icons.set_meal_outlined; // Fish
                  else icon = Icons.restaurant_menu_outlined; // Chicken/Meat

                  return Positioned(
                    top: _fallingAnimations[index].value,
                    left: (MediaQuery.of(context).size.width / 15) * index + 10,
                    child: Opacity(
                      opacity: 0.15, // Subtle background effect
                      child: Icon(icon, size: 35, color: Colors.white),
                    ),
                  );
                },
              );
            }),
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back, Arjun!',
                          style: GoogleFonts.outfit(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ready to serve your customers?',
                          style: GoogleFonts.poppins(fontSize: 16, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.only(top: 32),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                      ),
                      child: GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.85,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                        ),
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          final option = options[index];
                          return GestureDetector(
                            onTap: () {
                              if (option['title'] == 'TAKE AWAY') {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => MenuScreen()));
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.blue.withOpacity(0.1),
                                    blurRadius: 20,
                                    offset: Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  Positioned(
                                    right: -10,
                                    top: -10,
                                    child: CircleAvatar(
                                      radius: 40,
                                      backgroundColor: AppColors.primary.withOpacity(0.05),
                                    ),
                                  ),
                                  Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            color: AppColors.primary.withOpacity(0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(option['icon'], size: 40, color: AppColors.primary),
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          option['title'],
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          option['subtitle'],
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.poppins(
                                            fontSize: 11,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
