// models/portfolio_data.dart
//
// This file holds ALL the data shown on the portfolio website.
// Students: change the values here to personalise the portfolio —
// no need to touch the layout files at all.

// ─── Project Model ────────────────────────────────────────────────────────────
class Project {
  final String title;
  final String description;
  final List<String> technologies;
  final String imageLabel;

  const Project({
    required this.title,
    required this.description,
    required this.technologies,
    required this.imageLabel,
  });
}

// ─── Experience Model ─────────────────────────────────────────────────────────
class Experience {
  final String company;
  final String position;
  final String duration;
  final String description;

  const Experience({
    required this.company,
    required this.position,
    required this.duration,
    required this.description,
  });
}

// ─── Skill Model ──────────────────────────────────────────────────────────────
class Skill {
  final String name;
  final String category;

  const Skill({required this.name, required this.category});
}

// ─── Sample Portfolio Data ────────────────────────────────────────────────────
// Replace every value below with your own information.

class PortfolioData {
  // Personal Info
  static const String name  = 'Abdul Rizwan';
  static const String title = 'Flutter Developer & UI Designer';
  static const String intro =
      'I build beautiful, cross-platform apps using Flutter. '
      'Passionate about clean code, great UX, and open source.';
  static const String aboutMe =
      "Hi! I'm Rizwan, a software developer with 3 years of experience building "
      'mobile and web applications. I love solving real problems through elegant '
      'code and intuitive design. When I\'m not coding, you\'ll find me hiking '
      'or experimenting with new frameworks.';

  // Education
  static const String degree         = 'B.Tech Computer Science';
  static const String university     = 'Abdul Kalam Technology';
  static const String graduationYear = '2021';

  // Contact
  static const String email    = 'abdulrizwan5116@gmail.com';
  static const String phone    = '9633386101';
  static const String linkedin = 'linkedin.com/in/aneesan';
  static const String github   = 'github.com/abdulrizwan5116-ship-it';

  // Skills
  static const List<Skill> skills = [
    Skill(name: 'Flutter',      category: 'Mobile'),
    Skill(name: 'Dart',         category: 'Mobile'),
    Skill(name: 'Python',       category: 'Backend'),
    Skill(name: 'AI/ML',        category: 'Data Science'),
    Skill(name: 'UI Design',    category: 'Design'),
    Skill(name: 'Git',          category: 'Tools'),
  ];

  // Projects
  static const List<Project> projects = [
    Project(
      title: 'Advanced Python Programming',
      description: 'A project focused on automation, data processing, and backend scripting using Python.',
      technologies: ['Python', 'Pandas', 'Flask'],
      imageLabel: 'Python',
    ),
    Project(
      title: 'Flutter UI Designing',
      description: 'Designed polished Flutter interfaces with responsive layouts, animations, and reusable widget patterns.',
      technologies: ['Flutter', 'Dart', 'Figma'],
      imageLabel: 'Flutter UI',
    ),
    Project(
      title: 'AIML',
      description: 'Built AI/ML prototypes for classification, prediction, and conversational interfaces using Python.',
      technologies: ['Python', 'TensorFlow', 'scikit-learn'],
      imageLabel: 'AIML',
    ),
  ];

  // Experience
  static const List<Experience> experiences = [
    Experience(
      company: 'TechCorp Solutions',
      position: 'Junior Flutter Developer',
      duration: 'Jun 2023 – Present',
      description: 'Building and maintaining cross-platform mobile apps for '
          'enterprise clients. Led the migration of a legacy Android app to Flutter.',
    ),
    Experience(
      company: 'StartUp Hub',
      position: 'Mobile Intern',
      duration: 'Jan 2023 – May 2023',
      description: 'Developed UI components for a React Native app and wrote '
          'unit tests using Jest. Assisted in Firebase integration.',
    ),
    Experience(
      company: 'Freelance',
      position: 'Flutter Developer',
      duration: '2021 – 2022',
      description: 'Delivered three client projects: a restaurant ordering app, '
          'a church events app, and a personal finance tracker.',
    ),
  ];
}
