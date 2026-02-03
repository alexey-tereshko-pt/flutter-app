import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../counter_provider.dart';

class CounterSection extends ConsumerWidget {
  const CounterSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Taps: $count', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => ref.read(counterProvider.notifier).increment(),
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => ref.read(counterProvider.notifier).decrement(),
          icon: const Icon(Icons.remove),
          label: const Text('Remove'),
        ),
      ],
    );
  }
}
