import 'package:intl/intl.dart';

class StringHelper {
  static String removePrefix(String filePath) {
    String fullPath =  "r'$filePath'";
    String fileName = fullPath.split(r'\').last;
    return cleanUpPath(fileName);
  }
  static String cleanUpPath(String path) {
    return path.endsWith("'") ? path.substring(0, path.length - 1) : path;
  }

  static String sanitizePath(String path) {
    return path.startsWith('/') ? path.substring(1) : path;
  }

  static String extractFileName(String url) {
    final uri = Uri.parse(url);
    return uri.pathSegments.last;
  }

  static bool isPdfUrl({required String url}) { return url.toLowerCase().endsWith('.pdf'); }

  static bool isValidUrl({required String url}) {
    try {
      Uri.parse(url);
      return Uri.parse(url).hasAbsolutePath;
    } catch (e) {
      return false;
    }
  }

  static String replaceDoubleSlash(String input) {
    return input.replaceAll('\\', '//');
  }

  static String normalizePath(String path) {
    return path.replaceAll(r'\', '/');
  }

  static String formatDouble(double value) {
    final formatter = NumberFormat('#.00'); // Format to 2 decimal places
    return formatter.format(value);
  }

  static String getFileName(String filePath) {
    return filePath.split('\\').last;
  }
  static String getFileNameHistory(String filePath) {
    return filePath.split('''"\"''').last;
  }
  static String getSampleDocFileName(String filePath) {
    return filePath.split("/").last;
  }

  static int doubleToInt(double value) {
    return value.round(); // Round the double to the nearest integer
  }

  static double formatAmountToThreeDecimalPlaces(double amount) {
    return double.parse(amount.toStringAsFixed(3));
  }
  static String formatToTwoDecimals({required double value}) {
    return value.toStringAsFixed(2); // Ensures two decimal places
  }

  static String extractFileNameWithoutExtension({required String fullPath}) {
    final fileName = fullPath.split('/').last; // Gets 'SampleWorddoc.docx'
    final nameWithoutExtension = fileName.split('.').first; // Gets 'SampleWorddoc'
    return nameWithoutExtension;
  }


}

class PrefixToRemove {
  static String pdfPathRemover = '''
  \DDE\SupportingDocuments\
  ''';
}