import 'package:flutter/material.dart';
import 'package:my_portfolio/widgets/weather_location_widget.dart'; // use the new widget
import 'package:url_launcher/url_launcher.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({Key? key}) : super(key: key);

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Get In Touch',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF374151),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Email
                  _buildContactItem(
                    icon: Icons.email,
                    iconColor: Colors.red,
                    title: 'Email',
                    subtitle: 'diannapflores@gmail.com',
                    onTap: () async {
                      final Uri emailUri = Uri(
                        scheme: 'mailto',
                        path: 'diannapflores@gmail.com',
                      );
                      await _launchUrl(emailUri);
                    },
                  ),
                  const SizedBox(height: 16),

                  // Phone
                  _buildContactItem(
                    icon: Icons.phone,
                    iconColor: Colors.green,
                    title: 'Phone',
                    subtitle: '+63 912 345 6789',
                    onTap: () async {
                      final Uri phoneUri = Uri(
                        scheme: 'tel',
                        path: '+639123456789',
                      );
                      await _launchUrl(phoneUri);
                    },
                  ),
                  const SizedBox(height: 16),

                  // Facebook
                  _buildContactItem(
                    icon: Icons.facebook,
                    iconColor: Colors.blue,
                    title: 'Facebook',
                    subtitle: 'facebook.com/yang.flores',
                    onTap: () async {
                      final Uri fbUri = Uri.parse('https://www.facebook.com/yang.flores17');
                      await _launchUrl(fbUri);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ✅ Compact weather widget with API key
            WeatherLocationWidget(
              city: 'Davao City, Philippines',
              apiKey: '9a4752a2138477cad8fa7c99e4151b17', // <- put your key here or from .env
            ),

            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF374151),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}