import 'package:flutter/material.dart';

class MyRadioButton extends StatelessWidget {
  ValueNotifier<String>? selected;
  final List<String> items;
  final ValueChanged<String?> onChange;
  final bool enable;
  final TextStyle? textStyle;

  MyRadioButton({
    super.key,
    required this.items,
    required this.onChange,
    this.enable = true,
    this.textStyle,
    this.selected,
  });

  @override
  Widget build(BuildContext context) {
    selected = selected ?? ValueNotifier('');
    return Column(
      children: [
        ...items.map((item) {
          return GestureDetector(
            onTap: () {
              selected?.value = item;
              onChange(item);
            },
            child: ValueListenableBuilder(
              valueListenable: selected ?? ValueNotifier(''),
              builder: (context, value, child) {
                return Container(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      selected?.value == item
                          ? Icon(Icons.circle)
                          : Icon(Icons.circle_outlined),
                      SizedBox(width: 4),
                      Text(item),
                    ],
                  ),
                );
              },
            ),
          );
        }),
      ],
    );
  }
}

class MyDropDownWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final List<String> items;
  final String? initialSelection;
  final ValueChanged<String?> onChange;
  final bool enable;
  final TextStyle? textStyle;

  MyDropDownWidget({
    super.key,
    required this.items,
    required this.onChange,
    this.initialSelection,
    this.controller,
    this.hintText,
    this.enable = true,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    controller?.text = initialSelection ?? '';
    List<DropdownMenuEntry<String>> dropDownMenuItem = items
        .map(
          (item) => DropdownMenuEntry<String>(
            value: item,
            label: item,
            style: ButtonStyle(
              padding: WidgetStatePropertyAll<EdgeInsets>(
                EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              ),
              textStyle: WidgetStatePropertyAll<TextStyle>(
                textStyle ?? TextStyle(),
              ),
              visualDensity: VisualDensity(
                vertical: VisualDensity.minimumDensity,
              ),
              backgroundColor: WidgetStatePropertyAll<Color>(
                Color.fromARGB(255, 255, 245, 245),
              ),
            ),
          ),
        )
        .toList();
    return DropdownMenu<String>(
      initialSelection: initialSelection,
      expandedInsets: EdgeInsets.zero,
      controller: controller ?? TextEditingController()
        ..text = initialSelection ?? '',
      menuHeight: 500,
      dropdownMenuEntries: dropDownMenuItem,
      trailingIcon: Icon(Icons.keyboard_arrow_down),
      selectedTrailingIcon: Icon(Icons.keyboard_arrow_up),
      enabled: enable,
      onSelected: onChange,
      hintText: hintText ?? '선택',
      alignmentOffset: Offset(0, 10),
      menuStyle: MenuStyle(
        shape: WidgetStatePropertyAll<OutlinedBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Color.fromARGB(255, 139, 201, 255)),
          ),
        ),
        backgroundColor: WidgetStatePropertyAll<Color>(
          Color.fromARGB(255, 255, 245, 245),
        ),
        padding: WidgetStatePropertyAll<EdgeInsets>(EdgeInsets.zero),
        elevation: WidgetStatePropertyAll(1),
      ),
      textStyle: textStyle,
      //  = enable
      //     ? Color.fromARGB(255, 0, 0, 0)
      //     : Color.fromARGB(255, 228, 105, 105),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        filled: true,
        fillColor: enable
            ? Color.fromARGB(255, 255, 245, 245)
            : Color.fromARGB(255, 178, 153, 153),
        constraints: BoxConstraints(minHeight: 48, maxHeight: 48),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Color.fromARGB(255, 3, 10, 17)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Color.fromARGB(255, 47, 158, 255)),
        ),
      ),
    );
  }
}
