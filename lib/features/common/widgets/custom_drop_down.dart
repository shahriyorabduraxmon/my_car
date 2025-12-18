import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:my_car/assets/colors/colors.dart';
import 'package:my_car/assets/constants/icons.dart';
import 'package:my_car/core/exceptions/for_context.dart';
import 'package:my_car/features/common/utils/space.dart';

class CustomDropDown<T> extends StatelessWidget {
  final ValueNotifier<T?> selectItemCtr;
  final List<T> items;
  final String Function(T) itemToString;
  final Function(T)? onSelect;
  final Offset? offset;
  final double? width;
  final double? height;
  final double? borderRadius;
  final String? hintText;
  final String? label;

  const CustomDropDown({
    super.key,
    required this.selectItemCtr,
    required this.items,
    required this.itemToString,
    this.onSelect,
    this.offset,
    this.width,
    this.height,
    this.borderRadius,
    this.hintText,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label ?? '',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: black,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          verticalSpace(12),
        ],
        SizedBox(
          height: height ?? 50,
          width: width ?? context.w - 24,
          child: ValueListenableBuilder<T?>(
            valueListenable: selectItemCtr,
            builder: (context, selectedValue, child) {
              return DropdownButtonHideUnderline(
                child: DropdownButton2<T>(
                  value: selectedValue,
                  items: items.map((item) => DropdownMenuItem<T>(
                    value: item,
                    child: Text(
                      itemToString(item),
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: black,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  )).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      selectItemCtr.value = value;
                      if(onSelect != null){
                        onSelect!(value);
                      }
                    }
                  },
                  hint: Text(
                    hintText ?? "Tanlang",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      color: black,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  dropdownStyleData: DropdownStyleData(
                    maxHeight: height ?? 200,
                    offset: offset ?? Offset.zero,
                    width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(borderRadius ?? 12),
                      color: gray,
                      border: Border.all(color: gray),
                    ),
                    scrollbarTheme: const ScrollbarThemeData(
                      thumbColor: WidgetStateColor.transparent,
                      mainAxisMargin: 4,
                      crossAxisMargin: 4,
                    ),
                  ),
                  buttonStyleData: ButtonStyleData(
                    height: height ?? 50,
                    width: width ?? context.w - 24,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(borderRadius ?? 12),
                        border: Border.all(color: gray),
                        color: gray
                    ),
                    padding: EdgeInsets.all(12),
                  ),
                  iconStyleData: IconStyleData(
                    icon: AppIcons.down.svg(
                      color: black,
                      height: 24,
                      width: 24,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
