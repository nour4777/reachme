class SplashModel {
  bool _isLoading = true;
  String _loadingMessage = "Initializing...";
  double _progress = 0.0;

  bool get isLoading => _isLoading;
  String get loadingMessage => _loadingMessage;
  double get progress => _progress;

  void setLoading(bool loading) {
    _isLoading = loading;
  }

  void setLoadingMessage(String message) {
    _loadingMessage = message;
  }

  void setProgress(double progress) {
    _progress = progress;
  }

  void reset() {
    _isLoading = true;
    _loadingMessage = "Initializing...";
    _progress = 0.0;
  }
}