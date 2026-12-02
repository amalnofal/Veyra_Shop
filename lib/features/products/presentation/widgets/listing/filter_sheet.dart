import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/primary_button.dart';
import '../../../domain/entities/product_sort.dart';
import '../../cubit/product_list_cubit.dart';
import 'filter_section_label.dart';
import 'price_field.dart';
import 'sort_options.dart';

Future<void> showFilterSheet(BuildContext context) {
  final cubit = context.read<ProductListCubit>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => FilterSheet(cubit: cubit),
  );
}

class FilterSheet extends StatefulWidget {
  const FilterSheet({super.key, required this.cubit});

  final ProductListCubit cubit;

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late ProductSort _sort = widget.cubit.state.sort;
  late final _min = TextEditingController(
    text: _format(widget.cubit.state.minPrice),
  );
  late final _max = TextEditingController(
    text: _format(widget.cubit.state.maxPrice),
  );

  static String _format(double? value) {
    if (value == null) return '';
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toString();
  }

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  void _apply() {
    var min = double.tryParse(_min.text.trim());
    var max = double.tryParse(_max.text.trim());
    if (min != null && max != null && min > max) (min, max) = (max, min);

    final cubit = widget.cubit;
    Navigator.of(context).pop();
    cubit.setPriceRange(min: min, max: max);
    cubit.changeSort(_sort);
  }

  void _reset() {
    final cubit = widget.cubit;
    Navigator.of(context).pop();
    cubit.setPriceRange();
    cubit.changeSort(ProductSort.featured);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Sort & filter',
                      style: context.textStyles.title,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const FilterSectionLabel('Sort by'),
              SortOptions(
                selected: _sort,
                onChanged: (value) => setState(() => _sort = value),
              ),
              const SizedBox(height: 20),
              const FilterSectionLabel('Price range (USD)'),
              Row(
                children: [
                  Expanded(child: PriceField(controller: _min, hint: 'Min')),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('–'),
                  ),
                  Expanded(child: PriceField(controller: _max, hint: 'Max')),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reset,
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(label: 'Apply', onPressed: _apply),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
