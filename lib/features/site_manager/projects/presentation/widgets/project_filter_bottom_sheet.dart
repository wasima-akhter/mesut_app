import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/localization/context_extensions.dart';
import '../../../../../core/widgets/buttons/buttons.dart';
import '../../../../shared/mobile_dashboard/presentation/utils/mobile_phase_localizer.dart';
import '../models/filter_location_data.dart';
import 'project_filter_controls.dart';
import 'project_filter_location_section.dart';

class ProjectFilterBottomSheet extends StatefulWidget {
  const ProjectFilterBottomSheet({
    super.key,
    required this.onApply,
    this.initialPhases = const [],
    this.initialCities = const [],
    this.initialPriority = 'All',
    this.initialCustomerCategory = 'All',
    this.initialSortBy = 'Newest',
    this.initialCountry,
    this.initialCity,
    this.initialLat,
    this.initialLng,
  });

  final void Function({
    required List<String> phases,
    required List<String> cities,
    required String priority,
    required String customerCategory,
    required String sortBy,
    String? country,
    String? city,
    double? lat,
    double? lng,
    double? radiusKm,
  }) onApply;

  final List<String> initialPhases;
  final List<String> initialCities;
  final String initialPriority;
  final String initialCustomerCategory;
  final String initialSortBy;
  final String? initialCountry;
  final String? initialCity;
  final double? initialLat;
  final double? initialLng;

  @override
  State<ProjectFilterBottomSheet> createState() =>
      _ProjectFilterBottomSheetState();
}

class _ProjectFilterBottomSheetState extends State<ProjectFilterBottomSheet> {
  static const List<String> _phases = [
    'Erection',
    'Dismantling',
    'Standing Scaffolds',
    'Completed',
  ];

  static const _sortOptions = [
    ('Newest', 'newest'),
    ('Next inspection date', 'nextInspectionDate'),
    ('Project name (a-z)', 'projectNameAz'),
  ];

  late final List<String> _selectedPhases;
  late FilterCountry _selectedCountry;
  FilterCity? _selectedCity;
  late String _selectedPriority;
  late String _selectedCustomerCategory;
  late String _selectedSortBy;

  @override
  void initState() {
    super.initState();
    _selectedPhases = List<String>.from(widget.initialPhases);
    _selectedPriority = widget.initialPriority;
    _selectedCustomerCategory = widget.initialCustomerCategory;
    _selectedSortBy = widget.initialSortBy;

    final initialCountryName = widget.initialCountry?.toLowerCase();
    _selectedCountry = FilterLocationCatalog.countries.firstWhere(
      (c) =>
          c.name.toLowerCase() == initialCountryName ||
          c.code.toLowerCase() == initialCountryName ||
          c.localName.toLowerCase() == initialCountryName,
      orElse: () => FilterLocationCatalog.defaultCountry,
    );

    if (widget.initialLat != null && widget.initialLng != null) {
      _selectedCity = FilterCity(
        name: widget.initialCity ?? 'Selected Location',
        lat: widget.initialLat!,
        lng: widget.initialLng!,
      );
    } else if (widget.initialCity != null) {
      _selectedCity = FilterLocationCatalog.findCity(widget.initialCity);
    } else if (widget.initialCities.isNotEmpty) {
      _selectedCity = FilterLocationCatalog.findCity(widget.initialCities.first);
    }
  }

  void _resetAll() {
    setState(() {
      _selectedPhases.clear();
      _selectedCountry = FilterLocationCatalog.defaultCountry;
      _selectedCity = null;
      _selectedPriority = 'All';
      _selectedCustomerCategory = 'All';
      _selectedSortBy = 'Newest';
    });
  }

  void _applyFilters() {
    widget.onApply(
      phases: List<String>.from(_selectedPhases),
      cities: _selectedCity != null ? [_selectedCity!.name] : [],
      country: _selectedCountry.name,
      city: _selectedCity?.name,
      lat: _selectedCity?.lat,
      lng: _selectedCity?.lng,
      radiusKm: _selectedCity != null ? 25.0 : null,
      priority: _selectedPriority,
      customerCategory: _selectedCustomerCategory,
      sortBy: _selectedSortBy,
    );
    Navigator.pop(context);
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
      child: Row(
        children: [
          SizedBox(
            width: 85.w,
            child: GestureDetector(
              onTap: _resetAll,
              child: Text(
                context.loc.resetAll,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFC8102E),
                ),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                context.loc.filterProjects,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111111),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 65.w,
            child: Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(Icons.close, size: 20.sp, color: const Color(0xFF333333)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .92),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Container(
              width: 42.w,
              height: 4.h,
              margin: EdgeInsets.only(top: 9.h),
              decoration: BoxDecoration(
                color: const Color(0xFFD5D5D5),
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FilterSectionTitle(title: context.loc.phase),
                    SizedBox(height: 8.h),
                    ..._phases.map(
                      (p) => FilterCheckboxRow(
                        title: MobilePhaseLocalizer.phaseType(context, p),
                        isSelected: _selectedPhases.contains(p),
                        onTap: () => setState(() => _selectedPhases.contains(p)
                            ? _selectedPhases.remove(p)
                            : _selectedPhases.add(p)),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    FilterLocationSection(
                      selectedCountry: _selectedCountry,
                      selectedCity: _selectedCity,
                      onCountryChanged: (c) => setState(() => _selectedCountry = c),
                      onCityChanged: (city) => setState(() => _selectedCity = city),
                    ),
                    SizedBox(height: 12.h),
                    FilterSectionTitle(title: context.loc.priority),
                    SizedBox(height: 8.h),
                    FilterChipGroup(
                      selectedValue: _selectedPriority,
                      onSelected: (v) => setState(() => _selectedPriority = v),
                      options: [
                        (context.loc.all, 'All', null),
                        (context.loc.high, 'High', const Color(0xFFC8102E)),
                        (context.loc.medium, 'Medium', const Color(0xFFFF9800)),
                        (context.loc.low, 'Low', null),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    FilterSectionTitle(title: context.loc.customerCategory),
                    SizedBox(height: 8.h),
                    FilterChipGroup(
                      selectedValue: _selectedCustomerCategory,
                      onSelected: (v) => setState(() => _selectedCustomerCategory = v),
                      options: [
                        (context.loc.all, 'All', null),
                        (context.loc.commercial, 'Commercial', null),
                        (context.loc.private, 'Private', null),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    FilterSectionTitle(title: context.loc.sortBy),
                    SizedBox(height: 8.h),
                    ..._sortOptions.map(
                      (opt) => FilterRadioRow(
                        title: opt.$2 == 'newest'
                            ? context.loc.newest
                            : (opt.$2 == 'nextInspectionDate'
                                ? context.loc.nextInspectionDate
                                : context.loc.projectNameAz),
                        value: opt.$1,
                        selectedSortBy: _selectedSortBy,
                        onSelected: (v) => setState(() => _selectedSortBy = v),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    AppButton(
                      text: context.loc.applyFilters,
                      onPressed: _applyFilters,
                      borderRadius: 6.r,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
