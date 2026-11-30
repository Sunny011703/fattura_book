import 'package:fattura_book_new_15_aug/scr/data/model/getWhatAppMassageModel.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/what_app_massage_repository.dart';
import 'package:flutter/cupertino.dart';

class WhatAppMassage extends ChangeNotifier{
  bool isLoading=false;

  final myRepo=WhatAppMassageRepository();

  GetWhatAppMassageModel?getWhatAppMassage;


  Future<void> getWhatAppMassageApi(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    try {
      getWhatAppMassage = await myRepo.getWhatAppMassageRepo(context);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

}