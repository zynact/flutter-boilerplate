import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';

class PhoneInputField extends StatelessWidget {
  const PhoneInputField({
    super.key,
    required this.controller,
    required this.countryCode,
    required this.onCountryCodePicked,
    this.showLabel = false,
    this.isDisabled = false,
    this.errorText,
    this.onChanged,
    this.maxLength,
  });

  final TextEditingController controller;
  final String countryCode;
  final ValueChanged<String> onCountryCodePicked;
  final bool showLabel;
  final bool isDisabled;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context).phoneNumber;
    return TextField(
      controller: controller,
      enabled: !isDisabled,
      onChanged: onChanged,
      keyboardType: TextInputType.phone,
      autofillHints: const [AutofillHints.telephoneNumberNational],
      maxLength: maxLength,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        labelText: showLabel ? label : null,
        hintText: label,
        errorText: errorText,
        counterText: '',
        prefixIcon: TextButton(
          onPressed: isDisabled
              ? null
              : () => showCountryPicker(
                  context: context,
                  showPhoneCode: true,
                  onSelect: (country) =>
                      onCountryCodePicked('+${country.phoneCode}'),
                ),
          child: Text('+${countryCode.replaceAll('+', '')}'),
        ),
      ),
    );
  }
}
