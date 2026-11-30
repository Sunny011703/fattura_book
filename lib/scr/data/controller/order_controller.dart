import 'package:fattura_book_new_15_aug/scr/data/model/GetSalesOrdersModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_dispath_orders_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/order_repository.dart';
import 'package:flutter/cupertino.dart';

class OrderController extends ChangeNotifier{
  bool isLoading=false;
  final myRepo=OrderRepository();
  GetSalesOrdersModel?getSalesOrders;
  GetDispathOrdersModel?getDispathOrders;

  Future<void> getSalesOrdertApi(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    try {
      getSalesOrders = await myRepo.getSalestRepo(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  Future<void> getdispathordertApi(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    try {
      getDispathOrders = await myRepo.getDispathOrderRepo(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

}