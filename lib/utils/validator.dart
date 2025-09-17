import 'package:flutter/services.dart';
import 'package:get/get.dart';

class Validator {
  static String? validateEmail(String email) {
    if (email.isEmpty) {
      return "Email can't be empty";
    } else if (!GetUtils.isEmail(email)) {
      return 'Enter a valid email';
    }
    return null;
  }

/*  static String? validateAddress(String address) {
    if (address.isEmpty) {
      return "Address can't be empty";
    } else if (!GetUtils.isUsername(address)) {
      return 'Enter valid address';
    }
    return null;
  }*/
  //Modified by Shubham
  static String? validateAddress(String address) {
    if (address.isEmpty) {
      return "Address is required";
    } else if (address.length < 6 || address.length > 250) {
      return 'Enter valid address';
    }
    return null;
  }

/*  static String? validateFirstName(String firstName) {
    if (firstName.isEmpty) {
      return "";
    } else if (!GetUtils.isUsername(firstName)) {
      return 'Enter a valid username';
    }
    return null;
  }*/
//Modified by Shubham
  static String? validateFirstName(String firstName) {
    if (firstName.isEmpty) {
      return "First name is required";
    } else if (firstName.length < 3 || firstName.length > 50) {
      return 'Enter valid first name';
    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(firstName)) {
      return 'Enter valid first name';
    }
    return null;
  }

/*  static String? validateLastName(String lastName) {
    if (lastName.isEmpty) {
      return "Enter last name";
    }
    return null;
  }*/
  //Modified by Shubham
  static String? validateLastName(String lastName) {
    if (lastName.isEmpty) {
      return "Last name is required";
    } else if (lastName.length < 1 || lastName.length > 50) {
      return 'Enter valid last name';
    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(lastName)) {
      return 'Enter valid last name';
    }
    return null;
  }

  static String? validatePincode(String pincode) {
    if (pincode.isEmpty) {
      return "Pincode is required";
    } else if (GetUtils.isLengthLessOrEqual(pincode, 5)) {
      return 'Enter a valid pincode';
    }
    return null;
  }

  static String? validateMobileNumber(String mobileNo) {
    if (mobileNo.isEmpty) {
      return 'Mobile number can\'t be empty';
    } else if (!RegExp(r'^[6-9]\d{9}$').hasMatch(mobileNo)) {
      return 'Enter a valid mobile number';
    }
    return null;
  }

  static String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password can\'t be empty';
    } else if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? validateOtp(String otp) {
    if (otp.isEmpty) {
      return 'Please enter OTP';
    } else if (otp.length < 6) {
      return 'Please check messages for valid OTP';
    }
    return null;
  }
}

class RmiTextInputFormatter {
  static List<TextInputFormatter> usernameInputFormatter(
      {required bool capitalized}) {
    return [
      TextInputFormatter.withFunction((oldValue, newValue) {
        return newValue.copyWith(
            text: capitalized != null && capitalized == true
                ? newValue.text.toUpperCase()
                : newValue.text);
      })
    ];
  }

  static List<TextInputFormatter> mobileNumberInputFormatter() {
    return [LengthLimitingTextInputFormatter(10)];
  }

  static List<TextInputFormatter> pincodeInputFormatter() {
    return [
      LengthLimitingTextInputFormatter(6),
      FilteringTextInputFormatter.digitsOnly
    ];
  }

  static List<TextInputFormatter> emailNumberInputFormatter() {
    return [LengthLimitingTextInputFormatter(35)];
  }

  static List<TextInputFormatter> decimalInputFormatter() {
    return [
      LengthLimitingTextInputFormatter(16),
      TextInputFormatter.withFunction((oldValue, newValue) {
        final text = newValue.text;
        if (text.isEmpty) {
          return newValue;
        }
        final regExp = RegExp(r'^\d+(\.\d{0,2})?$');

        if (regExp.hasMatch(text)) {
          return newValue;
        }
        return oldValue;
      }),
    ];
  }

  static List<TextInputFormatter> addressInputFormatter() {
    return [
      TextInputFormatter.withFunction((oldValue, newValue) {
        final text = newValue.text;
        if (text.isEmpty) {
          return newValue;
        }
        final regExp = RegExp(r'^[a-zA-Z0-9#/\-(),. ]*$');

        if (regExp.hasMatch(text)) {
          return newValue;
        }
        return oldValue;
      }),
    ];
  }

  static List<TextInputFormatter> uppercaseInputFormatter() {
    return [
      TextInputFormatter.withFunction((oldValue, newValue) {
        final text = newValue.text;
        if (text.isEmpty) {
          return newValue;
        }
        final regExp = RegExp(r'^[A-Z0-9 ]*$');

        if (regExp.hasMatch(text)) {
          return newValue;
        }
        return oldValue;
      }),
    ];
  }

  static List<TextInputFormatter> descriptionInputFormatter() {
    return [
      TextInputFormatter.withFunction((oldValue, newValue) {
        final text = newValue.text;
        if (text.isEmpty) {
          return newValue;
        }
        final regExp = RegExp(r'^[a-zA-Z0-9#/\-(),. ]*$');

        if (regExp.hasMatch(text)) {
          return newValue;
        }
        return oldValue;
      }),
    ];
  }
}
