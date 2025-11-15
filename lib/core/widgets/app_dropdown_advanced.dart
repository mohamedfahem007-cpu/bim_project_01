import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

class AppDropdownAdvanced<T> extends StatelessWidget {
  final String? label;
  final T? value;
  final List<T> items;
  final String Function(T) itemLabel;
  final ValueChanged<T?> onChanged;
  final String? hint;
  final String? errorText;
  final bool searchable;

  const AppDropdownAdvanced({
    super.key,
    this.label,
    required this.value,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.hint,
    this.errorText,
    this.searchable = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) Text(label!, style: theme.textTheme.bodySmall),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () => _openPicker(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: errorText != null
                    ? theme.colorScheme.error
                    : theme.colorScheme.outline.withOpacity(0.4),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value == null ? (hint ?? '') : itemLabel(value!),
                    style: value == null
                        ? theme.textTheme.bodyMedium!.copyWith(
                            color: theme.colorScheme.onSurface.withOpacity(0.6),
                          )
                        : theme.textTheme.bodyMedium,
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down_rounded,
                  color: theme.colorScheme.primary,
                ),
              ],
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 6),
          Text(
            errorText!,
            style: theme.textTheme.bodySmall!.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        ],
      ],
    );
  }

  void _openPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _DropdownModal<T>(
        items: items,
        itemLabel: itemLabel,
        initialValue: value,
        onSelected: onChanged,
        searchable: searchable,
      ),
    );
  }
}

class _DropdownModal<T> extends StatefulWidget {
  final List<T> items;
  final String Function(T) itemLabel;
  final T? initialValue;
  final ValueChanged<T?> onSelected;
  final bool searchable;

  const _DropdownModal({
    super.key,
    required this.items,
    required this.itemLabel,
    this.initialValue,
    required this.onSelected,
    this.searchable = true,
  });

  @override
  State<_DropdownModal<T>> createState() => _DropdownModalState<T>();
}

class _DropdownModalState<T> extends State<_DropdownModal<T>> {
  late List<T> _filtered;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _filtered = widget.items;
  }

  void _applySearch(String q) {
    setState(() {
      _query = q;
      _filtered = widget.items
          .where(
            (e) => widget.itemLabel(e).toLowerCase().contains(q.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.searchable)
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  onChanged: _applySearch,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'search'.tr, // ensure translations exist
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: _filtered.length,
                separatorBuilder: (_, __) => const Divider(height: 0),
                itemBuilder: (context, i) {
                  final item = _filtered[i];
                  final label = widget.itemLabel(item);
                  return ListTile(
                    title: Text(label),
                    onTap: () {
                      widget.onSelected(item);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
