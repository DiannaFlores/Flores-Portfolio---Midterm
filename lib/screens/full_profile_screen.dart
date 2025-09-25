import 'package:flutter/material.dart';
import '../models/skill_category.dart';

class FullProfileScreen extends StatelessWidget {
  final Function(String) onNavigate;

  const FullProfileScreen({
    Key? key,
    required this.onNavigate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back button
            OutlinedButton(
              onPressed: () => onNavigate('profile'),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF20B2AA)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text(
                '← Back',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF20B2AA),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // About Me Section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About Me',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF374151),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'I am a BSIT-4th yr student who enjoys leading teams, designing, and creating solutions for both academic and personal projects. I take pride in guiding projects to success and continuously seek opportunities to learn new things for my personal and professional growth.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Color(0xFF374151),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Skills Section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Skills',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Leadership & Collaboration
                  _buildSkillCategory(PortfolioData.skillCategories[0]),
                  const SizedBox(height: 16),

                  // Design & Creativity
                  _buildSkillCategory(PortfolioData.skillCategories[1]),
                  const SizedBox(height: 16),

                  // Technical
                  _buildSkillCategory(PortfolioData.skillCategories[2]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillCategory(SkillCategory category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category.title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: category.skills.map((skill) => Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: const Color(0xFF20B2AA),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Text(
              skill,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF20B2AA),
              ),
            ),
          )).toList(),
        ),
      ],
    );
  }
}
