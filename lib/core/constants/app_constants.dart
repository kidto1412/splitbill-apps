class AppConstants {
  static const String appName = 'SplitBill AI';
  static const String baseUrl = 'https://api.splitbill.ai';
  static const String ocrEndpoint = '/ocr/process';
  static const String receiptEndpoint = '/receipts';
  static const int maxImageSize = 5 * 1024 * 1024;
  static const List<String> supportedImageTypes = ['jpg', 'jpeg', 'png', 'pdf'];
}