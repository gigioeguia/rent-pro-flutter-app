import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:material_ui/material_ui.dart';

import '../../../i18n/strings.g.dart';

class AcnooDateFilterDropdown extends StatefulWidget {
  const AcnooDateFilterDropdown({
    super.key,
    this.items,
    this.value,
    this.replaceDefault = false,
    this.showCustom = true,
    this.onChanged,
    this.decoration,
  }) : isFormField = false,
       inputDecoration = null;

  const AcnooDateFilterDropdown.formField({
    super.key,
    this.items,
    this.value,
    this.replaceDefault = false,
    this.showCustom = true,
    this.onChanged,
    this.inputDecoration,
  }) : isFormField = true,
       decoration = null;

  final DateFilterDropdownItem? value;
  final List<DateFilterDropdownItem>? items;
  final void Function(DateFilterDropdownItem value)? onChanged;
  final bool replaceDefault;
  final bool showCustom;
  final DropdownDateFilterDecoration? decoration;
  final bool isFormField;
  final InputDecoration? inputDecoration;

  @override
  State<AcnooDateFilterDropdown> createState() => AcnooDateFilterDropdownState();

  static final _now = DateTime.now();

  // Dynamic getters for default dropdown items
  static DateFilterDropdownItem get daily {
    return _createDefaultItem(
      startDate: _now,
      endDate: _now,
      label: t.enums.dropdownDateFilter.daily,
      key: 'daily',
    );
  }

  static DateFilterDropdownItem get weekly {
    return _createDefaultItem(
      startDate: _now.subtract(const Duration(days: 6)),
      endDate: _now,
      label: t.enums.dropdownDateFilter.weekly,
      key: 'weekly',
    );
  }

  static DateFilterDropdownItem get monthly {
    return _createDefaultItem(
      startDate: DateTime(_now.year, _now.month, 1),
      endDate: _now,
      label: t.enums.dropdownDateFilter.monthly,
      key: 'monthly',
    );
  }

  static DateFilterDropdownItem get yearly {
    return _createDefaultItem(
      startDate: DateTime(_now.year, DateTime.january, 1),
      endDate: _now,
      label: t.enums.dropdownDateFilter.yearly,
      key: 'yearly',
    );
  }

  static List<DateFilterDropdownItem> get defaultDropdownItems {
    return [
      daily,
      weekly,
      monthly,
      yearly,
    ];
  }

  static DateFilterDropdownItem _createDefaultItem({
    required DateTime startDate,
    required DateTime endDate,
    required String label,
    required String key,
  }) {
    return DateFilterDropdownItem(
      fromDate: startDate,
      toDate: endDate,
      label: label,
      key: key,
    );
  }

  static DropdownDateFilterDecoration defaultDecoration(BuildContext context) {
    final _theme = Theme.of(context);
    return DropdownDateFilterDecoration(
      border: Border.all(color: Colors.white),
      borderRadius: BorderRadius.circular(4),
      selectedLabelStyle: _theme.textTheme.bodyMedium?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      foregroundColor: Colors.white,
      itemLabelStyle: _theme.textTheme.bodyMedium,
    );
  }

  static void setCustomDateRange({
    required GlobalKey<AcnooDateFilterDropdownState> key,
    required DateTimeRange dateRange,
  }) {
    final state = key.currentState;
    if (state == null) {
      throw Exception('AcnooDateFilterDropdown state is not available.');
    }
    state._setCustomDateRange(dateRange);
  }
}

class AcnooDateFilterDropdownState extends State<AcnooDateFilterDropdown> {
  late DateFilterDropdownItem _selectedValue;
  late List<DateFilterDropdownItem> _dropdownItems;
  late final ValueNotifier<DateFilterDropdownItem?> _selectedValueNotifier;

  @override
  void initState() {
    super.initState();
    _selectedValueNotifier = ValueNotifier<DateFilterDropdownItem?>(null);
    _updateDropdownItems();
  }

  @override
  void dispose() {
    _selectedValueNotifier.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(AcnooDateFilterDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value ||
        oldWidget.items != widget.items ||
        oldWidget.replaceDefault != widget.replaceDefault ||
        oldWidget.showCustom != widget.showCustom) {
      _updateDropdownItems();
    }
  }

