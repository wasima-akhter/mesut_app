import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/localization/context_extensions.dart';
import '../models/filter_location_data.dart';

class CountrySelectionDialog extends StatefulWidget {
  final List<FilterCountry> countries;
  final FilterCountry selectedCountry;
  final String langCode;

  const CountrySelectionDialog({
    super.key,
    required this.countries,
    required this.selectedCountry,
    required this.langCode,
  });

  static Future<FilterCountry?> show(
    BuildContext context, {
    required List<FilterCountry> countries,
    required FilterCountry selectedCountry,
    required String langCode,
  }) {
    return showDialog<FilterCountry>(
      context: context,
      barrierDismissible: true,
      builder: (context) => CountrySelectionDialog(
        countries: countries,
        selectedCountry: selectedCountry,
        langCode: langCode,
      ),
    );
  }

  @override
  State<CountrySelectionDialog> createState() => _CountrySelectionDialogState();
}

class _CountrySelectionDialogState extends State<CountrySelectionDialog> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<FilterCountry> get _filteredCountries {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return widget.countries;
    return widget.countries.where((c) {
      if (c.name.toLowerCase().contains(query)) return true;
      if (c.nativeName.toLowerCase().contains(query)) return true;
      if (c.displayName(widget.langCode).toLowerCase().contains(query)) {
        return true;
      }
      return false;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final title = FilterCountryTranslations.selectCountryText(widget.langCode);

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
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF151515),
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
                    hintText: '${context.loc.searchCountry}...',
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
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _filteredCountries.length,
                  separatorBuilder: (_, _) =>
                      const Divider(height: 1, color: Color(0xFFF0F0F0)),
                  itemBuilder: (context, index) {
                    final country = _filteredCountries[index];
                    final isSelected =
                        country.code == widget.selectedCountry.code;
                    return InkWell(
                      onTap: () => Navigator.of(context).pop(country),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 11.h,
                          horizontal: 4.w,
                        ),
                        child: Row(
                          children: [
                            Text(
                              country.flag,
                              style: TextStyle(fontSize: 20.sp),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                country.displayName(widget.langCode),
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
                            if (isSelected)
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
