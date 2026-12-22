import 'package:flutter/material.dart';

import '../l10n.dart';
import '../storage.dart';
import '../verb_forms.dart';

/// Escribes un verbo (en cualquiera de sus formas o en tu idioma)
/// y te muestra sus tres formas.
class VerbLookupScreen extends StatefulWidget {
  const VerbLookupScreen({super.key});

  @override
  State<VerbLookupScreen> createState() => _VerbLookupScreenState();
}

class _VerbLookupScreenState extends State<VerbLookupScreen> {
  final _controller = TextEditingController();
  List<VerbLookupResult>? _results;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search() {
    final q = _controller.text;
    setState(() => _results = q.trim().isEmpty ? null : VerbForms.lookup(q, Repo.lang));
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: Text(t.lookupTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            autocorrect: false,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              labelText: t.lookupField,
              suffixIcon: IconButton(icon: const Icon(Icons.search), onPressed: _search),
            ),
            onSubmitted: (_) => _search(),
          ),
          const SizedBox(height: 24),
          if (results != null && results.isEmpty)
            Text(t.lookupNotFound, textAlign: TextAlign.center),
          if (results != null)
            for (final r in results) _ResultCard(r),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final VerbLookupResult result;
  const _ResultCard(this.result);

  @override
  Widget build(BuildContext context) {
    final v = result.verb;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final meaning = v.meaning(Repo.lang);

    Widget form(String label, String value) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: text.labelMedium?.copyWith(color: scheme.outline)),
              Text(value.replaceAll('/', ' / '),
                  style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
        );

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Chip(
              avatar: Icon(result.irregular ? Icons.star : Icons.check, size: 18),
              label: Text(result.irregular ? t.irregularVerb : t.regularVerb),
            ),
            if (meaning.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(meaning, style: text.titleMedium),
            ],
            const SizedBox(height: 8),
            form(t.baseLabel, v.base),
            form(t.pastLabel, v.past),
            form(t.participleLabel, v.participle),
            if (!result.irregular) ...[
              const SizedBox(height: 8),
              Text(t.regularNote, style: text.bodySmall),
            ],
          ],
        ),
      ),
    );
  }
}
