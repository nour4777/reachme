import 'package:flutter/material.dart';
import 'package:reachme/models/onboarding_model.dart' show OnboardingPageData;
import '../controllers/onboarding_controller.dart';

class OnboardingView extends StatefulWidget {
  final VoidCallback onComplete;
  
  const OnboardingView({
    super.key,
    required this.onComplete, required Null Function() onSkip,
  });

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView>
    with TickerProviderStateMixin {
  late OnboardingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OnboardingController();
    _controller.initializeAnimations(this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final isArabic = _controller.model.languageModel.isArabic;
          
          return Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: _controller.model.currentPageData.gradient,
                  stops: [0.0, 1.0],
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    // TOP BAR WITH LANGUAGE TOGGLE
                    _buildTopBar(),
                    
                    // MAIN CONTENT
                    Expanded(
                      child: PageView.builder(
                        controller: _controller.pageController,
                        onPageChanged: _controller.onPageChanged,
                        itemCount: _controller.model.pages.length,
                        itemBuilder: (context, index) {
                          return _buildOnboardingPage(
                            _controller.model.pages[index],
                            isArabic,
                          );
                        },
                      ),
                    ),
                    
                    // BOTTOM NAVIGATION
                    _buildBottomNavigation(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Language toggle button with improved sizing and professional look
          SizedBox(
            height: 44,
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(22),
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () {
                  _controller.toggleLanguage();
                  setState(() {});
                },
                child: Ink(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.language_rounded,
                          size: 20,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            _controller.model.languageToggleText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingPageData pageData, bool isArabic) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Modern animated icon container
          _buildModernPageIcon(pageData),
          
          SizedBox(height: 50),
          
          // Title with better typography
          Text(
            pageData.getTitle(isArabic),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isArabic ? 30 : 34,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.2,
              letterSpacing: isArabic ? 0 : -0.5,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.1),
                  offset: Offset(0, 2),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          
          SizedBox(height: 20),
          
          // Description with improved readability
          Container(
            constraints: BoxConstraints(maxWidth: 300),
            child: Text(
              pageData.getDescription(isArabic),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isArabic ? 17 : 18,
                color: Colors.white.withOpacity(0.9),
                height: 1.6,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernPageIcon(OnboardingPageData pageData) {
    return Container(
      width: 160,
      height: 160,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Colors.white.withOpacity(0.9),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 30,
            spreadRadius: 0,
            offset: Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: -5,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              pageData.gradient[0].withOpacity(0.1),
              pageData.gradient[1].withOpacity(0.05),
            ],
          ),
        ),
        child: Center(
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: pageData.gradient,
              ),
            ),
            child: Icon(
              pageData.iconData,
              size: 40,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      padding: EdgeInsets.all(32),
      child: Column(
        children: [
          // Modern page indicators
          _buildModernPageIndicators(),
          
          SizedBox(height: 40),
          
          // Enhanced navigation button
          _buildModernNavigationButton(),
        ],
      ),
    );
  }

  Widget _buildModernPageIndicators() {
    return Container(
      height: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          _controller.model.pages.length,
          (index) {
            final isActive = index == _controller.model.currentPage;
            return AnimatedContainer(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              margin: EdgeInsets.symmetric(horizontal: 6),
              width: isActive ? 32 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive 
                    ? Colors.white 
                    : Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(4),
                boxShadow: isActive ? [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ] : null,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildModernNavigationButton() {
    final isLastPage = _controller.model.isLastPage;
    final buttonText = isLastPage 
        ? _controller.model.getStartedText 
        : _controller.model.nextText;

    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [
            Colors.white,
            Colors.white.withOpacity(0.95),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            if (isLastPage) {
              widget.onComplete();
            } else {
              _controller.nextPage();
            }
          },
          child: Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  buttonText,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _controller.model.currentPageData.gradient[0],
                    letterSpacing: 0.5,
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: _controller.model.currentPageData.gradient[0],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _controller.model.languageModel.isArabic 
                        ? Icons.arrow_back_rounded 
                        : Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Simplified background pattern
class OnboardingPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..style = PaintingStyle.fill;

    // Subtle dots pattern
    for (int i = 0; i < 15; i++) {
      for (int j = 0; j < 10; j++) {
        final x = (i * size.width / 15) + (j % 2) * 20;
        final y = j * size.height / 10;
        canvas.drawCircle(Offset(x, y), 2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}