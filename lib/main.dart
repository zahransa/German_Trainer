import 'package:flutter/material.dart';

void main() {
  runApp(const GermanTrainerApp());
}

class GermanTrainerApp extends StatelessWidget {
  const GermanTrainerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'German Trainer A1–B1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

enum MenuCategory { course, exam }

class MenuItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final MenuCategory category;

  const MenuItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.category,
  });
}

// Top-level menu items: A1, A2, B1, and Exam prep for each
const menuItems = <MenuItem>[
  // Courses
  MenuItem(
    id: 'course_a1',
    title: 'A1',
    subtitle: 'Beginner course',
    icon: Icons.looks_one,
    category: MenuCategory.course,
  ),
  MenuItem(
    id: 'course_a2',
    title: 'A2',
    subtitle: 'Elementary course',
    icon: Icons.looks_two,
    category: MenuCategory.course,
  ),
  MenuItem(
    id: 'course_b1',
    title: 'B1',
    subtitle: 'Intermediate course',
    icon: Icons.looks_3,
    category: MenuCategory.course,
  ),

  // Exam preparation
  MenuItem(
    id: 'exam_a1',
    title: 'A1 Exam',
    subtitle: 'Preparation & mock tests',
    icon: Icons.assignment,
    category: MenuCategory.exam,
  ),
  MenuItem(
    id: 'exam_a2',
    title: 'A2 Exam',
    subtitle: 'Preparation & mock tests',
    icon: Icons.assignment_turned_in,
    category: MenuCategory.exam,
  ),
  MenuItem(
    id: 'exam_b1',
    title: 'B1 Exam',
    subtitle: 'Preparation & mock tests',
    icon: Icons.school,
    category: MenuCategory.exam,
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _onMenuTap(BuildContext context, MenuItem item) {
    switch (item.id) {
      case 'exam_b1':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const B1ExamScreen()),
        );
        break;
      default:
        // For now, others just show a SnackBar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Not implemented yet: ${item.title} (${item.id})'),
            duration: const Duration(seconds: 1),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final courseItems =
        menuItems.where((m) => m.category == MenuCategory.course).toList();
    final examItems =
        menuItems.where((m) => m.category == MenuCategory.exam).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('German Trainer A1–B1'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose your path',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Courses and exam preparation from A1 to B1.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),

            // Courses section
            Text(
              'Courses',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 120,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: courseItems.length,
              itemBuilder: (context, index) {
                final item = courseItems[index];
                return _MenuCard(
                  item: item,
                  onTap: () => _onMenuTap(context, item),
                );
              },
            ),

            const SizedBox(height: 24),

            // Exam section
            Text(
              'Exam preparation',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 120,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: examItems.length,
              itemBuilder: (context, index) {
                final item = examItems[index];
                return _MenuCard(
                  item: item,
                  onTap: () => _onMenuTap(context, item),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final MenuItem item;
  final VoidCallback onTap;

  const _MenuCard({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).colorScheme.surfaceVariant,
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(item.icon, size: 28),
            const Spacer(),
            Text(
              item.title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              item.subtitle,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class B1ExamScreen extends StatelessWidget {
  const B1ExamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('B1 Exam Preparation'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Reading'),
              Tab(text: 'Listening'),
              Tab(text: 'Writing'),
              Tab(text: 'Speaking'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            B1ReadingTab(),
            B1ListeningTab(),
            B1WritingTab(),
            B1SpeakingTab(),
          ],
        ),
      ),
    );
  }
}
class B1ReadingTab extends StatefulWidget {
  const B1ReadingTab({super.key});

  @override
  State<B1ReadingTab> createState() => _B1ReadingTabState();
}

class _B1ReadingTabState extends State<B1ReadingTab> {
  int? _selectedIndex;
  bool _showResult = false;

  @override
  Widget build(BuildContext context) {
    const text = '''
Online-Forum: Wohnen in der Stadt

Ich wohne seit einem Jahr in Düsseldorf. Die Miete ist hoch, aber ich finde immer etwas zu tun: Kino, Theater, Cafés...
''';

    const question = 'Seit wann wohnt die Person in Düsseldorf?';
    const options = [
      'Seit einem Monat',
      'Seit einem Jahr',
      'Seit drei Jahren',
    ];
    const correctIndex = 1;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reading – Example Task',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              text.trim(),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Text(
              question,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ...List.generate(options.length, (index) {
              final isSelected = _selectedIndex == index;
              return Card(
                child: ListTile(
                  title: Text(options[index]),
                  leading: Radio<int>(
                    value: index,
                    groupValue: _selectedIndex,
                    onChanged: (value) {
                      setState(() {
                        _selectedIndex = value;
                        _showResult = false;
                      });
                    },
                  ),
                  trailing: isSelected && _showResult
                      ? Icon(
                          index == correctIndex
                              ? Icons.check_circle
                              : Icons.cancel,
                        )
                      : null,
                ),
              );
            }),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _selectedIndex == null
                  ? null
                  : () {
                      setState(() {
                        _showResult = true;
                      });
                    },
              child: const Text('Check answer'),
            ),
            if (_showResult) ...[
              const SizedBox(height: 12),
              Text(
                _selectedIndex == correctIndex
                    ? '✅ Correct! — seit einem Jahr.'
                    : '❌ Not correct. Richtige Antwort: "Seit einem Jahr."',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              const Text(
                'Arabic explanation:\n"seit einem Jahr" = منذ سنة واحدة.',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
class B1ListeningTab extends StatelessWidget {
  const B1ListeningTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Listening – Example Task (Layout only)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            const Text(
              'Here we will later add an audio player.\n'
              'For now, imagine you hear a short announcement about a train delay.',
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.play_circle_outline),
                title: const Text('Play audio (coming soon)'),
                subtitle: const Text('Train announcement: delay information'),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Audio functionality will be added later (just a placeholder now).'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Question:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'Was erfahren Sie in der Durchsage?',
            ),
            const SizedBox(height: 8),
            const Text('a) Der Zug fällt aus.\n'
                'b) Der Zug hat Verspätung.\n'
                'c) Der Zug fährt von einem anderen Gleis.'),
          ],
        ),
      ),
    );
  }
}
class B1WritingTab extends StatefulWidget {
  const B1WritingTab({super.key});

  @override
  State<B1WritingTab> createState() => _B1WritingTabState();
}

class _B1WritingTabState extends State<B1WritingTab> {
  final TextEditingController _controller = TextEditingController();
  bool _showModel = false;

  static const String _promptDe = '''
Sie haben einen Deutschkurs besucht, der nicht Ihren Erwartungen entsprach.
Schreiben Sie eine E-Mail an die Sprachschule (ca. 120 Wörter).

Gehen Sie auf diese Punkte ein:
• Warum schreiben Sie?
• Was war das Problem?
• Was wünschen Sie sich als Lösung?
''';

  static const String _modelAnswerDe = '''
Sehr geehrte Damen und Herren,

ich schreibe Ihnen wegen des Deutschkurses B1, den ich im Oktober besucht habe. Leider entsprach der Kurs nicht meinen Erwartungen. In der Anzeige stand, dass die Gruppe klein ist, aber wir waren mehr als 20 Teilnehmer. Außerdem war das Niveau sehr unterschiedlich, deshalb habe ich wenig gelernt.

Ich möchte Sie bitten, mir einen Teil der Kursgebühr zurückzuzahlen oder mir einen Platz in einem anderen Kurs anzubieten.

Mit freundlichen Grüßen
Saeed Zahran
''';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _wordCount(String text) {
    final words = text
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    return words.length;
  }

  @override
  Widget build(BuildContext context) {
    final wordCount = _wordCount(_controller.text);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Writing – Complaint Email',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(
            _promptDe.trim(),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Text(
            'Your answer (target: 100–140 words)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: TextField(
              controller: _controller,
              maxLines: null,
              expands: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Write your email here...',
                alignLabelWithHint: true,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          const SizedBox(height: 8),
          Text('Word count: $wordCount'),
          const SizedBox(height: 8),
          Row(
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _showModel = !_showModel;
                  });
                },
                child: Text(_showModel ? 'Hide model answer' : 'Show model answer'),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Arabic tip: اكتب فقرة قصيرة، واذكر سبب الكتابة، المشكلة، والحل الذي تريده.',
                ),
              ),
            ],
          ),
          if (_showModel) ...[
            const SizedBox(height: 12),
            Text(
              'Model answer:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Theme.of(context).colorScheme.surfaceVariant,
              ),
              child: Text(
                _modelAnswerDe.trim(),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
class B1SpeakingTab extends StatelessWidget {
  const B1SpeakingTab({super.key});

  @override
  Widget build(BuildContext context) {
    const topic = 'Soziale Medien';
    const pointsDe = [
      'Wie oft nutzen Sie soziale Medien?',
      'Was finden Sie gut daran?',
      'Was finden Sie schlecht?',
      'Ihre Meinung: Sind soziale Medien wichtig?',
    ];

    const usefulPhrasesDe = [
      'Meiner Meinung nach...',
      'Einerseits..., andererseits...',
      'Ich bin der Ansicht, dass...',
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Speaking – Presentation Task',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'Thema: $topic',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Sprechen Sie 3–4 Minuten über dieses Thema. Gehen Sie auf diese Punkte ein:',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            ...pointsDe.map((p) => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• '),
                    Expanded(child: Text(p)),
                  ],
                )),
            const SizedBox(height: 16),
            Text(
              'Nützliche Redemittel:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ...usefulPhrasesDe.map((p) => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• '),
                    Expanded(child: Text(p)),
                  ],
                )),
            const SizedBox(height: 16),
            const Text(
              'Arabic tip:\nتدرّب على الكلام بصوت عالٍ 3 دقائق. استخدم عبارات الرأي مثل: meiner Meinung nach, ich finde, ich glaube.',
            ),
          ],
        ),
      ),
    );
  }
}
