import 'package:flutter/material.dart';

import '../l10n.dart';
import '../models.dart';
import '../storage.dart';
import 'language_screen.dart';
import 'topic_menu_screen.dart';

/// Pantalla inicial: elegir verbos o palabras.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _open(Topic t) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TopicMenuScreen(topic: t)),
    );
    setState(() {}); // refresca los contadores
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LanguageScreen()),
                    );
                    setState(() {});
                  },
                  icon: const Icon(Icons.language),
                  label: Text(Repo.language.name),
                ),
              ),
              Text('English Trainer',
                  style: text.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(t.homeQuestion, style: text.titleMedium),
              const SizedBox(height: 32),
              _TopicCard(
                icon: Icons.swap_horiz,
                topic: Topic.verbs,
                learned: Repo.learnedItems(Topic.verbs).length,
                total: Repo.allVerbs().length,
                onTap: () => _open(Topic.verbs),
              ),
              const SizedBox(height: 16),
              _TopicCard(
                icon: Icons.translate,
                topic: Topic.words,
                learned: Repo.learnedItems(Topic.words).length,
                total: Repo.allWords().length,
                onTap: () => _open(Topic.words),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  final IconData icon;
  final Topic topic;
  final int learned;
  final int total;
  final VoidCallback onTap;

  const _TopicCard({
    required this.icon,
    required this.topic,
    required this.learned,
    required this.total,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: scheme.primaryContainer,
                child: Icon(icon, size: 32, color: scheme.onPrimaryContainer),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.topicTitle(topic),
                        style: text.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(t.progress(learned, total)),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: total == 0 ? 0 : learned / total,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
