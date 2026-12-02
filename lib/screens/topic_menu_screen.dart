import 'package:flutter/material.dart';

import '../l10n.dart';
import '../models.dart';
import '../storage.dart';
import 'learn_setup_screen.dart';
import 'learned_list_screen.dart';
import 'review_screen.dart';

/// Menú de verbos o palabras: aprender nuevos, repasar o ver la lista.
class TopicMenuScreen extends StatefulWidget {
  final Topic topic;
  const TopicMenuScreen({super.key, required this.topic});

  @override
  State<TopicMenuScreen> createState() => _TopicMenuScreenState();
}

class _TopicMenuScreenState extends State<TopicMenuScreen> {
  Topic get topic => widget.topic;

  Future<void> _go(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final learned = Repo.learnedItems(topic).length;
    final langName = Repo.language.name;
    final pending = Repo.newItems(topic).length;

    return Scaffold(
      appBar: AppBar(title: Text(t.topicTitle(topic))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (topic == Topic.words) ...[
            Text(t.howToPractice,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<WordDirection>(
              segments: [
                ButtonSegment(
                  value: WordDirection.englishToNative,
                  label: Text('${t.englishName} → $langName'),
                ),
                ButtonSegment(
                  value: WordDirection.nativeToEnglish,
                  label: Text('$langName → ${t.englishName}'),
                ),
              ],
              selected: {Repo.direction},
              onSelectionChanged: (s) async {
                await Repo.setDirection(s.first);
                setState(() {});
              },
            ),
            const SizedBox(height: 24),
          ],
          _MenuTile(
            icon: Icons.school,
            title: t.learnNew(topic),
            subtitle: t.toLearn(pending),
            onTap: () => _go(LearnSetupScreen(topic: topic)),
          ),
          _MenuTile(
            icon: Icons.replay,
            title: t.review,
            subtitle: learned == 0
                ? t.nothingLearned
                : t.inYourList(learned),
            onTap: learned == 0 ? null : () => _go(ReviewScreen(topic: topic)),
          ),
          _MenuTile(
            icon: Icons.list_alt,
            title: t.myList,
            subtitle: t.myListSub,
            onTap: () => _go(LearnedListScreen(topic: topic)),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Icon(icon, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        enabled: onTap != null,
        onTap: onTap,
      ),
    );
  }
}
