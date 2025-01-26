import 'package:flutter/material.dart';
import 'dart:math';

class ThirdScreen extends StatefulWidget {
  const ThirdScreen({super.key});

  @override
  _ThirdScreenState createState() => _ThirdScreenState();
}

class _ThirdScreenState extends State<ThirdScreen> {
  final int _maxAttempts = 5;  // Maximum number of times the button can be pressed
  int _attempts = 0;  // Current number of attempts
  String? _prediction;  // To store the formatted prediction value
  bool _isLoading = false;  // Loader state

  void _getNextOdd() {
    if (_attempts < _maxAttempts) {
      setState(() {
        _isLoading = true;  // Show loader
        _attempts++;
      });

      // Simulate a delay for the loading animation
      Future.delayed(const Duration(seconds: 2), () {
        // Generate a random prediction value
        int randomWholeNumber = Random().nextInt(191) + 10; // Random whole number between 10 and 200
        _prediction = '${randomWholeNumber.toStringAsFixed(1)} X'; // Format as "10.0 X"

        setState(() {
          _isLoading = false;  // Hide loader
        });
      });
    } else {
      // Optionally show a message that the maximum attempts have been reached
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maximum odds retrieved for today!')),
      );
    }
  }

  Widget _buildWatermark() {
    return Container(
      color: Colors.white.withOpacity(0.3), // Background color with some opacity
      child: Center(
        child: Text(
          'Aviator Predictor Pro', // Replace with your desired watermark text
          style: TextStyle(
            fontSize: 50,
            color: Colors.blue.withOpacity(0.1), // Watermark color with some opacity
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Today\'s Prediction')),
      body: Stack(
        children: <Widget>[
          // Background watermark
          _buildWatermark(),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Add your logo here
                Image.asset('assets/images/logo.png', height: 100), // Display the logo
                const SizedBox(height: 20),
                const Text(
                  'Your Aviator Prediction:',
                  style: TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 20),
                if (_isLoading) // Show loader animation
                  const CircularProgressIndicator(),
                if (_prediction != null)
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.red, width: 4), // Red border
                    ),
                    padding: const EdgeInsets.all(30.0), // Increased padding for larger text
                    child: Center(
                      child: Text(
                        _prediction!,
                        style: const TextStyle(fontSize: 36, color: Colors.red),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _getNextOdd,
                  child: const Text('Next Odd'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
