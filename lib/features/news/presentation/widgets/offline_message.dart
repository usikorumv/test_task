import 'package:flutter/material.dart';
import 'package:test_task/core/l10n/l10n_extension.dart';

class OfflineMessage extends StatelessWidget {
  const OfflineMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        context.l10n.offlineError,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
    );
  }
}
