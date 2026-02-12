import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
import 'package:pn_fl_foody_user/global/utils/constants.dart';

abstract class DropDownItemModel {
  String get displayName;

  int get id;
}

class MainDropDownWidget<T extends DropDownItemModel> extends StatefulWidget {
  const MainDropDownWidget({
    super.key,
    required this.items,
    required this.text,
    required this.offsetY,
    required this.onChanged,
    required this.focusNode,
    this.selectedValue,
    this.expandedHeight,
    this.errorText,
    this.height,
  });

  final List<T> items;
  final String text;
  final ValueSetter<T?> onChanged;
  final T? selectedValue;
  final double? expandedHeight;
  final String? errorText;
  final double offsetY;
  final FocusNode focusNode;
  final double? height;

  @override
  State<MainDropDownWidget<T>> createState() => _MainDropDownWidgetState<T>();
}

class _MainDropDownWidgetState<T extends DropDownItemModel>
    extends State<MainDropDownWidget<T>> {
  late T? selectedValue = widget.selectedValue;

  @override
  Widget build(BuildContext context) {
    final errorText = widget.errorText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonHideUnderline(
          child: DropdownButton2<T>(
            iconStyleData: const IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down)
            ),
            focusNode: widget.focusNode,
            dropdownStyleData: DropdownStyleData(
              maxHeight: widget.expandedHeight,
              padding: AppConstants.padding0,
              width: 250,
              offset: Offset(0, widget.offsetY),
            ),
            buttonStyleData: ButtonStyleData(
              height: widget.height,
              padding: AppConstants.paddingH8,
              decoration: BoxDecoration(
                border: Border.all(
                  color: errorText == null
                      ? AppColors.grey.withOpacity(0.5)
                      : AppColors.red,
                ),
                borderRadius: AppConstants.borderRadius5,
              ),
            ),
            isExpanded: true,
            value: selectedValue,
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1.19,
              overflow: TextOverflow.ellipsis,
            ),
            hint: Padding(
              padding: AppConstants.paddingH8,
              child: Text(
                widget.text,
                style: TextStyle(
                  color: errorText == null ? AppColors.grey : AppColors.red,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.19,
                ),
              ),
            ),
            items: widget.items
                .map(
                  (T item) => DropdownMenuItem<T>(
                    value: item,
                    child: Text(
                      item.displayName,
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) {
              setState(() {
                selectedValue = value;
              });
              widget.onChanged(value);
            },
          ),
        ),
        if (errorText != null) const SizedBox(height: 8),
        if (errorText != null)
          Padding(
            padding: AppConstants.paddingH8,
            child: Text(
              errorText,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.red,
              ),
            ),
          )
      ],
    );
  }
}
