import 'package:flutter/material.dart';

import 'language_model.dart';

class OnboardingModel {
  int _currentPage = 0;
  bool _isLastPage = false;
  final LanguageModel _languageModel = LanguageModel();
  
  final List<OnboardingPageData> _pages = [
    OnboardingPageData(
      titleEnglish: 'Find Skilled Workers',
      titleArabic: 'اعثر على عمال ',
      descriptionEnglish: 'Connect with trusted professionals in your area for all your service needs.',
      descriptionArabic: 'تواصل مع محترفين موثوقين في منطقتك لجميع احتياجات الخدمة.',
      iconData: Icons.search,
      gradient: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
    ),
      OnboardingPageData(
    titleEnglish: 'Help Workers Find Jobs',
    titleArabic: 'ساعد العمال في العثور على وظائف',
    descriptionEnglish: 'If you’re a skilled worker, showcase your services and connect with clients near you.',
    descriptionArabic: 'إذا كنت عاملاً ماهرًا، اعرض خدماتك وتواصل مع العملاء في منطقتك.',
    iconData: Icons.work,
    gradient: [Color(0xFF059669), Color(0xFF10B981)],
  ),
    OnboardingPageData(
    titleEnglish: 'Book, Rate & Review',
    titleArabic: 'احجز، قيّم، وراجع',
    descriptionEnglish: 'Seamlessly schedule services, rate your experience, and build a trusted community.',
    descriptionArabic: 'احجز الخدمات بسهولة، وشارك تجربتك، وساهم في بناء مجتمع موثوق.',
    iconData: Icons.star_rate,
    gradient: [Color(0xFF7C3AED), Color(0xFFA855F7)],
  ),
  ];

  // Getters
  int get currentPage => _currentPage;
  bool get isLastPage => _isLastPage;
  List<OnboardingPageData> get pages => _pages;
  OnboardingPageData get currentPageData => _pages[_currentPage];
  LanguageModel get languageModel => _languageModel;

  // Localized strings
  String get skipText => _languageModel.isArabic ? 'تخطي' : 'Skip';
  String get nextText => _languageModel.isArabic ? 'التالي' : 'Next';
  String get getStartedText => _languageModel.isArabic ? 'ابدأ الآن' : 'Get Started';
  String get languageToggleText => _languageModel.isArabic ? 'English' : 'عربي';

  // Methods
  void setCurrentPage(int page) {
    _currentPage = page;
    _isLastPage = page == _pages.length - 1;
  }

  void nextPage() {
    if (_currentPage < _pages.length - 1) {
      _currentPage++;
      _isLastPage = _currentPage == _pages.length - 1;
    }
  }

  void previousPage() {
    if (_currentPage > 0) {
      _currentPage--;
      _isLastPage = false;
    }
  }

  void toggleLanguage() {
    _languageModel.toggleLanguage();
  }

  void reset() {
    _currentPage = 0;
    _isLastPage = false;
  }
}

class OnboardingPageData {
  final String titleEnglish;
  final String titleArabic;
  final String descriptionEnglish;
  final String descriptionArabic;
  final IconData iconData;
  final List<Color> gradient;

  OnboardingPageData({
    required this.titleEnglish,
    required this.titleArabic,
    required this.descriptionEnglish,
    required this.descriptionArabic,
    required this.iconData,
    required this.gradient,
  });

  String getTitle(bool isArabic) => isArabic ? titleArabic : titleEnglish;
  String getDescription(bool isArabic) => isArabic ? descriptionArabic : descriptionEnglish;
}