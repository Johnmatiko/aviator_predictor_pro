import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

String? verificationCode;  // Global variable to store the verification code

Future<bool> sendVerificationCodeToTelegram(String botToken, String username) async {
  // Generate a random 6-digit verification code
  verificationCode = (Random().nextInt(900000) + 100000).toString();

  final url = Uri.parse("https://api.telegram.org/bot$botToken/sendMessage");
  final message = "Your verification code is: $verificationCode";

  try {
    final response = await http.post(
      url,
      body: {
        "chat_id": username.startsWith('@') ? username : '@$username',
        "text": message,
      },
    );

    final data = json.decode(response.body);

    if (data['ok'] == true) {
      return true;  // Message sent successfully
    } else {
      print("Error sending message: ${data['description']}");
      return false; // Error in sending message
    }
  } catch (error) {
    print("An error occurred: $error");
    return false;
  }
}

bool verifyCode(String inputCode) {
  return inputCode == verificationCode;
}
