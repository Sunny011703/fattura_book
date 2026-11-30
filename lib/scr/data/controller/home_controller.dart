import 'package:fattura_book_new_15_aug/scr/data/model/GetInvoiceDetailModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_home_report_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_recent_invoice_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/home_repository.dart';
import 'package:flutter/cupertino.dart';

class HomeController extends ChangeNotifier{

  bool isLoading=false;
  final myRepo=HomeRepository();
  GetHomeReportModel?getHomeReport;
  GetRecentInvoiceModel?getRecentInvoice;
  GetInvoiceDetailModel? getInvoiceDetail;

  Future<void> getHomeReportApi(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    try {
      getHomeReport = await myRepo.getHomeReportRepo(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getInvoicesAPi(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      getRecentInvoice = await myRepo.getInvoices(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  Future<GetInvoiceDetailModel?> getInvoiceDetailApi(BuildContext context, {required String invoiceId}) async {
    isLoading = true;
    notifyListeners();

    try {
      getInvoiceDetail = await myRepo.getInvoiceDetail(
        context,
        invoiceId: invoiceId,
      );

      return getInvoiceDetail;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}