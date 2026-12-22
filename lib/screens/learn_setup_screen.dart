import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n.dart';
import '../models.dart';
import '../storage.dart';
import '../theme.dart';
import 'custom_entry_screen.dart';
import 'pick_items_screen.dart';
import 'practice_screen.dart';

/// Elegir cuántos aprender y cómo elegirlos (aleatorio, de la lista o escribiéndolos).
class LearnSetupScreen extends StatefulWidget {
  final Topic topic;
  const LearnSetupScreen({super.key, required this.topic});

  @override
  State<LearnSetupScreen> createState() => _LearnSetupScreenState();
}

class _LearnSetupScreenState extends State<LearnSetupScreen> {
  static const _maxCount = 30;
  late final int _available = Repo.newItems(widget.topic).length;
  late int _count = min(5, max(1, _available));

  Topic get topic => widget.topic;

  void _start(List<QuizItem> items) {
    if (items.isEmpty) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => PracticeScreen(topic: topic, items: items)),
    );
  }

  void _random() {
    final items = Repo.newItems(topic)..shuffle();
    _start(items.take(_count).toList());
  }

  Future<void> _pick() async {
    final items = await Navigator.push<List<QuizItem>>(
      context,
      MaterialPageRoute(builder: (_) => PickItemsScreen(topic: topic, maxCount: _count)),
    );
    if (items != null) _start(items);
  }

  Future<void> _write() async {
    final items = await Navigator.push<List<QuizItem>>(
      context,
      MaterialPageRoute(builder: (_) => CustomEntryScreen(topic: topic, count: _count)),
    );
    if (items != null) _start(items);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final fromListOk = _available > 0;
    final tooMany = _count > _available;

    return Scaffold(
      appBar: AppBar(title: Text(t.learnNew(topic))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(t.quantity, style: text.titleMedium),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filledTonal(
                onPressed: _count > 1 ? () => setState(() => _count--) : null,
                icon: const Icon(Icons.remove),
              ),
              SizedBox(
                width: 80,
                child: Text('$_count',
                    textAlign: TextAlign.center,
                    style: text.displaySmall?.copyWith(fontWeight: FontWeight.bold)),
              ),
              IconButton.filledTonal(
                onPressed: _count < _maxCount ? () => setState(() => _count++) : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            t.toLearn(_available),
            textAlign: TextAlign.center,
            style: text.bodySmall,
          ),
          const SizedBox(height: 28),
          Text(t.whoChooses, style: text.titleMedium),
          const SizedBox(height: 8),
          _Option(
            icon: Icons.casino,
            title: t.optRandom,
            subtitle: !fromListOk
                ? t.noneLeft
                : tooMany
                    ? t.onlyLeft(_available)
                    : t.randomN(_count),
            onTap: fromListOk ? _random : null,
          ),
          _Option(
            icon: Icons.checklist,
            title: t.optPick,
            subtitle: fromListOk ? t.pickUpTo(_count) : t.noneLeft,
            onTap: fromListOk ? _pick : null,
          ),
          _Option(
            icon: Icons.edit,
            title: t.optWrite,
            subtitle: t.writeN(_count),
            onTap: _write,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cyan.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cyan.withValues(alpha: 0.3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, color: AppColors.cyan),
                const SizedBox(width: 12),
                Expanded(child: Text(t.rule)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Option extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _Option({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: GradientIcon(icon, size: 42),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.play_arrow_rounded, color: AppColors.violet),
        enabled: onTap != null,
        onTap: onTap,
      ),
    );
  }
}