  void _updateDropdownItems() {
    final newItems = [
      if (!widget.replaceDefault) ...AcnooDateFilterDropdown.defaultDropdownItems,
      ...?widget.items,
      if (widget.showCustom)
        DateFilterDropdownItem.custom(
          fromDate: DateTime.now().subtract(const Duration(days: 6)),
          toDate: DateTime.now(),
          // label: 'Custom',
          label: t.enums.dropdownDateFilter.custom,
        ),
    ];

    final newValue =
        widget.value ??
        newItems.firstWhere(
          (item) => !item._isCustom,
          orElse: () => newItems.first,
        );

    setState(() {
      _dropdownItems = newItems;
      _selectedValue = newValue;
    });
    _selectedValueNotifier.value = newValue;
  }

  @override
  Widget build(BuildContext context) {
    final _items = _dropdownItems.map((range) {
      return DropdownItem<DateFilterDropdownItem>(
        value: range,
        onTap: range._isCustom ? () async => await _handleCustomSelection(range) : null,
        child: Text(range.label),
      );
    }).toList();

    final _theme = Theme.of(context);
    final _buttonDecoration = widget.decoration ?? AcnooDateFilterDropdown.defaultDecoration(context);

    if (widget.isFormField) {
      return DropdownButtonFormField2<DateFilterDropdownItem>(
        decoration: widget.inputDecoration as dynamic,
        buttonStyleData: const FormFieldButtonStyleData(
          width: double.maxFinite,
          height: kMinInteractiveDimension,
        ),
        iconStyleData: IconStyleData(
          icon: const Icon(Icons.expand_more),
          iconSize: 16,
        ),
        valueListenable: _selectedValueNotifier,
        dropdownStyleData: DropdownStyleData(maxHeight: 300),
        items: _items,
        onChanged: _handleOnChanged,
      );
    }

    return DropdownButton2<DateFilterDropdownItem>(
      underline: const SizedBox.shrink(),
      alignment: Alignment.centerLeft,
      style: _buttonDecoration.itemLabelStyle,
      buttonStyleData: ButtonStyleData(
        decoration: _buttonDecoration,
        padding: _buttonDecoration.buttonPadding,
        width: _buttonDecoration.buttonWidth,
        height: _buttonDecoration.buttonHeight,
      ),
      iconStyleData: IconStyleData(
        icon: const Icon(Icons.expand_more),
        iconEnabledColor: _buttonDecoration.foregroundColor,
        iconSize: 16,
      ),
      valueListenable: _selectedValueNotifier,
      selectedItemBuilder: (context) {
        return [
          ..._dropdownItems.map(
            (range) {
              return Center(
                child: Text(
                  range.label,
                  style: _buttonDecoration.selectedLabelStyle,
                ),
              );
            },
          ),
        ];
      },
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          color: _buttonDecoration.color ?? _theme.colorScheme.surface,
        ),
        width: _buttonDecoration.menuWidth,
        maxHeight: _buttonDecoration.menuMaxHeight,
      ),
      items: _items,
      onChanged: _handleOnChanged,
    );
  }

  void _handleOnChanged(DateFilterDropdownItem? value) {
    if (value == null || value._isCustom) return;
    _updateSelection(value);
  }

  Future<void> _handleCustomSelection(DateFilterDropdownItem customItem) async {
    final previousValue = _selectedValue;
    final dateRange = await showDateRangePicker(
      context: context,
      initialDateRange: DateTimeRange(
        start: customItem.fromDate,
        end: customItem.toDate,
      ),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        final _theme = Theme.of(context);
        return DatePickerTheme(
          data: DatePickerThemeData(
            rangePickerBackgroundColor: _theme.colorScheme.onPrimary,
            rangeSelectionBackgroundColor: _theme.colorScheme.primary.withValues(alpha: 0.25),
          ),
          child: child!,
        );
      },
    );

    if (dateRange != null) {
      final newItem = DateFilterDropdownItem.custom(
        fromDate: dateRange.start,
        toDate: dateRange.end,
        label: t.enums.dropdownDateFilter.custom,
        // label: 'Custom',
      );

      setState(() {
        _dropdownItems = _dropdownItems.map((item) {
          return item._isCustom ? newItem : item;
        }).toList();
        _selectedValue = newItem;
      });
      _selectedValueNotifier.value = newItem;

      widget.onChanged?.call(newItem);
    } else {
      _updateSelection(previousValue);
    }
  }

  void _updateSelection(DateFilterDropdownItem value) {
    setState(() => _selectedValue = value);
    _selectedValueNotifier.value = value;
    widget.onChanged?.call(value);
  }

  void _setCustomDateRange(DateTimeRange customRange) {
    final newItem = DateFilterDropdownItem.custom(
      fromDate: customRange.start,
      toDate: customRange.end,
      label: t.enums.dropdownDateFilter.custom,
      // label: 'Custom',
    );

    setState(() {
      _dropdownItems = _dropdownItems.map((item) {
        return item._isCustom ? newItem : item;
      }).toList();
      _selectedValue = newItem;
    });
    _selectedValueNotifier.value = newItem;

    widget.onChanged?.call(newItem);
  }
}

