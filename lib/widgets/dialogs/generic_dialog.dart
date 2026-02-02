import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';

typedef DialogOptionBuilder<T> = List<Map<String, dynamic>> Function();

Future<T?> showGenericDialog<T>({
  required BuildContext context,
  required Widget title,
  required Widget content,
  DialogOptionBuilder<T>? optionBuilder,
  bool barrierDismissible = true,
}) {
  final options = optionBuilder?.call() ?? [];

  return showDialog<T?>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (context) {
      return AlertDialog(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        title: title,
        content: content,
        actions: options.isNotEmpty
            ? [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: options.map((option) {
                    final String optionTitle = option['title'] ?? '';
                    final dynamic value = option['value'];

                    final LinearGradient? optionGradient =
                        option['gradient'] as LinearGradient?;

                    final Color fallbackColor =
                        option['color'] ??
                        const Color.fromRGBO(241, 245, 249, 1);

                    final Color optionTextColor =
                        option['textColor'] ?? fallbackColor;

                    return TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(value);
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.all(AppSize.s6),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSize.s10,
                          vertical: AppSize.s10,
                        ),
                        decoration: BoxDecoration(
                          gradient: optionGradient,
                          color: optionGradient == null ? fallbackColor : null,
                          borderRadius: BorderRadius.circular(AppSize.s20),
                        ),
                        child: Text(
                          optionTitle,
                          style: TextStyle(
                            color: optionTextColor,
                            fontSize: AppSize.s14,
                            fontWeight: FontWeightManager.medium,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ]
            : null,
      );
    },
  );
}
