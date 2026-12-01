import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/section_tile.dart';
import '../providers/transfers_providers.dart';

class TransfersScreen extends ConsumerStatefulWidget {
  const TransfersScreen({super.key});
  @override
  ConsumerState<TransfersScreen> createState() => _TransfersScreenState();
}

class _TransfersScreenState extends ConsumerState<TransfersScreen> {
  final _ticketId = TextEditingController();
  final _targetCutterId = TextEditingController();
  final _reason = TextEditingController();
  final _transferId = TextEditingController();
  final _bookingToken = TextEditingController();

  @override
  void dispose() {
    _ticketId.dispose();
    _targetCutterId.dispose();
    _reason.dispose();
    _transferId.dispose();
    _bookingToken.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = ref.watch(transfersNotifierProvider);
    ref.listen(transfersNotifierProvider, (previous, next) {
      final message = next.success ?? next.error;
      if (message != null &&
          message != previous?.success &&
          message != previous?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionTitle(
          title: 'Ticket transfers',
          subtitle: 'Propose a move, record customer consent, then execute it.',
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Propose transfer',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                _field(_ticketId, 'Ticket ID'),
                _field(_targetCutterId, 'Target cutter ID'),
                _field(_reason, 'Reason'),
                AppButton(
                  label: 'Send proposal',
                  icon: Icons.send_outlined,
                  loading: action.isLoading,
                  onPressed: () {
                    if (_ticketId.text.isEmpty ||
                        _targetCutterId.text.isEmpty ||
                        _reason.text.isEmpty)
                      return;
                    ref
                        .read(transfersNotifierProvider.notifier)
                        .propose(
                          ticketId: _ticketId.text.trim(),
                          toCutterId: _targetCutterId.text.trim(),
                          reason: _reason.text.trim(),
                        );
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Customer decision',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                _field(_transferId, 'Transfer ID'),
                _field(_bookingToken, 'Booking token'),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: action.isLoading
                          ? null
                          : () => _consent(false),
                      child: const Text('Decline'),
                    ),
                    FilledButton(
                      onPressed: action.isLoading ? null : () => _consent(true),
                      child: const Text('Accept'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Execute accepted transfer',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                AppButton(
                  label: 'Execute transfer',
                  icon: Icons.swap_horiz,
                  loading: action.isLoading,
                  onPressed: () {
                    if (_transferId.text.trim().isEmpty) return;
                    ref
                        .read(transfersNotifierProvider.notifier)
                        .execute(_transferId.text.trim());
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _field(TextEditingController controller, String label) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
    ),
  );

  void _consent(bool accept) {
    if (_transferId.text.isEmpty || _bookingToken.text.isEmpty) return;
    ref
        .read(transfersNotifierProvider.notifier)
        .consent(
          transferId: _transferId.text.trim(),
          accept: accept,
          bookingToken: _bookingToken.text.trim(),
        );
  }
}
