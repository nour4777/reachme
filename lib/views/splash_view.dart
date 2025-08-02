import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../controllers/splash_controller.dart';
import 'dart:math' as math;

class SplashView extends StatefulWidget {
  final VoidCallback onSplashComplete;
  
  const SplashView({
    super.key,
    required this.onSplashComplete,
  });

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with TickerProviderStateMixin {
  late SplashController _controller;
  late AnimationController _logoController;
  late AnimationController _connectionsController;
  late Animation<double> _logoScale;
  late Animation<double> _connectionsAnimation;

  @override
  void initState() {
    super.initState();
    _controller = SplashController();
    _controller.initializeAnimations(this);
    
    // Logo entrance animation
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    // Connections animation
    _connectionsController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );
    
    _logoScale = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));
    
    _connectionsAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _connectionsController,
      curve: Curves.easeInOut,
    ));
    
    _initializeSplash();
  }

  Future<void> _initializeSplash() async {
    // Lebanese-inspired system UI styling
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Color(0xFF1E3A8A),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    // Start animations
    _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _connectionsController.forward();

    await _controller.startSplashSequence();
    
    // Navigate to main app after splash
    await Future.delayed(const Duration(milliseconds: 800));
    widget.onSplashComplete();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _connectionsController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1E3A8A), // Deep blue - professional
              Color(0xFF3B82F6), // Bright blue - modern
              Color(0xFF06B6D4), // Cyan - fresh
            ],
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: AnimatedBuilder(
            animation: Listenable.merge([
              _controller.fadeAnimation,
              _controller.scaleAnimation,
              _controller,
              _logoScale,
              _connectionsAnimation,
            ]),
            builder: (context, child) {
              return Stack(
                children: [
                  // Subtle background pattern
                  _buildBackgroundPattern(),
                  
                  // Connection network illustration
                  _buildConnectionNetwork(),
                  
                  // Main content
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 60),
                        
                        // Shaghelne Logo
                        FadeTransition(
                          opacity: _controller.fadeAnimation!,
                          child: ScaleTransition(
                            scale: _logoScale,
                            child: _buildShaghelneLogoContainer(),
                          ),
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // App Name
                        FadeTransition(
                          opacity: _controller.fadeAnimation!,
                          child: _buildAppName(),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Tagline
                        FadeTransition(
                          opacity: _controller.fadeAnimation!,
                          child: _buildTagline(),
                        ),
                        
                        const SizedBox(height: 60),
                        
                        // Service icons illustration
                        FadeTransition(
                          opacity: _controller.fadeAnimation!,
                          child: _buildServiceIcons(),
                        ),
                        
                        const SizedBox(height: 80),
                        
                        // Loading section
                        if (_controller.model.isLoading)
                          FadeTransition(
                            opacity: _controller.fadeAnimation!,
                            child: _buildLoadingSection(),
                          ),
                        
                        const Spacer(),
                      ],
                    ),
                  ),
                  
                  // Footer
                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: FadeTransition(
                      opacity: _controller.fadeAnimation!,
                      child: _buildFooter(),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundPattern() {
    return Positioned.fill(
      child: CustomPaint(
        painter: LebaneseBgPatternPainter(),
      ),
    );
  }

  Widget _buildConnectionNetwork() {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _connectionsAnimation,
        builder: (context, child) {
          return CustomPaint(
            painter: NetworkConnectionsPainter(_connectionsAnimation.value),
          );
        },
      ),
    );
  }

  Widget _buildShaghelneLogoContainer() {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 5,
          ),
          BoxShadow(
            // ignore: deprecated_member_use
            color: const Color(0xFF06B6D4).withOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Lebanese cedar silhouette in background (very subtle)
          Icon(
            Icons.park_outlined,
            size: 80,
            // ignore: deprecated_member_use
            color: const Color(0xFF1E3A8A).withOpacity(0.05),
          ),
          
          // Main Shaghelne logo representation
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tools/Work icon
              Icon(
                Icons.handyman,
                size: 50,
                color: const Color(0xFF1E3A8A),
              ),
              const SizedBox(height: 8),
              // Connection dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF10B981), // Lebanese green
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF06B6D4), // Fresh cyan
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF3B82F6), // Professional blue
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppName() {
    return Column(
      children: [
        // Arabic name first (more prominent for Lebanese users)
        Text(
          'شغلني',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 2,
            shadows: [
              Shadow(
                // ignore: deprecated_member_use
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // English name
        Text(
          'SHAGHELNE',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w300,
            // ignore: deprecated_member_use
            color: Colors.white.withOpacity(0.9),
            letterSpacing: 4,
            shadows: [
              Shadow(
                // ignore: deprecated_member_use
                color: Colors.black.withOpacity(0.2),
                blurRadius: 6,
                offset: const Offset(0, 1),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTagline() {
    return Column(
      children: [
        Text(
          'Find trusted workers near you',
          style: TextStyle(
            fontSize: 16,
            // ignore: deprecated_member_use
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'اعثر على عمال موثوقين بالقرب منك',
          style: TextStyle(
            fontSize: 14,
            // ignore: deprecated_member_use
            color: Colors.white.withOpacity(0.8),
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }

  Widget _buildServiceIcons() {
    return AnimatedBuilder(
      animation: _connectionsAnimation,
      builder: (context, child) {
        return SizedBox(
          width: 280,
          height: 100,
          child: Stack(
            children: [
              // Service category icons arranged in a network
              ...List.generate(6, (index) {
                final icons = [
                  Icons.plumbing,           // Plumber
                  Icons.electrical_services, // Electrician
                  Icons.cleaning_services,   // Cleaner
                  Icons.construction,        // Constructor
                  Icons.car_repair,         // Mechanic
                  Icons.local_florist,      // Gardener
                ];
                
                final colors = [
                  const Color(0xFF10B981), // Green
                  const Color(0xFFF59E0B), // Yellow
                  const Color(0xFF06B6D4), // Cyan
                  const Color(0xFFEF4444), // Red
                  const Color(0xFF8B5CF6), // Purple
                  const Color(0xFF10B981), // Green
                ];
                
                final positions = [
                  const Offset(0, 30),      // Left middle
                  const Offset(280, 30),    // Right middle
                  const Offset(70, 0),      // Top left
                  const Offset(210, 0),     // Top right
                  const Offset(70, 60),     // Bottom left
                  const Offset(210, 60),    // Bottom right
                ];
                
                final scale = _connectionsAnimation.value;
                final delay = index * 0.1;
                final adjustedScale = ((scale - delay) * 2).clamp(0.0, 1.0);
                
                return Positioned(
                  left: positions[index].dx - 20,
                  top: positions[index].dy,
                  child: Transform.scale(
                    scale: adjustedScale,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        // ignore: deprecated_member_use
                        color: colors[index].withOpacity(0.9),
                        boxShadow: [
                          BoxShadow(
                            // ignore: deprecated_member_use
                            color: colors[index].withOpacity(0.3),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Icon(
                        icons[index],
                        size: 22,
                        color: Colors.white,
                      ),
                    ),
                  ),
                );
              }),
              
              // Connection lines
              CustomPaint(
                size: const Size(280, 100),
                painter: ServiceConnectionsPainter(_connectionsAnimation.value),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLoadingSection() {
    return Column(
      children: [
        // Progress bar
        SizedBox(
          width: 200,
          child: AnimatedBuilder(
            animation: _controller.progressAnimation!,
            builder: (context, child) {
              return Column(
                children: [
                  Container(
                    width: 200,
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(0.2),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          width: 200 * _controller.progressAnimation!.value,
                          height: 4,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF10B981), // Green
                                Color(0xFF06B6D4), // Cyan
                                Colors.white,      // White
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Loading message
                  Text(
                    _controller.model.loadingMessage,
                    style: TextStyle(
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           
            const SizedBox(width: 8),
            Text(
              'Made in Lebanon',
              style: TextStyle(
                // ignore: deprecated_member_use
                color: Colors.white.withOpacity(0.7),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'v1.0.0',
          style: TextStyle(
            // ignore: deprecated_member_use
            color: Colors.white.withOpacity(0.5),
            fontSize: 10,
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }
}

// Custom painters for Shaghelne-specific designs
class LebaneseBgPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      // ignore: deprecated_member_use
      ..color = Colors.white.withOpacity(0.03)
      ..style = PaintingStyle.fill;

    // Draw subtle Lebanese-inspired geometric patterns
    for (int i = 0; i < 30; i++) {
      final x = (i * 100.0) % size.width;
      final y = (i * 150.0) % size.height;
      
      // Draw small diamonds (Lebanese architectural inspiration)
      final path = Path();
      path.moveTo(x, y - 8);
      path.lineTo(x + 6, y);
      path.lineTo(x, y + 8);
      path.lineTo(x - 6, y);
      path.close();
      
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class NetworkConnectionsPainter extends CustomPainter {
  final double animationValue;
  
  NetworkConnectionsPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      // ignore: deprecated_member_use
      ..color = Colors.white.withOpacity(0.1 * animationValue)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    // Draw network connections across the screen
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    
    for (int i = 0; i < 8; i++) {
      final angle = (i * 45) * (math.pi / 180);
      final endX = centerX + (100 * math.cos(angle));
      final endY = centerY + (60 * math.sin(angle));
      
      final path = Path();
      path.moveTo(centerX, centerY);
      path.quadraticBezierTo(
        centerX + (50 * math.cos(angle)),
        centerY + (30 * math.sin(angle)),
        endX,
        endY,
      );
      
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class ServiceConnectionsPainter extends CustomPainter {
  final double animationValue;
  
  ServiceConnectionsPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      // ignore: deprecated_member_use
      ..color = Colors.white.withOpacity(0.2 * animationValue)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Draw connections between service icons
    final positions = [
      const Offset(20, 30),   // Left middle
      const Offset(260, 30),  // Right middle
      const Offset(90, 0),    // Top left
      const Offset(230, 0),   // Top right
      const Offset(90, 60),   // Bottom left
      const Offset(230, 60),  // Bottom right
    ];

    // Draw lines connecting services
    for (int i = 0; i < positions.length; i++) {
      for (int j = i + 1; j < positions.length; j++) {
        if ((i + j) % 3 == 0) { // Only some connections for clean look
          canvas.drawLine(positions[i], positions[j], paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}