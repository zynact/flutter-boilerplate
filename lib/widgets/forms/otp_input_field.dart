import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';

class OtpInputField extends StatefulWidget {
  const OtpInputField({
    super.key,
    required this.onChanged,
    this.onSubmitted,
    this.length = 6,
  }) : assert(length > 0);

  final ValueChanged<String> onChanged;
  final ValueChanged<String>? onSubmitted;
  final int length;

  @override
  State<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField> {
  late List<TextEditingController> _digits;
  late List<FocusNode> _focusNodes;

  String get _value => _digits.map((digit) => digit.text).join();

  @override
  void initState() {
    super.initState();
    _initializeFields();
  }

  void _initializeFields() {
    _digits = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void didUpdateWidget(covariant OtpInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.length != widget.length) {
      _disposeFields();
      _initializeFields();
    }
  }

  void _onDigitChanged(int index, String value) {
    if (value.length > 1) {
      final start = value.length == widget.length ? 0 : index;
      for (
        var offset = 0;
        offset < value.length && start + offset < widget.length;
        offset++
      ) {
        _digits[start + offset].text = value[offset];
      }
      _focusNodes[(start + value.length).clamp(0, widget.length - 1)]
          .requestFocus();
    } else if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    widget.onChanged(_value);
  }

  void _disposeFields() {
    for (final controller in _digits) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
  }

  @override
  void dispose() {
    _disposeFields();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AutofillGroup(
      child: Row(
        children: List.generate(
          widget.length,
          (index) => Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: index == widget.length - 1 ? 0 : 8,
              ),
              child: TextField(
                controller: _digits[index],
                focusNode: _focusNodes[index],
                keyboardType: TextInputType.number,
                textInputAction: index == widget.length - 1
                    ? TextInputAction.done
                    : TextInputAction.next,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
                cursorColor: theme.colorScheme.primary,
                maxLength: widget.length,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                autofillHints: index == 0
                    ? const [AutofillHints.oneTimeCode]
                    : null,
                decoration: InputDecoration(
                  counterText: '',
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  semanticCounterText: AppLocalizations.of(
                    context,
                  ).digitLabel(index + 1, widget.length),
                ),
                onChanged: (value) => _onDigitChanged(index, value),
                onSubmitted: (_) => widget.onSubmitted?.call(_value),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
