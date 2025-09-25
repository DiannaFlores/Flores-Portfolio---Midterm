class SkillCategory {
  final String title;
  final List<String> skills;

  const SkillCategory({
    required this.title,
    required this.skills,
  });
}

class PortfolioData {
  static const List<SkillCategory> skillCategories = [
    SkillCategory(
      title: 'Leadership & Collaboration',
      skills: ['Team Leadership', 'Project Management', 'Communication'],
    ),
    SkillCategory(
      title: 'Design & Creativity',
      skills: ['UI/UX (Figma, Canva)', 'Prototyping'],
    ),
    SkillCategory(
      title: 'Research & Communication',
      skills: ['Research Writing', 'Public Speaking', 'Critical Thinking'],
    ),
  ];
}
