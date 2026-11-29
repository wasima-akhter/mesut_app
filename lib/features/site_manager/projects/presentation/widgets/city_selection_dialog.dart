import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/localization/context_extensions.dart';
import '../models/filter_location_data.dart';
import '../services/location_api_service.dart';

class CitySelectionDialog extends StatefulWidget {
  final FilterCountry country;
  final List<FilterCity> cities;
  final FilterCity? selectedCity;
  final String langCode;
  final bool isLoading;

  const CitySelectionDialog({
    super.key,
    required this.country,
    required this.cities,
    required this.selectedCity,
    required this.langCode,
    this.isLoading = false,
  });

  static Future<FilterCity?> show(
    BuildContext context, {
    required FilterCountry country,
    required List<FilterCity> cities,
    required FilterCity? selectedCity,
    required String langCode,
    bool isLoading = false,
  }) {
    return showDialog<FilterCity?>(
      context: context,
      barrierDismissible: true,
      builder: (context) => CitySelectionDialog(
        country: country,
        cities: cities,
        selectedCity: selectedCity,
        langCode: langCode,
        isLoading: isLoading,
      ),
    );
  }

  @override
  State<CitySelectionDialog> createState() => _CitySelectionDialogState();
}

class _CitySelectionDialogState extends State<CitySelectionDialog> {
  final TextEditingController _searchController = TextEditingController();
  String? _resolvingCityName;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<FilterCity> get _filteredCities {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return widget.cities.take(40).toList();
    }
    return widget.cities
        .where((c) => c.matchesSearch(query, widget.langCode))
        .take(50)
        .toList();
  }

  Future<void> _handleCityTap(FilterCity city) async {
    final isSelected = widget.selectedCity?.name == city.name;
    if (isSelected) {
      Navigator.of(context).pop(null);
      return;
    }

    if (city.lat != 0.0 && city.lng != 0.0) {
      Navigator.of(context).pop(city);
      return;
    }

    setState(() => _resolvingCityName = city.name);
    final resolved = await LocationApiService.resolveCoordinates(
      city,
      widget.country.code,
    );
    if (mounted) {
      setState(() => _resolvingCityName = null);
      Navigator.of(context).pop(resolved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = FilterCityTranslations.selectCityText(widget.langCode);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 32.h),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.72,
          maxWidth: 420.w,
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '$title (${widget.country.flag} ${widget.country.displayName(widget.langCode)})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF151515),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Container(
                height: 38.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F3F3),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  style: TextStyle(fontSize: 15.sp),
                  decoration: InputDecoration(
                    hintText: '${context.loc.searchCity}...',
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF888888),
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      size: 19.sp,
                      color: const Color(0xFF888888),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              const Divider(height: 1, color: Color(0xFFEEEEEE)),
              if (widget.isLoading && widget.cities.isEmpty)
                Padding(
                  padding: EdgeInsets.all(24.h),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else if (_filteredCities.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.h),
                  child: Center(
                    child: Text(
                      FilterCityTranslations.noCitiesText(widget.langCode),
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF888888),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                )
              else
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _filteredCities.length,
                    separatorBuilder: (_, _) =>
                        const Divider(height: 1, color: Color(0xFFF0F0F0)),
                    itemBuilder: (context, index) {
                      final city = _filteredCities[index];
                      final isSelected = widget.selectedCity?.name == city.name;
                      final isResolving = _resolvingCityName == city.name;
                      return InkWell(
                        onTap: isResolving ? null : () => _handleCityTap(city),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 11.h,
                            horizontal: 4.w,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 18.sp,
                                color: isSelected
                                    ? const Color(0xFFC8102E)
                                    : const Color(0xFF888888),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Text(
                                  city.displayName(widget.langCode),
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w400,
                                    color: isSelected
                                        ? const Color(0xFFC8102E)
                                        : const Color(0xFF222222),
                                  ),
                                ),
                              ),
                              if (isResolving)
                                SizedBox(
                                  width: 14.w,
                                  height: 14.w,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              else if (isSelected)
                                Icon(
                                  Icons.check_rounded,
                                  size: 20.sp,
                                  color: const Color(0xFFC8102E),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
