import 'package:flutter/material.dart';
import 'package:smart_cafe_frontend/src/core/config/env.dart';
import 'package:smart_cafe_frontend/src/features/tables/presentation/table_session_card.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Cafe Tablet'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Role: ${AppEnv.deviceRole}'),
            const SizedBox(height: 12),
            const TableSessionCard(tableCode: 'T-01'),
            const SizedBox(height: 24),
            const Text(
              'Foundation ready: menu browsing, cart actions, and kitchen dispatch modules plug in here.',
            ),
          ],
        ),
      ),
    );
  }
}
