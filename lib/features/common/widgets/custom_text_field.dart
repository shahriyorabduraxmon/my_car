import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_car/assets/colors/colors.dart';
import 'package:my_car/features/common/utils/space.dart';

class CustomTextField extends StatefulWidget {
  final String? label;
  final String hint;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final bool isDisabled;
  final Widget? suffix;
  final Widget? prefix;
  final double? height;
  final double? width;
  final double? contentPadding;
  final TextInputType? keyboardType;
  final int? maxLength;
  final bool? obscureText;
  final List<TextInputFormatter> formatters;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final Color? labelColor;
  final Color? fillColor;
  final int? maxLines;
  final InputBorder? border;

  const CustomTextField({
    super.key,
    this.label,
    this.labelColor,
    this.height,
    this.width,
    this.contentPadding,
    this.keyboardType,
    required this.hint,
    required this.controller,
    this.onChanged,
    this.fillColor,
    this.onEditingComplete,
    this.isDisabled = false,
    this.suffix,
    this.prefix,
    this.maxLines = 1,
    this.maxLength,
    this.obscureText,
    this.validator,
    this.autovalidateMode,
    this.border,
    this.formatters = const [],
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> with WidgetsBindingObserver {
  late ValueNotifier<bool> isFilled;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    isFilled = ValueNotifier(widget.controller.text.isNotEmpty);
    _focusNode = FocusNode();

    _focusNode.addListener(() {
      setState(() {});
    });

    widget.controller.addListener(() {
      if (widget.onChanged != null) {
        widget.onChanged!(widget.controller.text);
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    isFilled.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  double _keyboardInset = 0.0;

  @override
  void didChangeMetrics() {
    final bottomInset = WidgetsBinding.instance.window.viewInsets.bottom;
    if (_keyboardInset > 0.0 && bottomInset == 0.0) {
      _focusNode.unfocus();
    }

    _keyboardInset = bottomInset;
  }

  @override
  Widget build(BuildContext context) {
    bool isDisabled = widget.isDisabled;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label ?? '',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: isDisabled
                  ? widget.labelColor ?? black
                  : widget.labelColor ?? black,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          verticalSpace(12),
        ],
        SizedBox(
          height: widget.height,
          width: widget.width,
          child: ValueListenableBuilder<bool>(
            valueListenable: isFilled,
            builder: (context, filled, child) {
              return TextFormField(
                readOnly: isDisabled,
                maxLines: widget.maxLines,
                maxLength: widget.maxLength,
                controller: widget.controller,
                obscureText: widget.obscureText ?? false,
                focusNode: _focusNode,
                onChanged: widget.onChanged,
                keyboardType: widget.keyboardType,
                onEditingComplete: widget.onEditingComplete,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).unfocus();
                },
                inputFormatters: widget.formatters,
                validator: widget.validator,
                autovalidateMode: widget.autovalidateMode,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: black,
                  fontSize: 16
                    ),
                decoration: InputDecoration(
                  suffixIcon: widget.suffix,
                  prefixIcon: widget.prefix,
                  hintText: widget.hint,
                  filled: true,
                  fillColor: widget.fillColor ?? gray,
                  counterText: '',
                  hintStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: black,
                        fontSize: 16
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: widget.contentPadding ?? 16,
                    horizontal: widget.contentPadding ?? 16,
                  ),
                  border: widget.border ?? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: filled ? Colors.transparent : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: widget.border ?? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: filled ? Colors.transparent : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: widget.border ?? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: widget.isDisabled
                          ? Colors.transparent
                          : Colors.transparent,
                      width: 1.5,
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
