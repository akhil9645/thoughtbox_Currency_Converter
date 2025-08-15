import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonWidgets {
  TextFormField commonTextfield({
    TextEditingController? textController,
    String? hintText,
    TextInputType keyboardtype = TextInputType.text,
    Color bordercolor = Colors.grey,
    Color errorBorderColor = const Color(0xFFFF4D4F),
    String? Function(String?)? validator,
    Widget? prefixIcon,
    Function(String)? onchanged,
  }) {
    return TextFormField(
      keyboardType: keyboardtype,
      controller: textController,
      validator: validator,
      onChanged: onchanged,
      cursorColor: Colors.black,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        hintStyle: TextStyle(color: Colors.grey, fontSize: 12.sp),
        hintText: hintText,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10.0,
          horizontal: 20.0,
        ).r,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0).r,
          borderSide: BorderSide(color: bordercolor, width: 1.0.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0).r,
          borderSide: BorderSide(color: bordercolor, width: 1.0.w),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0).r,
          borderSide: BorderSide(color: bordercolor, width: 1.0.w),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: errorBorderColor, width: 1.w),
        ),
      ),
      style: TextStyle(fontSize: 14.sp, color: Colors.black),
    );
  }

  GestureDetector commonButton({
    required Widget buttonTitle,
    Function()? ontap,
    Color colors = Colors.black,
  }) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: double.infinity,
        height: 43.sp,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10).r,
          color: colors,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [buttonTitle],
        ),
      ),
    );
  }

  Widget dropdownCurrency(
    List<String> values,
    String currentValue,
    Function(String) onChanged,
    String hintText,
  ) {
    final Map<String, String> currencyFlags = {
      'GBP': 'assets/flags/gbp.png',
      'AUD': 'assets/flags/aud.png',
      'INR': 'assets/flags/inr.png',
    };

    return Container(
      width: double.infinity,
      height: 48.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10).r,
        border: Border.all(color: const Color(0xFFE2E2E2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          isExpanded: true,
          hint: Text(
            hintText,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey),
          ),
          items: values
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Row(
                    children: [
                      if (currencyFlags.containsKey(item))
                        Image.asset(
                          currencyFlags[item]!,
                          width: 24.w,
                          height: 24.h,
                        ),
                      SizedBox(width: 8.w),
                      Text(item, style: TextStyle(fontSize: 14.sp)),
                    ],
                  ),
                ),
              )
              .toList(),
          value: currentValue.isEmpty ? null : currentValue,
          onChanged: (value) {
            if (value != null) onChanged(value);
          },
          buttonStyleData: ButtonStyleData(
            height: 48.h,
            padding: const EdgeInsets.only(right: 10),
          ),
          dropdownStyleData: DropdownStyleData(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            maxHeight: 275.h,
          ),
          menuItemStyleData: MenuItemStyleData(height: 48.h),
        ),
      ),
    );
  }
}
