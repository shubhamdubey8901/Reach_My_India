import 'dart:io';

abstract class BaseApiServices {
  Future<dynamic> getApi({required String? url});

  Future<dynamic> postApi({required String? url, required body});

  Future<dynamic> postMultipartApi({required String? url, required File file, Map<String, String>? fields});
}
