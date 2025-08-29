import 'package:flutter/services.dart';

class PhoneNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String newText = newValue.text;

    // Allow input starting with '09' or '9'
    if (newText.startsWith('0') && !newText.startsWith('09')) {
      // If the input starts with '0' but not '09', remove the leading '0'
      newText = newText.substring(1);
    }

    return TextEditingValue(
      text: newText,
      selection: newValue.selection,
    );
  }
}
