import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../models.dart';
import '../storage.dart';

/// Lista de lo aprendido; permite quitar elementos para volver a aprenderlos.
class LearnedListScreen extends StatefulWidget {
  final Topic topic;
  const LearnedListScreen({super.key, required this.topic});

  @override
  State<LearnedListScreen> createState() => _LearnedListScreenState();
}

class _LearnedListScreenState extends State<LearnedListScreen> {
  Future<void> _remove(QuizItem item) async {
    await Repo.unlearn(widget.topic, item.id);
    setState(() {});
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(t.removedSnack(item.prompt)),
        action: SnackBarAction(
          label: t.undo,
          onPressed: () async {
            await Repo.markLearned(widget.topic, item.id);
            if (mounted) setState(() {});
          },
        ),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final items = Repo.learnedItems(widget.topic);
    return Scaffold(
      appBar: AppBar(
        title: Text(t.listTitle(items.length)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(24),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(t.topicTitle(widget.topic)),
          ),
        ),
      ),
      body: items.isEmpty
          ? Center(child: Text(t.nothingLearned))
          : ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final item = items[i];
                return ListTile(
                  leading: const Icon(Icons.check_circle, color: AppColors.success),
                  title: Text(item.summary),
                  trailing: IconButton(
                    tooltip: t.removeTooltip,
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () => _remove(item),
                  ),
                );
              },
            ),
    );
  }
}
