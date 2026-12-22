import 'package:flutter/material.dart';

import '../l10n.dart';
import '../models.dart';
import '../storage.dart';
import '../theme.dart';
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
      body: Stack(
        children: [
          // Brillo de color difuminado detrás del título.
          Positioned(
            top: -120,
            left: -80,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [
                  AppColors.violet.withValues(alpha: 0.35),
                  AppColors.violet.withValues(alpha: 0),
                ]),
              ),
            ),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: ActionChip(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LanguageScreen()),
                      );
                      setState(() {});
                    },
                    avatar: const Icon(Icons.language, size: 18, color: AppColors.cyan),
                    label: Text(Repo.language.name),
                  ),
                ),
                const SizedBox(height: 24),
                ShaderMask(
                  shaderCallback: AppColors.primaryGradient.createShader,
                  child: Text('English Trainer',
                      style: text.displaySmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -1,
                      )),
                ),
                const SizedBox(height: 8),
                Text(t.homeQuestion,
                    style: text.titleMedium?.copyWith(color: AppColors.textMuted)),
                const SizedBox(height: 36),
                _TopicCard(
                  icon: Icons.bolt,
                  topic: Topic.verbs,
                  learned: Repo.learnedItems(Topic.verbs).length,
                  total: Repo.allVerbs().length,
                  onTap: () => _open(Topic.verbs),
                ),
                const SizedBox(height: 20),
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
        ],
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
    final text = Theme.of(context).textTheme;
    const onCard = Colors.white;
    return GradientCard(
      gradient: AppColors.topicGradient(topic),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, size: 28, color: onCard),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward, color: onCard),
            ],
          ),
          const SizedBox(height: 24),
          Text(t.topicTitle(topic),
              style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: onCard)),
          const SizedBox(height: 4),
          Text(t.progress(learned, total),
              style: text.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.85))),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: total == 0 ? 0 : learned / total,
            minHeight: 8,
            color: onCard,
            backgroundColor: Colors.white.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(8),
          ),
        ],
      ),
    );
  }
}
