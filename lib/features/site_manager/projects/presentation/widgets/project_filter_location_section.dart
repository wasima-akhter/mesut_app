import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/localization/context_extensions.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../models/filter_location_data.dart';
import '../services/location_api_service.dart';
import 'city_selection_dialog.dart';
import 'country_selection_dialog.dart';
import 'project_filter_controls.dart';

class FilterLocationSection extends StatefulWidget {
  final FilterCountry selectedCountry;
  final FilterCity? selectedCity;
  final ValueChanged<FilterCountry> onCountryChanged;
  final ValueChanged<FilterCity?> onCityChanged;

  const FilterLocationSection({
    super.key,
    required this.selectedCountry,
    required this.selectedCity,
    required this.onCountryChanged,
    required this.onCityChanged,
  });

  @override
  State<FilterLocationSection> createState() => _FilterLocationSectionState();
}

class _FilterLocationSectionState extends State<FilterLocationSection> {
  List<FilterCountry> _countries = FilterLocationCatalog.countries;
  List<FilterCity> _allCountryCities = [];
  bool _isLoadingCities = false;

  @override
  void initState() {
    super.initState();
    _allCountryCities = widget.selectedCountry.cities;
    _initApiData();
  }

  Future<void> _initApiData() async {
    LocationApiService.fetchAllCountries().then((countries) {
      if (mounted && countries.isNotEmpty) {
        setState(() => _countries = countries);
      }
    });
    _loadCitiesForCountry(widget.selectedCountry);
  }

  Future<void> _loadCitiesForCountry(FilterCountry country) async {
    if (!mounted) return;
    setState(() {
      _isLoadingCities = true;
      _allCountryCities = country.cities;
    });

    final cities = await LocationApiService.fetchAllCities(country);
    if (mounted) {
      setState(() {
        _isLoadingCities = false;
        if (cities.isNotEmpty) _allCountryCities = cities;
      });
    }
  }

  Future<void> _openCountryDialog(String langCode) async {
    final picked = await CountrySelectionDialog.show(
      context,
      countries: _countries,
      selectedCountry: widget.selectedCountry,
      langCode: langCode,
    );
    if (picked != null && picked.code != widget.selectedCountry.code) {
      widget.onCountryChanged(picked);
      _loadCitiesForCountry(picked);
      if (widget.selectedCity != null) {
        widget.onCityChanged(null);
      }
    }
  }

  Future<void> _openCityDialog(String langCode) async {
    final picked = await CitySelectionDialog.show(
      context,
      country: widget.selectedCountry,
      cities: _allCountryCities,
      selectedCity: widget.selectedCity,
      langCode: langCode,
      isLoading: _isLoadingCities,
    );
    widget.onCityChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final langCode = AppLanguageNotifier.activeLanguageCode.toLowerCase();
    final hasSelectedCity = widget.selectedCity != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FilterSectionTitle(title: context.loc.cityOrLocation),
            if (_isLoadingCities)
              SizedBox(
                width: 14.w,
                height: 14.w,
                child: const CircularProgressIndicator(strokeWidth: 2),
              ),
          ],
        ),
        SizedBox(height: 8.h),
        // 1. Country Dropdown Selector
        GestureDetector(
          onTap: () => _openCountryDialog(langCode),
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: 42.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F3F3),
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(color: const Color(0xFFE5E5E5)),
            ),
            child: Row(
              children: [
                Text(
                  widget.selectedCountry.flag,
                  style: TextStyle(fontSize: 18.sp),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    widget.selectedCountry.displayName(langCode),
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF151515),
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 22.sp,
                  color: const Color(0xFF666666),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8.h),
        // 2. City Dropdown Selector
        GestureDetector(
          onTap: () => _openCityDialog(langCode),
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: 42.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F3F3),
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(
                color: hasSelectedCity
                    ? const Color(0xFFC8102E).withValues(alpha: 0.4)
                    : const Color(0xFFE5E5E5),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 19.sp,
                  color: hasSelectedCity
                      ? const Color(0xFFC8102E)
                      : const Color(0xFF888888),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    hasSelectedCity
                        ? widget.selectedCity!.displayName(langCode)
                        : '${FilterCityTranslations.selectCityText(langCode)}...',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight:
                          hasSelectedCity ? FontWeight.w600 : FontWeight.w400,
                      color: hasSelectedCity
                          ? const Color(0xFF151515)
                          : const Color(0xFF888888),
                    ),
                  ),
                ),
                if (hasSelectedCity)
                  GestureDetector(
                    onTap: () => widget.onCityChanged(null),
                    child: Padding(
                      padding: EdgeInsets.all(4.w),
                      child: Icon(
                        Icons.close_rounded,
                        size: 18.sp,
                        color: const Color(0xFF888888),
                      ),
                    ),
                  )
                else
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 22.sp,
                    color: const Color(0xFF666666),
                  ),
              ],
            ),
          ),
        ),
        if (hasSelectedCity) ...[
          SizedBox(height: 8.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFEE2E2),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.radar_rounded,
                  size: 14.sp,
                  color: const Color(0xFFC8102E),
                ),
                SizedBox(width: 6.w),
                Text(
                  FilterCityTranslations.radiusText(25, langCode),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFFC8102E),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
