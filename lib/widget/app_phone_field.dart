import 'package:flutter/material.dart';

class CountryPhone {
  final String name;
  final String dialCode;
  final String flagAsset;

  const CountryPhone({
    required this.name,
    required this.dialCode,
    required this.flagAsset,
  });
}

class AppPhoneField extends StatelessWidget {
  final String label;
  final String hintText;
  final Color? fontColor;
  final List<CountryPhone> countries;
  final CountryPhone? selectedCountry;
  final ValueChanged<CountryPhone?>? onCountryChanged;
  final TextEditingController? controller;
  final bool isRequired;

  const AppPhoneField({
    super.key,
    required this.label,
    required this.hintText,
    this.fontColor,
    required this.countries,
    required this.selectedCountry,
    required this.onCountryChanged,
    this.controller,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: fontColor ?? theme.primaryColor,
                ),
              ),
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: theme.textTheme.bodySmall?.copyWith(color: Colors.red),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            SizedBox(
              width: 120,
              child: DropdownButtonFormField<CountryPhone>(
                initialValue: selectedCountry,
                isExpanded: true,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: countries.map((country) {
                  return DropdownMenuItem<CountryPhone>(
                    value: country,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(country.flagAsset, width: 22, height: 22),
                        const SizedBox(width: 8),
                        Text(country.dialCode),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: onCountryChanged,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: hintText,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
