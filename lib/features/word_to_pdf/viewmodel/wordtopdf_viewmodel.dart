import 'dart:io';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';
import 'package:http/http.dart' as http;


class WordToPdfConverterViewModel extends GetxController {

  var isLoading = false.obs;
  var selectedFilePath = ''.obs;
  var convertedPdfPath = ''.obs;

  Future<void> pickAndProcessFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null && result.files.single.path != null) {
      selectedFilePath.value = result.files.single.path!;
      String extension = selectedFilePath.value.split('.').last.toLowerCase();

      if (extension == 'pdf') {
        await uploadFile(File(selectedFilePath.value));
      } else {
        await convertWordToPdf(File(selectedFilePath.value));
        if (convertedPdfPath.isNotEmpty) {
          await uploadFile(File(convertedPdfPath.value));
        }
      }
    }
  }

  Future<void> convertWordToPdf(File wordFile) async {
    isLoading.value = true;

    try {
      // Simulate conversion (replace with actual logic or API call)
      final outputDir = await getTemporaryDirectory();
      final pdfPath = '${outputDir.path}/converted.pdf';

      // Simulated conversion
      File(pdfPath).writeAsStringSync('PDF content from ${wordFile.path}');
      convertedPdfPath.value = pdfPath;
    } catch (e) {
      Get.snackbar('Conversion Error', 'Failed to convert Word to PDF: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> uploadFile(File file) async {
    isLoading.value = true;

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('https://your-upload-endpoint.com/upload'),
      );
      request.files.add(await http.MultipartFile.fromPath('file', file.path));

      var response = await request.send();

      if (response.statusCode == 200) {
        Get.snackbar('Success', 'File uploaded successfully!');
      } else {
        Get.snackbar('Upload Failed', 'Server responded with ${response.statusCode}');
      }
    } catch (e) {
      Get.snackbar('Upload Error', 'Failed to upload file: $e');
    } finally {
      isLoading.value = false;
    }
  }

}
