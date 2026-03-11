import 'package:flutter/material.dart';

class TableSessionCard extends StatelessWidget {
  const TableSessionCard({required this.tableCode, super.key});

  final String tableCode;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Active table: $tableCode',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            FilledButton(
              onPressed: () {},
              child: const Text('Open Cart'),
            ),
          ],
        ),
      ),
    );
  }
}
