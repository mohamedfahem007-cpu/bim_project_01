import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

typedef OnCategoryChanged = void Function(int? mainCatId, int? subCatId);

class BusinessCategorySelector extends StatefulWidget {
  final List<Map<String, dynamic>>
  categories; // [{id:1,name:'..', subcategories:[{id:..,name:..}]}]
  final int? initialMainId;
  final int? initialSubId;
  final OnCategoryChanged? onChanged;

  const BusinessCategorySelector({
    super.key,
    required this.categories,
    this.initialMainId,
    this.initialSubId,
    this.onChanged,
  });

  @override
  State<BusinessCategorySelector> createState() =>
      _BusinessCategorySelectorState();
}

class _BusinessCategorySelectorState extends State<BusinessCategorySelector> {
  int? _mainId;
  int? _subId;
  List<Map<String, dynamic>> _subList = [];

  @override
  void initState() {
    super.initState();
    _mainId = widget.initialMainId;
    _subId = widget.initialSubId;
    if (_mainId != null) _updateSubList(_mainId!);
  }

  void _updateSubList(int mainId) {
    final found = widget.categories.firstWhere(
      (c) => c['id'] == mainId,
      orElse: () => {},
    );
    setState(() {
      _subList =
          (found['subcategories'] as List<dynamic>?)
              ?.map((e) => Map<String, dynamic>.from(e))
              .toList() ??
          [];
      if (!_subList.any((s) => s['id'] == _subId)) _subId = null;
    });
    widget.onChanged?.call(_mainId, _subId);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Main category
        DropdownButtonFormField<int>(
          initialValue: _mainId,
          decoration: InputDecoration(labelText: 'main_category'.tr),
          items: widget.categories
              .map(
                (c) => DropdownMenuItem<int>(
                  value: c['id'] as int,
                  child: Text(c['name'].toString()),
                ),
              )
              .toList(),
          onChanged: (val) {
            _mainId = val;
            _updateSubList(val!);
          },
        ),

        const SizedBox(height: 12),

        // Sub category
        DropdownButtonFormField<int>(
          initialValue: _subId,
          decoration: InputDecoration(labelText: 'sub_category'.tr),
          items: _subList
              .map(
                (s) => DropdownMenuItem<int>(
                  value: s['id'] as int,
                  child: Text(s['name'].toString()),
                ),
              )
              .toList(),
          onChanged: (val) {
            setState(() {
              _subId = val;
            });
            widget.onChanged?.call(_mainId, _subId);
          },
        ),
      ],
    );
  }
}
