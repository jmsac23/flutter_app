import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/values_manager.dart';

class FormFields extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final String hintText;
  final bool obscureText;
  final bool showSuffixIcon;
  final bool hasError;
  final String? errorText;

  const FormFields({
    super.key,
    required this.controller,
    this.onChanged,
    required this.hintText,
    this.obscureText = false,
    this.showSuffixIcon = false,
    this.hasError = false,
    this.errorText,
  });

  @override
  State<FormFields> createState() => _FormFieldsState();
}

class _FormFieldsState extends State<FormFields> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();

    _obscureText = widget.obscureText;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          onChanged: widget.onChanged,
          style: TextStyle(
            color: widget.hasError
                ? const Color.fromRGBO(239, 68, 68, 1)
                : const Color.fromRGBO(30, 41, 59, 1),
          ),
          obscureText: _obscureText,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(color: Color.fromRGBO(148, 163, 184, 1)),
            suffixIcon: widget.showSuffixIcon
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                    icon: Icon(
                      _obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: _obscureText
                          ? widget.hasError
                                ? Color.fromRGBO(239, 68, 68, 1)
                                : Color.fromRGBO(148, 163, 184, 1)
                          : Color.fromRGBO(59, 130, 246, 1),
                    ),
                  )
                : null,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSize.s12),
              borderSide: BorderSide(color: Color.fromRGBO(148, 163, 184, 1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: widget.hasError
                    ? Color.fromRGBO(239, 68, 68, 1)
                    : Color.fromRGBO(59, 130, 246, 1),
              ),
            ),
          ),
        ),

        if (widget.hasError && widget.errorText != null) ...[
          const SizedBox(height: 6),
          Text(
            widget.errorText!,
            style: const TextStyle(
              color: Color.fromRGBO(244, 67, 54, 1),
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }
}
