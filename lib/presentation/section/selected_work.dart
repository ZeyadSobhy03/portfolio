import 'package:material_ui/material_ui.dart';
import 'package:portfolio/presentation/section/hero_card.dart';
import 'package:url_launcher/url_launcher.dart';

class Project {
  final String number;
  final String title;
  final String description;
  final List<String> tags;
  final String? liveUrl;
  final String imageUrl;
  final String? githubUrl;
  final String? desktopUrl;
  final String? mobileUrl;

  const Project({
    required this.number,
    required this.title,
    required this.description,
    required this.tags,
    this.liveUrl,
    this.githubUrl,
    required this.imageUrl, this.desktopUrl, this.mobileUrl,
  });
}

const _projects = [

  Project(
    number: '01',
    imageUrl: 'assets/images/image1.png',
    title: 'HR Management System',
    description:
        'Employees, daily attendance and payroll with Arabic RTL. '
        'Permissions and salary visibility are enforced in the database, '
        'not just in the UI.',
    tags: [
      'Flutter Web',
      'Supabase',
      'Row Level Security',
      'Bloc',
      'Edge Functions',
    ],
    liveUrl: 'https://zeyadsobhy03.github.io/hr_project/',
    githubUrl: 'https://github.com/ZeyadSobhy03/hr_project',
    desktopUrl: 'https://drive.google.com/file/d/1PfIU0kl5-1Yj2Jt-p7br754MycznOVAb/view?usp=sharing',
    mobileUrl: 'https://drive.google.com/file/d/1dwIQTIHqRNeQ_C5EAQ0jYGP5HQYdreRR/view?usp=sharing'
  ),
  Project(
    imageUrl: 'assets/images/image2.png',
    number: '02',
    title: 'Bills System',
    description:
        'Sales invoicing with live totals, linked discounts, saved drafts '
        'and atomic saves through Postgres functions, plus a sales report.',
    tags: [
      'Flutter',
      'Supabase',
      'PostgreSQL RPC',
      'Cubit',
      'Clean Architecture',
    ],
    liveUrl: 'https://zeyadsobhy03.github.io/Bills-SRS/',
    githubUrl: 'https://github.com/ZeyadSobhy03/Bills-SRS',
    desktopUrl: 'https://drive.google.com/file/d/1svgUXK2Lb5WwlawHr3sHACLNeU1au5ft/view?usp=sharing',
    mobileUrl: 'https://drive.google.com/file/d/1kXI0gc9i855auac_fmPleLUWXetW9Nbr/view?usp=sharing'
  ),
  Project(
    number: '03',
    imageUrl: 'assets/images/image3.png',
    title: 'Edura',
    description:
    'A learning app with separate student '
        'and teacher experiences: lessons, homework, exams, attendance, '
        'chats and performance analytics.',
    tags: [
      'Flutter',
      'Supabase',
      'Firebase',
      'Cubit',
      'get_it + injectable',
    ],
    liveUrl: 'https://github.com/ZeyadSobhy03/edura',
    githubUrl: 'https://github.com/ZeyadSobhy03/edura',
    mobileUrl: 'https://drive.google.com/file/d/19UxXDxDHNQ2Gkw1Qdt3tdNvnXjVsxD-A/view?usp=sharing'
  ),
  Project(
    number: '04',
    imageUrl: 'assets/images/image4.png',
    title: 'Islami',
    description:
    'An Arabic-first app for daily worship: Quran, hadith, azkar, '
        'tasbeeh, radio, prayer times and Qibla direction.',
    tags: ['Flutter', 'Dart', 'Audio', 'Notifications', 'Local Storage'],
    githubUrl: 'https://github.com/ZeyadSobhy03/islami'
     ,mobileUrl: 'https://drive.google.com/file/d/18o2B1MV7rk6e9gdiwVKzHhxU1q5lnDH-/view?usp=sharing'
  ),
  Project(
    number: '05',
    imageUrl: 'assets/images/image5.png',
    title: 'Eventaly',
    description:
    'Discover and manage events with category filters, map locations '
        'and favorites, in Arabic and English with light and dark themes.',
    tags: ['Flutter', 'Firebase Auth', 'Cloud Firestore', 'Provider', 'Google Maps'],
    githubUrl: 'https://github.com/ZeyadSobhy03/eventaly',
    mobileUrl: 'https://drive.google.com/file/d/16mUDRYCMH8H9FQUXGA7MVgGdXL3yCM8N/view?usp=sharing'
  ),
  Project(
    number: '06',
    imageUrl: 'assets/images/image6.png',
    title: 'LifeLink',
    mobileUrl :'https://drive.google.com/file/d/1Sy15NNEN9x60dY86UPwtN8YzfrESyo8C/view?usp=sharing',
    description:
    'A bilingual blood donation app with donor, hospital and admin roles: '
        'urgent requests, appointment QR codes, rewards and analytics.',
    tags: ['Flutter', 'Cubit', 'REST API', 'Firebase', 'Google Maps'],
    githubUrl: 'https://github.com/ZeyadSobhy03/blood_donation_app',


  ),
];

class SelectedWork extends StatelessWidget {
  const SelectedWork({super.key});

  static const _ink = Color(0xFF1F2430);
  static const _muted = Color(0xFF5F6677);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: LayoutBuilder(
          builder: (context, c) {
            final h = HeroCard.hPadFor(c.maxWidth);
            final columns = c.maxWidth >= 900 ? 2 : 1;
            const gap = 28.0;
            final inner = c.maxWidth - h * 2;
            final cardWidth = (inner - gap * (columns - 1)) / columns;

            return Padding(
              padding: EdgeInsets.fromLTRB(h, 56, h, 56),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selected work',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'A selection of projects built with a focus on clean code, practical solutions, and great user experiences.',
                    style: TextStyle(color: _muted, fontSize: 15),
                  ),
                  const SizedBox(height: 28),
                  Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    crossAxisAlignment: WrapCrossAlignment.start,
                    children: [
                      for (final p in _projects)
                        SizedBox(
                          width: cardWidth,
                          child: ProjectCard(project: p),
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final Project project;

  const ProjectCard({super.key, required this.project});

  static const _ink = Color(0xFF1F2430);
  static const _muted = Color(0xFF5F6677);
  static const _link = Color(0xFF0B7BB5);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: HeroCard.line),
        borderRadius: BorderRadius.circular(24),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Preview(imageUrl: project.imageUrl),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.number,
                  style: const TextStyle(
                    color: _link,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  project.title,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -.5,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  project.description,
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 14,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final t in project.tags) _TagPill(t)],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 18,
                  children: [
                    if (project.liveUrl != null)
                      _LinkText('Live demo', project.liveUrl!),
                    if (project.githubUrl != null)
                      _LinkText('GitHub', project.githubUrl!),
                    if(project.desktopUrl != null)
                      _LinkText('Desktop View ', project.desktopUrl!),
                    if(project.mobileUrl != null)
                      _LinkText('Mobile View', project.mobileUrl!),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TagPill extends StatelessWidget {
  final String label;

  const _TagPill(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: HeroCard.sand,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF5F6677),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _LinkText extends StatelessWidget {
  final String label;
  final String url;

  const _LinkText(this.label, this.url);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _launchUrl(url),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF0B7BB5),
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }
}

class _Preview extends StatelessWidget {
  final String imageUrl;

  const _Preview({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        children: [
          Positioned.fill(child: Image.asset(imageUrl, fit: BoxFit.cover)),
        ],
      ),
    );
  }
}
