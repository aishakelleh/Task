import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class DropdownChangeStatus extends StatelessWidget {
  final List<String> items;
  final void Function(String?) onChange;
  final String valueCurrent;

  const DropdownChangeStatus(
      {super.key,
      required this.onChange,
      required this.valueCurrent,
      required this.items});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: valueCurrent,
        isExpanded: true,
        icon: const Icon(Iconsax.arrow_down_1_copy),
        onChanged: onChange,
        items: items.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
      ),
    );
  }
}
