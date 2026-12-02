import 'package:flutter/material.dart';

import '../l10n.dart';
import '../models.dart';
import '../storage.dart';

/// El usuario marca de la lista los que quiere aprender. Devuelve `List<QuizItem>`.
class PickItemsScreen extends StatefulWidget {
  final Topic topic;
  final int maxCount;
  const PickItemsScreen({super.key, required this.topic, required this.maxCount});

  @override
  State<PickItemsScreen> createState() => _PickItemsScreenState();
}

class _PickItemsScreenState extends State<PickItemsScreen> {
  late final List<QuizItem> _all = Repo.newItems(widget.topic);
  final _selected = <String>{};
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final visible = _all.where((i) => i.summary.toLowerCase().contains(q)).toList();
    final full = _selected.length >= widget.maxCount;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.pickTitle),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text('${_selected.length} / ${widget.maxCount}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: t.search,
                border: const OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 88),
              itemCount: visible.length,
              itemBuilder: (_, i) {
                final item = visible[i];
                final checked = _selected.contains(item.id);
                return CheckboxListTile(
                  value: checked,
                  title: Text(item.prompt, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(item.summary),
                  onChanged: (!checked && full)
                      ? null
                      : (v) => setState(() {
                            v! ? _selected.add(item.id) : _selected.remove(item.id);
                          }),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _selected.isEmpty
            ? null
            : () => Navigator.pop(
                  context,
                  _all.where((i) => _selected.contains(i.id)).toList(),
                ),
        icon: const Icon(Icons.play_arrow),
        label: Text(t.start(_selected.length)),
      ),
    );
  }
}