class DateFilterDropdownItem {
  final DateTime fromDate;
  final DateTime toDate;
  final String label;
  final bool _isCustom;
  final String key;

  DateFilterDropdownItem({
    required this.fromDate,
    required this.toDate,
    required this.label,
    required this.key,
  }) : _isCustom = false;

  factory DateFilterDropdownItem.custom({
    required DateTime fromDate,
    required DateTime toDate,
    required String label,
  }) {
    return DateFilterDropdownItem._(
      fromDate: fromDate,
      toDate: toDate,
      label: label,
      isCustom: true,
      key: 'custom',
    );
  }

  const DateFilterDropdownItem._({
    required this.fromDate,
    required this.toDate,
    required this.label,
    required this._isCustom,
    required this.key,
  });

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;

    return other is DateFilterDropdownItem && other.key == key && other._isCustom == _isCustom;
  }

  @override
  int get hashCode {
    return Object.hash(key, _isCustom);
  }

  @override
  String toString() {
    return 'DateFilterDropdownItem(startDate: $fromDate, endDate: $toDate, label: $label, _isCustom:$_isCustom)';
  }
}

class DropdownDateFilterDecoration extends BoxDecoration {
  const DropdownDateFilterDecoration({
    super.backgroundBlendMode,
    super.border,
    super.borderRadius,
    super.color,
    super.boxShadow,
    super.gradient,
    super.image,
    super.shape,
    this.buttonWidth,
    this.buttonHeight,
    this.menuWidth,
    this.menuMaxHeight,
    this.buttonPadding = const EdgeInsetsDirectional.only(end: 10),
    this.foregroundColor,
    this.selectedLabelStyle,
    this.itemLabelStyle,
  });
  final double? buttonWidth;
  final double? buttonHeight;
  final double? menuWidth;
  final double? menuMaxHeight;
  final EdgeInsetsGeometry? buttonPadding;
  final Color? foregroundColor;
  final TextStyle? selectedLabelStyle;
  final TextStyle? itemLabelStyle;

  @override
  DropdownDateFilterDecoration copyWith({
    Color? color,
    DecorationImage? image,
    BoxBorder? border,
    BorderRadiusGeometry? borderRadius,
    List<BoxShadow>? boxShadow,
    Gradient? gradient,
    BlendMode? backgroundBlendMode,
    BoxShape? shape,
    double? buttonWidth,
    double? buttonHeight,
    double? menuWidth,
    double? menuMaxHeight,
    EdgeInsetsGeometry? buttonPadding,
    Color? foregroundColor,
    TextStyle? selectedLabelStyle,
    TextStyle? itemLabelStyle,
  }) {
    return DropdownDateFilterDecoration(
      color: color ?? this.color,
      image: image ?? this.image,
      border: border ?? this.border,
      borderRadius: borderRadius ?? this.borderRadius,
      boxShadow: boxShadow ?? this.boxShadow,
      gradient: gradient ?? this.gradient,
      backgroundBlendMode: backgroundBlendMode ?? this.backgroundBlendMode,
      shape: shape ?? this.shape,
      buttonWidth: buttonWidth ?? this.buttonWidth,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      buttonPadding: buttonPadding ?? this.buttonPadding,
      menuWidth: menuWidth ?? this.menuWidth,
      menuMaxHeight: menuWidth ?? this.menuMaxHeight,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      itemLabelStyle: itemLabelStyle ?? this.itemLabelStyle,
      selectedLabelStyle: selectedLabelStyle ?? this.selectedLabelStyle,
    );
  }
}
