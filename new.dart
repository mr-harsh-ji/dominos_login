import 'package:dominos_login/phone_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class OtpScreen extends StatefulWidget {
  final String verificationid;

  const OtpScreen({super.key, required this.verificationid});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  // Initialize the controllers and focus nodes at declaration to avoid LateInitializationError.
  final List<TextEditingController> _otpControllers =
  List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());


  @override
  void initState() {
    super.initState();
    // No initialization needed here as it's done above.
  }

  @override
  void dispose() {
    // Dispose of all controllers and focus nodes to avoid memory leaks
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<PhoneProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          width: 340,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          // Optional: for consistent padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 40),
              // Back button
              InkWell(
                onTap: () {
                  // Handle back button press
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  }
                },
                child: const Icon(
                  Icons.arrow_back, // Using a Material Design icon
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'OTP Verification',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8), // Adjusted spacing
              Row(
                children: <Widget>[
                  const Text(
                    'OTP has been send to ',
                    style: TextStyle(fontSize: 13, color: Colors.black),
                  ),
                  const Text(
                    '+91- xxxxxxxxxx ',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      // Handle change number action
                    },
                    child: const Text(
                      'Change',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF2196F3),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // OTP Input Fields
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // Distribute space evenly
                children: List.generate(6, (index) {
                  return SizedBox(
                    width: 45,
                    height: 55,
                    child: TextField(
                      controller: _otpControllers[index],
                      // Use the controller for this specific field
                      focusNode: _focusNodes[index],
                      // Assign the focus node
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      // Allow only one digit per field
                      decoration: InputDecoration(
                        counterText: "", // Hide the counter
                        border: OutlineInputBorder( // Example border
                            borderSide: const BorderSide(color: Colors.grey),
                            borderRadius: BorderRadius.circular(5.0)),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10.0), // Adjust padding
                      ),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                      // Style for the input text
                      onChanged: (value) {
                        // Automatically move focus to the next or previous field
                        if (value.length == 1 && index < 5) {
                          FocusScope.of(context)
                              .requestFocus(_focusNodes[index + 1]);
                        } else if (value.isEmpty && index > 0) {
                          FocusScope.of(context)
                              .requestFocus(_focusNodes[index - 1]);
                        }
                      },
                    ),
                  );
                }),
              ),
              const SizedBox(height: 15),
              const Align(
                alignment: Alignment.center,
                child: Text(
                  'Trying to auto read your OTP',
                  style: TextStyle(color: Color(0xFF404040), fontSize: 13),
                ),
              ),
              const SizedBox(height: 15),
              const Align(
                alignment: Alignment.center,
                child: Text(
                  'Resend OTP in 44s ', // You'll need to make this dynamic
                  style: TextStyle(color: Color(0xFF404040), fontSize: 13),
                ),
              ),
              const Spacer(), // Pushes the login button to the bottom
              SizedBox(
                width: double.infinity,
                height: 48, // Consistent button height
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onPressed: () async {
                    // Combine the OTP from the controllers to form a single string.
                    final String otp = _otpControllers.map((
                        controller) => controller.text).join();

                    // Check if the OTP has 6 digits before proceeding.
                    if (otp.length == 6) {
                      // NOTE: You will likely need to update your PhoneProvider's verifyOtp method
                      // to accept the verificationId and the OTP string.
                      await provider.verifyOtp(context,otp);
                    } else {
                      // Optionally, show a message to the user if the OTP is incomplete.
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              "Please enter the complete 6-digit OTP."),
                        ),
                      );
                    }
                  },
                  child: const Text(
                      'Login', style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(height: 20), // Padding at the bottom
            ],
          ),
        ),
      ),
    );
  }
}
