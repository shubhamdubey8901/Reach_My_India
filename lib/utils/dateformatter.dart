import 'package:intl/intl.dart';

class DateTimeFormatter {
  static formattedTime({required DateTime formatTime}) =>
      DateFormat('h:mm a').format(formatTime);

  static formattedDate({required DateTime formatTime}) =>
      DateFormat.yMMMd().format(formatTime);

  static formattedDateForApi({required DateTime formatTime}) =>
      DateFormat('yyyy-MM-dd').format(formatTime);

  static formattedDateForDateOfBirth({required DateTime formatTime}) =>
      DateFormat('dd/MM/yyyy').format(formatTime);

  static formatDateForUploadedDoc({required DateTime formatTime}) {
    DateTime originalDate =
        DateFormat('M/dd/yyyy hh:mm:ss a').parse('$formatTime');

    return DateFormat('yyyy-MM-dd').format(originalDate);
  }

  static formatDateForSignatoryApi({required DateTime formatTime}) {
    return DateFormat('dd-MMM-yyyy').format(formatTime);
  }

  static formatDateForEditProfileApi({required DateTime formatTime}) {
    return DateFormat('yyyy-MM-dd').format(formatTime);
  }

  static formatDateForPayment({required DateTime formatTime}) {
    return DateFormat("hh:mm a, dd  MMMM  yyyy").format(formatTime);
  }
  static formatDateForUpdatedTime({required DateTime formatTime}) {
    return DateFormat("yyyy-MM-dd hh:mm:ss").format(formatTime);
  }
  static String convertToISO({required String dateString}) {
    List<String> parts = dateString.split('-'); // Split into day, month, year
    DateTime dateTime = DateTime.parse('${parts[2]}-${parts[1]}-${parts[0]}'); // Convert to YYYY-MM-DD
    return dateTime.toIso8601String();
  }
  static String formatToIso({required String dateString}) {
    DateFormat inputFormat = DateFormat("dd-MM-yyyy HH:mm:ss");
    DateTime parsedDate = inputFormat.parse(dateString);
    return parsedDate.toIso8601String();
  }



  static formatCustomDate(String input) {
    print(input);
    try {
      DateTime dateTime = DateTime.parse(input);
      return DateFormat("dd MMMM yyyy . hh:mm a").format(dateTime);
    } catch (e) {
      print("Error: $e");
    }
  }


  static String formatDobFromApi({required String dateString}) {
    DateFormat inputFormat = DateFormat("dd-MM-yyyy");
    DateFormat outputFormat = DateFormat("dd/MM/yyyy");
    DateTime parsedDate = inputFormat.parse(dateString);
    return outputFormat.format(parsedDate);
  }

  static String formatDobFromApiToPostEditProfile({required String dateString}) {
    DateFormat inputFormat = DateFormat("dd-MM-yyyy");
    DateFormat outputFormat = DateFormat("yyyy-MM-dd");
    DateTime parsedDate = inputFormat.parse(dateString);
    return outputFormat.format(parsedDate);
  }

  static String newFormatDateForUpdatedTime({required DateTime formatTime}) {
    return DateFormat("yyyy-MM-dd hh:mm a").format(formatTime);
  }


}
