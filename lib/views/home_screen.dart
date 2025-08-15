import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thoughtbox_currency_conversion/common_widgets/common_widgets.dart';
import 'package:thoughtbox_currency_conversion/controllers/currency_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _amountController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CurrencyProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            forceMaterialTransparency: false,
            title: Text(
              'Currency Converter',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'From Currency',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  CommonWidgets().dropdownCurrency(
                    provider.currencies,
                    provider.fromCurrency,
                    provider.setFromCurrency,
                    'Select From Currency',
                  ),
                  SizedBox(height: 10.h),
                  Center(child: const Icon(Icons.swap_vert_rounded, size: 24)),
                  SizedBox(height: 10.h),
                  Text(
                    'To Currency',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  CommonWidgets().dropdownCurrency(
                    provider.currencies,
                    provider.toCurrency,
                    provider.setToCurrency,
                    'Select To Currency',
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    'Amount',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  CommonWidgets().commonTextfield(
                    textController: _amountController,
                    keyboardtype: TextInputType.number,
                    hintText: 'Enter Amount',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter an amount';
                      }
                      if (double.tryParse(value) == null ||
                          double.parse(value) <= 0) {
                        return 'Enter a valid positive amount';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20.h),
                  CommonWidgets().commonButton(
                    buttonTitle: provider.isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Convert',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                    ontap: provider.isLoading
                        ? null
                        : () {
                            if (_formKey.currentState!.validate()) {
                              final amount = double.parse(
                                _amountController.text,
                              );
                              provider.convertCurrency(
                                provider.fromCurrency,
                                provider.toCurrency,
                                amount,
                              );
                            }
                          },
                  ),
                  if (provider.errorMessage != null)
                    Padding(
                      padding: EdgeInsets.only(top: 16.h),
                      child: Text(
                        provider.errorMessage!,
                        style: TextStyle(color: Colors.red, fontSize: 14.sp),
                      ),
                    ),
                  if (provider.convertedAmount != null)
                    Padding(
                      padding: EdgeInsets.only(top: 24.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Conversion Result',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            '${_amountController.text} ${provider.fromCurrency} = ${provider.convertedAmount!.toStringAsFixed(2)} ${provider.toCurrency}',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'Exchange Rate: 1 ${provider.fromCurrency} = ${provider.exchangeRate!.toStringAsFixed(4)} ${provider.toCurrency}',
                            style: TextStyle(fontSize: 14.sp),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
