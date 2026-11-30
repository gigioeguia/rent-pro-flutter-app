import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';

export 'package:dropdown_button2/dropdown_button2.dart';
export 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncData, AsyncLoading, AsyncError, AsyncValue;

class CustomDropdown<T> extends StatefulWidget {
  const CustomDropdown({
    super.key,
    this.isExpanded = true,
    this.decoration,
    this.autovalidateMode,
    this.value,
    this.onChanged,
    required this.items,
    this.validator,
    this.showClearButton = true,
    this.dropdownStyleData,
    this.buttonStyleData,
    this.onMenuStateChange,
    this.customButton,
    this.selectedItemBuilder,
  });
  final bool isExpanded;
  final InputDecoration? decoration;
  final AutovalidateMode? autovalidateMode;
  final T? value;
  final List<CustomDropdownMenuItem<T>>? items;
  final void Function(T? value)? onChanged;
  final String? Function(T? value)? validator;
  final bool showClearButton;
  final DropdownStyleData? dropdownStyleData;
  final FormFieldButtonStyleData? buttonStyleData;
  final ValueChanged<bool>? onMenuStateChange;
  final Widget? customButton;
  final List<Widget> Function(BuildContext context)? selectedItemBuilder;

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  late final ValueNotifier<T?> _valueNotifier;

  @override
  void initState() {
    super.initState();
    _valueNotifier = ValueNotifier<T?>(widget.value);
  }

