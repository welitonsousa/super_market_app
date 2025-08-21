import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppBigFormField extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final TextInputType textInputType;
  final bool readOnly;
  final TextInputAction textInputAction;
  final List<TextInputFormatter> inputFormatters;
  final String? Function(String?)? validator;
  final TextAlign textAlign;
  final Widget? suffix;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final bool? autofocus;
  final FocusNode? focus;
  const AppBigFormField({
    super.key,
    required this.label,
    this.controller,
    this.focus,
    this.textInputType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.inputFormatters = const [],
    this.validator,
    this.textAlign = TextAlign.right,
    this.readOnly = false,
    this.suffix,
    this.onChanged,
    this.autofocus,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: autofocus ?? false,
      controller: controller,
      focusNode: focus,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: Theme.of(context).textTheme.headlineLarge,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        contentPadding: const EdgeInsets.all(20),
        suffixIcon: suffix,
      ),
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      style: TextStyle(fontSize: 40),
      keyboardType: textInputType,
      readOnly: readOnly,
      textAlign: textAlign,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      validator: validator,
    );
  }
}
