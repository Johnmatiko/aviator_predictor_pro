import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart'; // Import for clipboard operations

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  // Function to launch Telegram
  Future<void> _launchTelegram() async {
    const telegramUrl = 'https://t.me/betpawaaviator'; // Admin's Telegram link
    if (await canLaunch(telegramUrl)) {
      await launch(telegramUrl); // Launch the URL
    } else {
      throw 'Could not launch $telegramUrl';
    }
  }

  // Function to copy the Telegram link to clipboard
  void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text)); // Copy the text to clipboard
    // Show a snackbar to confirm the action
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Telegram link copied to clipboard!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, String?>;
    const String mainAccessCode = 'LIAM2345';  // The main access code
    final TextEditingController accessCodeController = TextEditingController();  // Controller for access code input

    return Scaffold(
      appBar: AppBar(
        title: const Text('Access Code'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Add your logo here
            Image.asset('assets/images/logo.png', height: 100), // Display the logo
            const SizedBox(height: 20),
            Text('Username: ${args['username']}'),
            Text('Email: ${args['email']}'),
            Text('Selected Betting Firm: ${args['bettingFirm']}'),
            const SizedBox(height: 20),
            TextFormField(
              controller: accessCodeController,
              decoration: const InputDecoration(labelText: 'Enter Access Code'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Check if the entered code is correct
                if (accessCodeController.text == mainAccessCode) {
                  // If correct, navigate to the ThirdScreen
                  Navigator.pushNamed(context, '/thirdScreen', arguments: args);
                } else {
                  // Show error if the access code is incorrect
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Invalid access code!')),
                  );
                }
              },
              child: const Text('Verify Access Code'),
            ),
            const SizedBox(height: 20),
            // Payment methods
            const Text(
              'Accepted Payment Methods: MPesa, Mukuru, Crypto, Western Union, FNB',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            // Contact admin link
            GestureDetector(
              onTap: _launchTelegram,
              child: const Text(
                'Contact the admin now to pay for the access code',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue,
                  decoration: TextDecoration.none, // Remove underline
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Copy link button
            TextButton(
              onPressed: () => _copyToClipboard(context, 'https://t.me/betpawaaviator'),
              child: const Text(
                'Copy Telegram Link',
                style: TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline, // Underline for link
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
