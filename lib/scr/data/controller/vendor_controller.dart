import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_reports_model.dart' hide Data;
import 'package:fattura_book_new_15_aug/scr/data/model/get_vendor_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/vendro_detail_model.dart' hide Data;
import 'package:fattura_book_new_15_aug/scr/data/repository/vendor_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class VendorController extends ChangeNotifier{
  bool isLoading=false;

  final myRepo=VendorRepository();

  GetVendorModel?getVendor;
  GetVendorDetailsModel?getVendorDetails;
  GetReportsModel?getReports;

  TextEditingController nameController=TextEditingController();
  TextEditingController gstinController=TextEditingController();
  TextEditingController contactController=TextEditingController();
  TextEditingController mobileController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController creditPeriodController=TextEditingController();
  final TextEditingController openingBalanceController =
      TextEditingController(text: '0');
  TextEditingController notesController=TextEditingController();

  String?selectState;
  bool rcmApplicable = false;

  void setRcmApplicable(bool value) {
    rcmApplicable = value;
    notifyListeners();
  }

  Future<void> getVendorApi(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    try {
      getVendor = await myRepo.getCustomerRepo(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getVendorDetailsApi(BuildContext context, {String? vendorsId}) async {
    isLoading = true;
    notifyListeners();

    try {
      getVendorDetails = await myRepo.getVendorDetailsRepo(vendorsId: vendorsId, context);
      getReportApi(partyId: vendorsId,context);
      context.read<HomeController>().getInvoicesAPi(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getReportApi(BuildContext context,{String?partyId}) async {
    isLoading = true;
    notifyListeners();

    try {
      getReports = await myRepo.getHomeReportRepo(partyId:partyId,context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void>vendorApi(BuildContext context,{String?vendorId})async{
    if(nameController.text.isEmpty){
      CustomToast.error(context: context, title: "Please enter the name");
      return;
    }
    if(gstinController.text.isEmpty){
      CustomToast.error(context: context, title: "Please enter the GSTIN No.");
      return;
    }
    if(selectState==null){
      CustomToast.error(context: context, title: "Please Select state");
      return;
    }
    if(contactController.text.isEmpty){
      CustomToast.error(context: context, title: "Please enter the person contact no.");
      return;
    }
    if(emailController.text.isEmpty){
      CustomToast.error(context: context, title: "Please enter the email Id");
      return;
    }
    if(creditPeriodController.text.isEmpty){
      CustomToast.error(context: context, title: "Please enter the credit Period");
      return;
    }
    if(notesController.text.isEmpty){
      CustomToast.error(context: context, title: "Please enter the Notes");
      return;
    }
    final openingBalanceText = openingBalanceController.text.trim();
    final openingBalance = openingBalanceText.isEmpty
        ? 0.0
        : double.tryParse(openingBalanceText);
    if (openingBalance == null || !openingBalance.isFinite) {
      CustomToast.error(
        context: context,
        title: "Please enter a valid opening balance",
      );
      return;
    }
    isLoading=true;
    notifyListeners();
    try{
      await myRepo.vendorRepository({
        "id": vendorId,
        "name": nameController.text.trim(),
        "gstin": gstinController.text.trim(),
        "state": selectState,
        "contact": contactController.text.trim(),
        "mobile": mobileController.text.trim(),
        "email": emailController.text.trim(),
        "creditPeriod":creditPeriodController.text.trim(),
        "openingBalance": openingBalance,
        "notes": notesController.text.trim(),
        "rcmApplicable": true
      }, context);
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }

  Future<void> deleteVendorAPi(BuildContext context, {required String? customerId}) async {
    if (customerId == null || customerId.trim().isEmpty) {
      CustomToast.error(
        context: context,
        title: "Customer ID is required",
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final bool isDeleted = await myRepo.deleteVendorRepo(
        context,
        customerId: customerId,
      );

      if (isDeleted) {
        await getVendorApi(context);
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void setCustomerData(Data data) {
    nameController.text = data.name ?? '';
    gstinController.text = data.gstin ?? '';
    contactController.text = data.contact ?? '';
    mobileController.text = data.mobile ?? '';
    emailController.text = data.email ?? '';
    creditPeriodController.text =
        data.creditPeriod?.toString() ?? '';
    openingBalanceController.text = data.openingBalance?.toString() ?? '0';
    notesController.text = data.notes ?? '';

    // RCM
    rcmApplicable = data.rcmApplicable ?? false;

    final apiState = data.state?.trim();

    if (apiState == null || apiState.isEmpty) {
      selectState = null;
    } else {
      selectState = indianStates.firstWhere(
            (state) =>
        state.toLowerCase() == apiState.toLowerCase() ||
            _getStateCode(state).toLowerCase() ==
                apiState.toLowerCase(),
        orElse: () => '',
      );

      if (selectState!.isEmpty) {
        selectState = null;
      }
    }

    notifyListeners();
  }
  String _getStateCode(String state) {
    const stateCodes = {
      'Andhra Pradesh': 'ap',
      'Arunachal Pradesh': 'ar',
      'Assam': 'as',
      'Bihar': 'br',
      'Chhattisgarh': 'cg',
      'Goa': 'ga',
      'Gujarat': 'gj',
      'Haryana': 'hr',
      'Himachal Pradesh': 'hp',
      'Jharkhand': 'jh',
      'Karnataka': 'ka',
      'Kerala': 'kl',
      'Madhya Pradesh': 'mp',
      'Maharashtra': 'mh',
      'Manipur': 'mn',
      'Meghalaya': 'ml',
      'Mizoram': 'mz',
      'Nagaland': 'nl',
      'Odisha': 'od',
      'Punjab': 'pb',
      'Rajasthan': 'rj',
      'Sikkim': 'sk',
      'Tamil Nadu': 'tn',
      'Telangana': 'ts',
      'Tripura': 'tr',
      'Uttar Pradesh': 'up',
      'Uttarakhand': 'uk',
      'West Bengal': 'wb',
    };

    return stateCodes[state] ?? '';
  }

  final List<String> indianStates = [
    "Andhra Pradesh",
    "Arunachal Pradesh",
    "Assam",
    "Bihar",
    "Chhattisgarh",
    "Goa",
    "Gujarat",
    "Haryana",
    "Himachal Pradesh",
    "Jharkhand",
    "Karnataka",
    "Kerala",
    "Madhya Pradesh",
    "Maharashtra",
    "Manipur",
    "Meghalaya",
    "Mizoram",
    "Nagaland",
    "Odisha",
    "Punjab",
    "Rajasthan",
    "Sikkim",
    "Tamil Nadu",
    "Telangana",
    "Tripura",
    "Uttar Pradesh",
    "Uttarakhand",
    "West Bengal",
  ];

}
