import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../utils/style_manager.dart';

class CustomDropdown extends StatefulWidget {
  final Map<int,String> items;
  final String label;
  final Function(int value) onSelected;
  final int? currentValue;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final bool readOnly;

  const CustomDropdown({required this.items,
    required this.label,
    required this.onSelected,
    this.currentValue,
    this.suffixIcon,
    this.prefixIcon,
    this.readOnly=false,
    super.key});

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  @override
  void initState() {
    super.initState();
    _currentValue = widget.currentValue;
  }

  int? _currentValue;

  @override
  Widget build(BuildContext context) {
    //_currentValue ??= widget.items.keys.first;
    if(widget.items.length>0)
    return  DropdownButtonFormField(
      dropdownColor: ColorsManager.white,
      isExpanded: true,
      padding: EdgeInsets.zero,
      isDense: false,
      value: _currentValue,
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _currentValue = value;
          });
          widget.onSelected(value);
        }
      },
      hint: Text(widget.label,style: StyleManager.mediumPoppinsStyle(context: context,
      color: ColorsManager.gray),),
      decoration: InputDecoration(

          filled: true,
          fillColor: ColorsManager.white,
          border: StyleManager.withoutBorderFields(),
          suffixIcon: Icon(widget.suffixIcon),
          prefixIcon :Icon(widget.prefixIcon,
            color: widget.readOnly ? ColorsManager.gray :ColorsManager.primary, ),
          enabledBorder: StyleManager.withoutBorderFields(),
          focusedBorder: StyleManager.withoutBorderFields(),
          isCollapsed: true),

      // style: CAStyles.boldTextStyle.merge(TextStyle(
      //     color: ColorManager.black,
      //     fontFamily: 'SST-Arabic',
      //     fontSize: 16)),
      items: widget.items.entries
          .map((e) =>
          DropdownMenuItem(
            value: e.key,
            child: Text(
              e.value,
              style: StyleManager.getLightStyle(
                  fontSize: 14, color: ColorsManager.black
              ),
            ),
          ))
          .toList(),
    );
    else
      return SizedBox();
  }
}
