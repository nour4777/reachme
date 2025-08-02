enum AppLanguage { english, arabic }

class LanguageModel {
  AppLanguage _currentLanguage = AppLanguage.english;
  
  AppLanguage get currentLanguage => _currentLanguage;
  bool get isArabic => _currentLanguage == AppLanguage.arabic;
  bool get isEnglish => _currentLanguage == AppLanguage.english;
  
  void setLanguage(AppLanguage language) {
    _currentLanguage = language;
  }
  
  void toggleLanguage() {
    _currentLanguage = _currentLanguage == AppLanguage.english 
        ? AppLanguage.arabic 
        : AppLanguage.english;
  }
}