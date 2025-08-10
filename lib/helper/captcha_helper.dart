import 'dart:math';

class CaptchHelper {
  static String generateRandomString(int length) {
    Random randomGen = Random();
    String alphabetNumeric = "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz";
    String generatedString = List.generate(length, (index) {
      return alphabetNumeric[(randomGen.nextInt(alphabetNumeric.length))];
    }).join();
    return generatedString;
  }
}