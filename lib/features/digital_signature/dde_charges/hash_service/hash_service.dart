import 'package:payu_checkoutpro_flutter/PayUConstantKeys.dart';
//Remove this plugin when you implement the salt at your server..
import 'package:crypto/crypto.dart';
import 'package:reachmyindia_repo/features/payment/payu/credentials/credentials.dart';
import 'dart:convert';

/*
class HashService {
  static const merchantSalt = PayUTestCredentials.requestSalt;
  static const merchantSecretKey = PayUTestCredentials.merchantKey;

  static Map generateHash(Map response) {


    var hashName = response[PayUHashConstantsKeys.hashName];
    var hashStringWithoutSalt = response[PayUHashConstantsKeys.hashString];
    var hashType = response[PayUHashConstantsKeys.hashType];
    var postSalt = response[PayUHashConstantsKeys.postSalt];

    var hash = "";

    if (hashType == PayUHashConstantsKeys.hashVersionV2) {
      hash = getHmacSHA256Hash(hashStringWithoutSalt, merchantSalt);
    } else if (hashName == PayUHashConstantsKeys.mcpLookup) {
      hash = getHmacSHA1Hash(hashStringWithoutSalt, merchantSecretKey);
    } else {
      var hashDataWithSalt = hashStringWithoutSalt + merchantSalt;
      if (postSalt != null) {
        hashDataWithSalt = hashDataWithSalt + postSalt;
      }
      hash = getSHA512Hash(hashDataWithSalt);
    }
    //Don't use this method, get the hash from your backend.
    var finalHash = {hashName: hash};
    return finalHash;
  }

  //Don't use this method get the hash from your backend.
  static String getSHA512Hash(String hashData) {
    var bytes = utf8.encode(hashData);
    var hash = sha512.convert(bytes);
    return hash.toString();
  }

  //Don't use this method get the hash from your backend.
  static String getHmacSHA256Hash(String hashData, String salt) {
    var key = utf8.encode(salt);
    var bytes = utf8.encode(hashData);
    final hmacSha256 = Hmac(sha256, key)
        .convert(bytes)
        .bytes;
    final hmacBase64 = base64Encode(hmacSha256);
    return hmacBase64;
  }

  static String getHmacSHA1Hash(String hashData, String salt) {
    var key = utf8.encode(salt);
    var bytes = utf8.encode(hashData);
    var hmacSha1 = Hmac(sha1, key); // HMAC-SHA1
    var hash = hmacSha1.convert(bytes);
    return hash.toString();
  }
}*/

import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:get/get.dart';

class HashService {
  static var merchantSalt = PayUTestCredentials.requestSalt;
  static var merchantSecretKey = PayUTestCredentials.merchantKey;

  // Reactive variable to track hash validation
  var isValidHash = false.obs;

  // Generate a hash for a given response
  static Map generateHash(Map response) {
    var hashName = response[PayUHashConstantsKeys.hashName];
    var hashStringWithoutSalt = response[PayUHashConstantsKeys.hashString];
    var hashType = response[PayUHashConstantsKeys.hashType];
    var postSalt = response[PayUHashConstantsKeys.postSalt];

    var hash = "";

    if (hashType == PayUHashConstantsKeys.hashVersionV2) {
      hash = getHmacSHA256Hash(hashStringWithoutSalt, merchantSalt);
    } else if (hashName == PayUHashConstantsKeys.mcpLookup) {
      hash = getHmacSHA1Hash(hashStringWithoutSalt, merchantSecretKey);
    } else {
      var hashDataWithSalt = hashStringWithoutSalt + merchantSalt;
      print('hashDataWithSalt : $hashDataWithSalt');
      if (postSalt != null) {
        hashDataWithSalt += postSalt;
      }
      hash = getSHA512Hash(hashDataWithSalt);
      //
    }

    // Return the final generated hash
    return {hashName: hash};
  }

  // Validate response hash (reverse hashing)
  static bool verifyPayUResponseHash(String responseHash1, String reverseHashString) {
    // Extract the hash from the response
    var responseHash = responseHash1; // Hash provided by PayU in the response
    print('responseHash from success :  $responseHash');
    if (responseHash == null || responseHash.isEmpty) {
      print("Error: Hash not found in the response.");
      return false; // Hash verification fails
    }
    print("Hash from Response: $responseHash");
    // Generate the hash string using request parameters in reverse order
    String reverseOrderedHashString = reverseHashString ;

    print("Reverse Ordered Hash String: $reverseOrderedHashString");

    // Recalculate the hash using SHA512 and the merchant salt
    String recalculatedHash = getSHA512Hash(reverseOrderedHashString);

    print("Recalculated Hash: $recalculatedHash");

    // Compare the recalculated hash with the hash from the response
    return recalculatedHash == responseHash;
  }

// Method to create reverse-ordered hash string from request parameters
  static String createReverseHashString(Map request) {
    // Extract keys in reverse order
    List keys = request.keys.toList().reversed.toList();

    // Concatenate values in reverse order to form the hash string
    String hashString = keys.map((key) => request[key].toString()).join("|");
    print('reversed hash string : $hashString');

    return hashString;
  }

  // Utility methods for hashing algorithms
  static String getSHA512Hash(String hashData) {
    var bytes = utf8.encode(hashData);
    var hash = sha512.convert(bytes);
    return hash.toString();
  }

  static String getHmacSHA256Hash(String hashData, String salt) {
    var key = utf8.encode(salt);
    var bytes = utf8.encode(hashData);
    final hmacSha256 = Hmac(sha256, key).convert(bytes).bytes;
    return base64Encode(hmacSha256);
  }

  static String getHmacSHA1Hash(String hashData, String salt) {
    var key = utf8.encode(salt);
    var bytes = utf8.encode(hashData);
    var hmacSha1 = Hmac(sha1, key); // HMAC-SHA1
    return hmacSha1.convert(bytes).toString();
  }
}

// Example Usage in UI
// class HashValidationPage extends StatelessWidget {
//   final HashService hashService = Get.put(HashService());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('PayU Hash Validation')),
//       body: Center(
//         child: Obx(() => Text(
//           hashService.isValidHash.value
//               ? "Hash Validated Successfully!"
//               : "Hash Validation Failed!",
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         )),
//       ),
//     );
//   }
// }