import 'package:flutter/material.dart';

class CustomNavigationDrawer extends StatelessWidget {
  final Function(String) onNavigate;
  final VoidCallback onClose;

  const CustomNavigationDrawer({
    Key? key,
    required this.onNavigate,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Backdrop
        GestureDetector(
          onTap: onClose,
          child: Container(
            color: Colors.black.withOpacity(0.5),
          ),
        ),
        // Drawer content
        Positioned(
          top: 0,
          right: 0,
          bottom: 0,
          child: Container(
            width: 250,
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(-2, 0),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 60,
                  left: 20,
                  right: 20,
                  bottom: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildNavigationItem(
                      label: 'Home',
                      onTap: () => onNavigate('home'),
                    ),
                    const SizedBox(height: 16),
                    _buildNavigationItem(
                      label: 'Profile',
                      onTap: () => onNavigate('profile'),
                    ),
                    const SizedBox(height: 16),
                    _buildNavigationItem(
                      label: 'Projects',
                      onTap: () => onNavigate('projects'),
                    ),
                    const SizedBox(height: 16),
                    _buildNavigationItem(
                      label: 'Contact',
                      onTap: () => onNavigate('contact'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationItem({
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xFF374151),
            ),
          ),
        ),
      ),
    );
  }
}