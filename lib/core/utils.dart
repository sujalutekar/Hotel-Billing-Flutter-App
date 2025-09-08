import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';

showSuccessSnackBar(BuildContext context, String message, {int duration = 4}) {
  AnimatedSnackBar.removeAll();
  AnimatedSnackBar.material(
    message,
    type: AnimatedSnackBarType.success,
  ).show(context);
}

showErrorSnackBar(BuildContext context, String message) {
  AnimatedSnackBar.removeAll();
  AnimatedSnackBar.material(
    message,
    type: AnimatedSnackBarType.error,
  ).show(context);
}

showDialogBox(
  BuildContext context, {
  required String title,
  required String content,
  required VoidCallback onConfirm,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('Cancel'),
          ),
          TextButton(onPressed: onConfirm, child: const Text('Confirm')),
        ],
      );
    },
  );
}
