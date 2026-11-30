import 'package:flutter/material.dart';

class MainErrorWidget extends StatelessWidget {
  final String errorMsg;
  final VoidCallback onRetry;

  const MainErrorWidget({
    super.key,
    required this.errorMsg,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).splashColor;
    final buttonBg = Theme.of(context).splashColor;
    final buttonFg = Theme.of(context).primaryColor;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            errorMsg,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: textColor,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonBg,
              foregroundColor: buttonFg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            onPressed: onRetry,
            child: Text(
              'Try Again',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: buttonFg,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