  @override
  void didUpdateWidget(covariant CustomDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _valueNotifier.value) {
      _valueNotifier.value = widget.value;
    }
  }

  @override
  void dispose() {
    _valueNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _theme = Theme.of(context);
    final _decoration = (widget.decoration ?? const InputDecoration()).copyWith(
      contentPadding: widget.decoration?.contentPadding ?? EdgeInsetsDirectional.only(start: 10, end: 8),
    );

    return DropdownButtonFormField2<T>(
      autovalidateMode: widget.autovalidateMode,
      hint: _buildHint(_theme, _decoration),
      isExpanded: widget.isExpanded,
      decoration: _decoration.copyWith(
        hintText: null,
        suffix: null,
        suffixIcon: null,
        enabled: widget.onChanged != null,
      ),
      buttonStyleData:
          widget.buttonStyleData ??
          const FormFieldButtonStyleData(
            width: double.maxFinite,
            height: kMinInteractiveDimension,
          ),
      dropdownStyleData: widget.dropdownStyleData ?? DropdownStyleData(maxHeight: 300),
      iconStyleData: IconStyleData(
        icon: _buildSuffixIcon(context),
        openMenuIcon: const Icon(Icons.keyboard_arrow_up_rounded),
      ),
      menuItemStyleData: MenuItemStyleData(
        padding: EdgeInsets.zero,
        selectedMenuItemBuilder: (context, child) {
          return ColoredBox(
            color: _theme.colorScheme.primary.withValues(alpha: 0.15),
            child: child,
          );
        },
      ),
      selectedItemBuilder:
          widget.selectedItemBuilder ??
          (context) {
            return [
              ...?widget.items?.map(
                (e) => Text.rich(
                  e.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ];
          },
      customButton: widget.customButton,
      valueListenable: _valueNotifier,
      items: widget.items?.cast<DropdownItem<T>>(),
      onChanged: (value) {
        _valueNotifier.value = value;
        widget.onChanged?.call(value);
      },
      onMenuStateChange: widget.onMenuStateChange,
      validator: widget.validator,
    );
  }

  Widget? _buildHint(ThemeData theme, InputDecoration baseDecor) {
    if (baseDecor.hintText == null) return null;
    return Text(
      baseDecor.hintText!,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.inputDecorationTheme.hintStyle?.copyWith(
        fontWeight: FontWeight.normal,
      ),
    );
  }

  Widget _buildSuffixIcon(BuildContext context) {
    if (widget.showClearButton && _valueNotifier.value != null) {
      return Tooltip(
        message: 'Clear',
        child: InkWell(
          onTap: () => widget.onChanged?.call(null),
          child: Icon(
            Icons.cancel,
            color: Colors.red.withValues(alpha: 0.75),
            size: 14,
          ),
        ),
      );
    }

    return const Icon(Icons.keyboard_arrow_down_rounded);
  }
}

class CustomDropdownMenuItem<T> extends DropdownItem<T> {
  CustomDropdownMenuItem({
    super.key,
    required this.label,
    this.padding,
    super.alignment,
    super.enabled,
    super.onTap,
    super.value,
    super.height = kMinInteractiveDimension,
  }) : _type = _CustomDropdownMenuItemType.item,
       super(child: Text.rich(label));

  final InlineSpan label;
  final EdgeInsetsDirectional? padding;
  final _CustomDropdownMenuItemType _type;

  CustomDropdownMenuItem._navigator({
    required this.label,
    this.padding,
    super.alignment,
    super.enabled,
    super.onTap,
    super.value,
    super.height = 38.0,
  }) : _type = _CustomDropdownMenuItemType.navigator,
       super(child: Text.rich(label));

  factory CustomDropdownMenuItem.navigator({
    required String label,
    required String navLabel,
    required void Function() onNavTap,
    EdgeInsetsDirectional? padding,
  }) {
    return CustomDropdownMenuItem._navigator(
      enabled: false,
      padding: padding,
      label: WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: Builder(
          builder: (context) {
            final _theme = Theme.of(context);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: _theme.colorScheme.secondary,
                    ),
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: navLabel,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        onNavTap.call();
                        Navigator.pop(context);
                      },
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _theme.textTheme.bodyMedium?.copyWith(
                    color: _theme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  const CustomDropdownMenuItem.custom({
    super.key,
    super.alignment,
    super.enabled,
    super.onTap,
    super.value,
    required super.child,
    this.padding,
    super.height = kMinInteractiveDimension,
  }) : _type = _CustomDropdownMenuItemType.custom,
       label = const WidgetSpan(child: SizedBox.shrink());

  @override
  Widget build(BuildContext context) {
    if (_type == _CustomDropdownMenuItemType.item) {
      return Padding(
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
        child: super.build(context),
      );
    }

    return Container(
      alignment: AlignmentDirectional.centerEnd,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(
              alpha: 0.15,
            ),
          ),
        ),
      ),
      child: super.build(context),
    );
  }
}

enum _CustomDropdownMenuItemType { item, navigator, custom }

class AsyncCustomDropdown<T, R> extends CustomDropdown<T> {
  const AsyncCustomDropdown({
    super.key,
    super.value,
    super.validator,
    super.decoration,
    super.autovalidateMode,
    super.isExpanded,
    required super.items,
    super.onChanged,
    required this.asyncData,
    super.showClearButton,
    this.onRefresh,
    super.dropdownStyleData,
    super.buttonStyleData,
    super.customButton,
    super.onMenuStateChange,
    super.selectedItemBuilder,
  });
  final AsyncValue<R> asyncData;
  final VoidCallback? onRefresh;

  @override
  State<CustomDropdown<T>> createState() => _AsyncCustomDropdownState<T, R>();
}

class _AsyncCustomDropdownState<T, R> extends State<CustomDropdown<T>> {
  AsyncCustomDropdown<T, R> get _w => widget as AsyncCustomDropdown<T, R>;

  @override
  Widget build(BuildContext context) {
    return _w.asyncData.when<Widget>(
      skipLoadingOnRefresh: false,
      skipLoadingOnReload: false,
      skipError: false,
      data: (_) => CustomDropdown<T>(
        key: _w.key,
        isExpanded: _w.isExpanded,
        decoration: _w.decoration,
        autovalidateMode: _w.autovalidateMode,
        value: _w.value,
        items: _w.items,
        onChanged: _w.onChanged,
        validator: _w.validator,
        showClearButton: _w.showClearButton,
        dropdownStyleData: _w.dropdownStyleData,
        buttonStyleData: _w.buttonStyleData,
        onMenuStateChange: _w.onMenuStateChange,
        customButton: _w.customButton,
        selectedItemBuilder: _w.selectedItemBuilder,
      ),
      error: (err, str) => CustomDropdown<T>(
        autovalidateMode: AutovalidateMode.always,
        decoration: _w.decoration?.copyWith(
          suffixIcon: IconButton(
            onPressed: _w.onRefresh,
            icon: const Icon(Icons.refresh),
          ),
        ),
        items: <CustomDropdownMenuItem<T>>[],
        isExpanded: _w.isExpanded,
        validator: (_) => err.toString(),
      ),
      loading: () => Skeletonizer(
        child: CustomDropdown<T>(
          autovalidateMode: AutovalidateMode.disabled,
          decoration: _w.decoration,
          items: <CustomDropdownMenuItem<T>>[],
          isExpanded: _w.isExpanded,
          validator: _w.validator,
        ),
      ),
    );
  }
}
