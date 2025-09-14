import 'package:dominos_login/home_screen.dart';
import 'package:dominos_login/phone_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NumberScreen extends StatefulWidget {
  const NumberScreen({super.key});

  @override
  State<NumberScreen> createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
  var phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<PhoneProvider>(context, listen: false);

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Container(
            width: 340,
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            // Added padding for better spacing
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // Align children to the start
              children: <Widget>[
                SizedBox(height: 35),
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () {
                      // Handle skip button tap
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    },
                    child: Text(
                      'Skip',
                      style: TextStyle(fontSize: 16, color: Color(0xFF2196F3)),
                    ),
                  ),
                ),
                SizedBox(height: 10), // Adjusted spacing
                Image.asset(
                  'assets/dominologo.png', // Replace with your asset path
                  width: 100,
                  height: 60,
                ),
                SizedBox(height: 20), // Added spacing
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // Distribute space
                  children: <Widget>[
                    _buildIconTextItem(
                      'assets/discount.png',
                      'Personalized Offers',
                      iconWidth: 40,
                      textWidth: 75,
                    ),
                    _buildIconTextItem(
                      'assets/pizza.png',
                      'Loyalty Reward',
                      iconWidth: 30,
                      textWidth: 45,
                    ),
                    _buildIconTextItem(
                      'assets/payment.png',
                      'Easy Payment',
                      iconWidth: 40,
                      textWidth: 55,
                    ),
                  ],
                ),
                SizedBox(height: 20), // Added spacing
                Text(
                  'Login to unlock awesome benefits',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 15),

                Stack(
                  children: <Widget>[
                    TextField(
                      controller: provider.phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: 'Enter Mobile Number',
                        counterText: "",
                        hintStyle: TextStyle(color: Colors.black),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(
                            color: Colors.grey,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12.0,
                          horizontal: 10.0,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 15,
                      top: -8,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        color: Colors.white,
                        child: Text(
                          'Mobile Number',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF007AFF),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      'By Going forward you accept ',
                      style: TextStyle(fontSize: 10),
                    ),
                    Text(
                      'Terms & Condition',
                      style: TextStyle(fontSize: 10, color: Color(0xFF3F51B5)),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    onPressed: () {
                      // Handle button press
                      provider.sendOtp(context);
                    }, child: Text(
                      'Send OTP',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 20), // Add some padding at the bottom
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildIconTextItem(
  String imagePath,
  String text, {
  double iconWidth = 40,
  double textWidth = 75,
}) {
  return Column(
    children: <Widget>[
      Image.asset(
        imagePath,
        width: iconWidth,
        height: 30,
      ),
      SizedBox(height: 4),
      SizedBox(
        width: textWidth,
        child: Text(
          text,
          textAlign: TextAlign.center, // Center the text
          style: TextStyle(fontSize: 13, color: Colors.black),
          softWrap: true,
          maxLines: 2,
        ),
      ),
    ],
  );
}
