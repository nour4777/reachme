import 'package:flutter/material.dart';
import '../models/onboarding_model.dart';

class OnboardingController extends ChangeNotifier {
  final OnboardingModel _model = OnboardingModel();
  late PageController _pageController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _languageController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _languageToggleAnimation;

  // Getters
  OnboardingModel get model => _model;
  PageController get pageController => _pageController;
  Animation<double>? get fadeAnimation => _fadeAnimation;
  Animation<Offset>? get slideAnimation => _slideAnimation;
  Animation<double>? get languageToggleAnimation => _languageToggleAnimation;

  void initializeAnimations(TickerProvider vsync) {
    _pageController = PageController();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: vsync,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: vsync,
    );

    _languageController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: vsync,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _languageToggleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _languageController,
      curve: Curves.elasticOut,
    ));

    // Start initial animations
    _fadeController.forward();
    _slideController.forward();
  }

  void onPageChanged(int page) {
    _model.setCurrentPage(page);
    _restartPageAnimations();
    notifyListeners();
  }

  void nextPage() {
    if (!_model.isLastPage) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipToEnd() {
    _pageController.animateToPage(
      _model.pages.length - 1,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  void toggleLanguage() {
    print('🔄 toggleLanguage called in controller');
    _model.toggleLanguage();
    
    // Animate the language toggle button
    _languageController.forward().then((_) {
      _languageController.reverse();
    });
    
    // CRITICAL: This notifies the UI to rebuild
    notifyListeners();
    print('🔄 Language is now: ${_model.languageModel.isArabic ? "Arabic" : "English"}');
  }

  void _restartPageAnimations() {
    _fadeController.reset();
    _slideController.reset();
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    _languageController.dispose();
    super.dispose();
  }
}
