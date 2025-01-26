import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'dart:math';

const String _botToken = '7826793572:AAHGqK46tVzQdIkVFrouZqxE1jjnEwKeuy8';
const String _adminChatId = '6895184632';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  _FirstScreenState createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _otpController = TextEditingController();

  String? _selectedBettingFirm;
  String _generatedOtp = '';
  bool _isOtpSent = false;

  final List<String> _bettingFirms = [
    '1xBet', '1xBet Kenya', '1xBet Uganda', '888Sport', 'BetPawa', 'Bet Flash', 'Bet King',
    'Bet Namibia', 'Bet South Sudan', 'Bet9ja', 'BetsGhana', 'BikoBet', 'BikoBet Tanzania',
    'Betway', 'Betway Kenya', 'Betway Namibia', 'Betway Tanzania', 'Betway Uganda', 'Bwin',
    'EasiBet', 'EthioBet', 'GameBet', 'GhanaBet', 'GoldBet', 'Hollywood Bets', 'Luxe Bet',
    'Maalin Bet', 'MaxBet', 'MaxBet Tanzania', 'MobiBet', 'NBL (Namibia Bookmakers Ltd)',
    'NairaBet', 'Nile Bet', 'NostalgiaBet', 'Odibets', 'Odibets Kenya', 'ParionsWeb', 'Pesa 365',
    'Pesa 365 Tanzania', 'PesaBet', 'PesaBet Uganda', 'Pinnacle Sports', 'Premier Bet', 'SaharaBet',
    'SBC (Swaziland Betting Company)', 'Sportingbet', 'SportPesa', 'SportPesa Kenya', 'SportPesa Nigeria',
    'SportPesa Tanzania', 'SportPesa Uganda', 'SportPesa Zimbabwe', 'SunBet', 'SwaziBet', 'Winamax',
    'Yatunde Bet', 'Zambian Bet', 'ZimBet',
  ];

  // Generate a random 6-digit OTP
  String _generateOtp() {
    final random = Random();
    return List.generate(6, (_) => random.nextInt(10)).join();
  }

  // Send OTP via SMTP email
  Future<void> _sendOtp() async {
    setState(() {
      _generatedOtp = _generateOtp();
      _isOtpSent = true;
    });

    // SMTP Server settings
    final smtpServer = SmtpServer(
      'smtp.gmail.com',  // SMTP server (e.g., Gmail)
      username: 'freebizke@gmail.com',  // SMTP username
      password: 'pzfmsqytphkofjyf',   // SMTP password (or app-specific password)
    );

    final message = Message()
      ..from = const Address('freebizke@gmail.com', 'Aviator Pro')
      ..recipients.add(_emailController.text)
      ..subject = 'Your OTP Code'
      ..text = 'Your OTP code is $_generatedOtp';

    try {
      await send(message, smtpServer);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('OTP sent to ${_emailController.text}')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to send OTP: $e')),
      );
    }
  }

  // Verify OTP
  void _verifyOtp() {
    if (_otpController.text == _generatedOtp) {
      _submitForm();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incorrect OTP. Please try again.')),
      );
    }
  }

  // Submit form data to Telegram bot
  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final args = {
        'username': _usernameController.text,
        'email': _emailController.text,
        'bettingFirm': _selectedBettingFirm,
      };

      await _sendUserDataToAdmin(args);  // Send data to admin via Telegram bot
      Navigator.pushNamed(context, '/secondScreen', arguments: args);
    }
  }

  // Send user data to Telegram bot
  Future<void> _sendUserDataToAdmin(Map<String, String?> args) async {
    final message = "New Registration:\nUsername: ${args['username']}\nEmail: ${args['email']}\nSelected Betting Firm: ${args['bettingFirm']}";
    const url = 'https://api.telegram.org/bot$_botToken/sendMessage';

    await http.post(
      Uri.parse(url),
      body: {
        'chat_id': _adminChatId,
        'text': message,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration', textAlign: TextAlign.center),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Add your logo here
              Image.asset('assets/images/logo.png', height: 100), // Display the logo
              const SizedBox(height: 20),
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: 'Telegram Username'),
                validator: (value) => value!.isEmpty ? 'Username is required' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) => value!.isEmpty ? 'Email is required' : null,
              ),
              DropdownButtonFormField<String>(
                value: _selectedBettingFirm,
                decoration: const InputDecoration(labelText: 'Select Betting Firm'),
                items: _bettingFirms.map((String firm) {
                  return DropdownMenuItem<String>(
                    value: firm,
                    child: Text(firm),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedBettingFirm = value;
                  });
                },
                validator: (value) => value == null ? 'Please select a betting firm' : null,
              ),
              const SizedBox(height: 20),
              if (_isOtpSent)
                Column(
                  children: [
                    TextField(
                      controller: _otpController,
                      decoration: const InputDecoration(
                        labelText: 'OTP',
                        hintText: 'Enter OTP sent to your email',
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _verifyOtp,
                      child: const Text('Verify OTP'),
                    ),
                  ],
                )
              else
                ElevatedButton(
                  onPressed: () async {
                    if (_emailController.text.isNotEmpty) {
                      await _sendOtp();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter your email')),
                      );
                    }
                  },
                  child: const Text('Send OTP'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
