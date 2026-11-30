import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_consumer_detailsModel.dart' hide Data;
import 'package:fattura_book_new_15_aug/scr/data/model/get_customer_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_reports_model.dart' hide Data;
import 'package:fattura_book_new_15_aug/scr/data/repository/customer_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class CustomerController extends ChangeNotifier{
  bool isLoading=false;

  final myRepo=CustomerRepository();
  GetCustomerModel?getCustomer;
  GetConsumerDetailsModel?getConsumerDetails;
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

  Future<void>customerApi(BuildContext context,{String?userId})async{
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
      await myRepo.customerRepository({
        "id": userId,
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

  Future<void> getCustomerApi(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    try {
      getCustomer = await myRepo.getCustomerRepo(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getCustomerDetailsApi(BuildContext context, {String? customerId}) async {
    isLoading = true;
    notifyListeners();

    try {
      getConsumerDetails = await myRepo.getCustomerDetailsRepo(customerId: customerId, context);
      getReportApi(partyId: customerId,context);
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

  Future<void> deleteCustomerAPi(BuildContext context, {required String? customerId}) async {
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
      final bool isDeleted = await myRepo.deleteCustomerRepo(
        context,
        customerId: customerId,
      );

      if (isDeleted) {
        // Delete ke baad customer list refresh
        await getCustomerApi(context);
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
