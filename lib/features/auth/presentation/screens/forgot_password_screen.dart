import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/success_view.dart';
import '../providers/auth_providers.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _phone = TextEditingController();
  final _code = TextEditingController();
  final _newPassword = TextEditingController();
  bool _sent = false;
  bool _done = false;

  @override
  void dispose() {
    _phone.dispose();
    _code.dispose();
    _newPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authNotifierProvider);
    ref.listen(authNotifierProvider, (previous, next) {
      if (next.recoverPasswordSuccess != null && previous?.recoverPasswordSuccess != next.recoverPasswordSuccess) {
        if (_sent)
          setState(() => _done = true);
        else
          setState(() => _sent = true);
      }
    });
    if (_done) {
      return Scaffold(
        appBar: AppBar(title: const Text('Password reset')),
        body: SuccessView(
          title: 'Password updated',
          message: 'You can now sign in with your new password.',
          actionLabel: 'Back to sign in',
          onAction: () => context.pop(),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Reset password')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'We’ll send a one-time code to the phone number on your staff account.',
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Phone number'),
          ),
          if (_sent) ...[
            const SizedBox(height: 14),
            TextField(
              controller: _code,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(labelText: 'SMS code'),
            ),
            TextField(
              controller: _newPassword,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'New password'),
            ),
          ],
          if (state.recoverPasswordError != null) ...[
            const SizedBox(height: 10),
            Text(
              state.recoverPasswordError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 20),
          AppButton(
            label: _sent ? 'Reset password' : 'Send code',
            loading: state.isRecoveringPassword,
            onPressed: _sent ? _reset : _start,
          ),
        ],
      ),
    );
  }

  void _start() {
    if (_phone.text.trim().isEmpty) return;
    ref.read(authNotifierProvider.notifier).startRecovery(_phone.text.trim());
  }

  void _reset() {
    if (_code.text.trim().length != 6 || _newPassword.text.isEmpty) return;
    ref
        .read(authNotifierProvider.notifier)
        .resetPassword(
          _phone.text.trim(),
          _code.text.trim(),
          _newPassword.text,
        );
  }
}
