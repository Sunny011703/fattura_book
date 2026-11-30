import 'package:fattura_book_new_15_aug/scr/core/constants/custom_toast.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/shared_preferences.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_payment_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/pay_ment_repository.dart';
import 'package:flutter/material.dart';

class PaymentController extends ChangeNotifier {
  bool isLoading=false;

  final myRepo=PayMentRepository();
  GetPaymentModel?getPayment;

  final TextEditingController paidDateController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  final TextEditingController referenceController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  String?selectMethod;


  Future<void> getPaymentAPi(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      getPayment = await myRepo.getPaymentRepo(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deletePaymetAPi(BuildContext context, {required String? customerId}) async {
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
      final bool isDeleted = await myRepo.deletePaymentRepo(
        context,
        customerId: customerId,
      );

      if (isDeleted) {
        await getPaymentAPi(context);
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createPaymentApi(BuildContext context, {String? invoiceId, String? paymentId}) async {
    if (amountController.text.isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please enter the amount.",
      );
      return;
    }

    if (selectMethod == null) {
      CustomToast.error(
        context: context,
        title: "Please Select method",
      );
      return;
    }

    if (paidDateController.text.isEmpty) {
      CustomToast.error(
        context: context,
        title: "Please select paid on date.",
      );
      return;
    }

    if (invoiceId == null || invoiceId.isEmpty) {
      CustomToast.error(
        context: context,
        title: "Invoice ID is required.",
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      await myRepo.paymentRepository(
        {
          "id": paymentId,
          "invoice_id": invoiceId,
          "amount": amountController.text.trim(),
          "method": selectMethod,
          "reference": referenceController.text.trim(),
          "paid_at": paidDateController.text.trim(),
          "notes": notesController.text.trim(),
        },
        context,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      controller.text =
      '${picked.year}-'
          '${picked.month.toString().padLeft(2, '0')}-'
          '${picked.day.toString().padLeft(2, '0')}';

      notifyListeners();
    }
  }

}