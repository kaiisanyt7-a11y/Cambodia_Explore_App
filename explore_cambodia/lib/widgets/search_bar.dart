import 'package:flutter/material.dart';

import '../utils/strings.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
    this.onDark = false,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: onDark ? Colors.white : scheme.surfaceContainerHighest.withOpacity(0.7),
        borderRadius: BorderRadius.circular(28),
      ),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        textInputAction: TextInputAction.search,
        style: TextStyle(color: onDark ? Colors.black87 : null),
        decoration: InputDecoration(
          hintText: context.tr('searchHint'),
          hintStyle: TextStyle(color: onDark ? Colors.black45 : null),
          prefixIcon: Icon(Icons.search, color: onDark ? Colors.black54 : null),
          suffixIcon: (controller != null && !readOnly)
              ? ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller!,
                  builder: (context, value, _) => value.text.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            controller!.clear();
                            onChanged?.call('');
                          },
                        ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}
