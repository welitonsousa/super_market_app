import 'package:flutter/material.dart';

class AppBigButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  const AppBigButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
          onTap: onPressed,
          child: Card(
            child: Column(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 16),
                Icon(
                  icon,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
              ],
            ),
          )),
    );
  }
}
