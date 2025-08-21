import 'package:flutter/material.dart';

class SaledListItem extends StatelessWidget {
  final String label;
  final int? flex;
  final double fontSize;
  final TextAlign? textAlign;
  const SaledListItem({
    super.key,
    required this.label,
    this.flex,
    this.textAlign,
    this.fontSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex ?? 2,
      child: Text(
        label,
        textAlign: textAlign,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        style: TextStyle(fontSize: fontSize),
      ),
    );
  }
}
