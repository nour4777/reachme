import 'dart:async';
import 'package:flutter/material.dart';
import '../models/splash_model.dart';

class SplashController extends ChangeNotifier {
  final SplashModel _model = SplashModel();
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _progressController;
  
  Animation<double>? _fadeAnimation;
  Animation<double>? _scaleAnimation;
  Animation<double>? _progressAnimation;

  SplashModel get model => _model;
  Animation<double>? get fadeAnimation => _fadeAnimation;
  Animation<double>? get scaleAnimation => _scaleAnimation;
  Animation<double>? get progressAnimation => _progressAnimation;

  void initializeAnimations(TickerProvider vsync) {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: vsync,
    );
    
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: vsync,
    );
    
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: vsync,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    ));
  }

  Future<void> startSplashSequence() async {
    // Start fade and scale animations
    _fadeController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _scaleController.forward();
    
    // Simulate app initialization with progress updates
    await _simulateAppInitialization();
    
    // Complete the splash sequence
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> _simulateAppInitialization() async {
    final steps = [
      "Loading resources...",
      "Connecting to server...",
      "Initializing components...",
      "Preparing interface...",
      "Almost ready...",
    ];

    _progressController.forward();

    for (int i = 0; i < steps.length; i++) {
      _model.setLoadingMessage(steps[i]);
      _model.setProgress((i + 1) / steps.length);
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 600));
    }

    _model.setLoading(false);
    notifyListeners();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _progressController.dispose();
    super.dispose();
  }
}