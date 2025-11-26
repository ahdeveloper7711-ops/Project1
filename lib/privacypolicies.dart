import 'package:flutter/material.dart';

class PrivacyPolici extends StatelessWidget {
  const PrivacyPolici({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        centerTitle: true,
        title: const Text(
          "Privacy Policy",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Center(
              child: Icon(
                Icons.privacy_tip_outlined,
                color: Colors.green,
                size: 70,
              ),
            ),
            SizedBox(height: 15),
            Text(
              "Privacy Policy for To Do Well App",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 15),

            Text(
              "Last Updated: October 2025\n",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            Text(
              "1. Introduction\n",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "Welcome to the To Do Well app! Your privacy is important to us. "
                  "This Privacy Policy explains how we collect, use, and protect your personal data when you use our application.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            SizedBox(height: 15),

            Text(
              "2. Information We Collect\n",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "We value your privacy and do not collect any personal data such as your name, email, or contact information. "
                  "All your tasks and notes are stored locally on your own device. "
                  "This means your information never leaves your phone.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            SizedBox(height: 15),

            Text(
              "3. How We Use Your Information\n",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "Since your data stays on your device, we only use it to display your tasks and improve your in-app experience. "
                  "We do not share your data with anyone.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            SizedBox(height: 15),

            Text(
              "4. Third-Party Services\n",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "This app may use third-party services such as Google AdMob for displaying ads. "
                  "These services may collect limited, non-personal information such as device type and usage analytics to improve performance and ad relevance.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            SizedBox(height: 15),

            Text(
              "5. Data Security\n",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "We take reasonable steps to protect your data and ensure it remains safe on your device. "
                  "However, please note that no system can guarantee 100% security.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            SizedBox(height: 15),

            Text(
              "6. Changes to This Policy\n",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "We may update our Privacy Policy from time to time. "
                  "You are advised to review this page periodically for any changes. "
                  "We will notify you of any significant updates within the app.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            SizedBox(height: 15),

            Text(
              "7. Contact Us\n",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "If you have any questions about this Privacy Policy, please contact us at:\n"
                  "📧 Email: alihassan931687@gmail.com",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            SizedBox(height: 30),

            Center(
              child: Text(
                "Thank you for trusting To Do Well!",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

            ),

          ],

        ),
      ),
    );
  }
}
