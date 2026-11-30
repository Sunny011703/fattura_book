import 'package:fattura_book_new_15_aug/scr/data/model/get_template_model.dart';
import 'package:fattura_book_new_15_aug/scr/data/repository/email_template_repository.dart';
import 'package:flutter/material.dart';

class EmailTemplateViewModel extends ChangeNotifier {
  final EmailTemplateRepository myRepo = EmailTemplateRepository();

  final TextEditingController nameController = TextEditingController();

  final TextEditingController subjectController = TextEditingController();

  final TextEditingController bodyController = TextEditingController();

  bool isLoading = false;
  bool isDefault = false;
  List<TemplateData> emailTemplates = [];

  TemplateData? selectedTemplate;

  void setDefault(bool value) {
    isDefault = value;
    notifyListeners();
  }

  Future<bool> getEmailTemplates(BuildContext context) async {
    if (isLoading) {
      return false;
    }

    isLoading = true;
    notifyListeners();

    try {
      final GetTemplateModel? response = await myRepo.getEmailTemplates(
        context,
      );

      if (response == null) {
        return false;
      }

      // response.data = List<TemplateData>?
      emailTemplates = response.data ?? [];

      debugPrint("EMAIL TEMPLATES COUNT => ${emailTemplates.length}");

      return true;
    } catch (e, s) {
      debugPrint("========== EMAIL TEMPLATE GET VM ERROR ==========");

      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // INTERNAL GET
  // ==========================================================
  //
  // Ye method isliye hai kyunki create ke time isLoading
  // already true hota hai. Isliye getEmailTemplates()
  // directly call nahi karna.
  // ==========================================================

  Future<void> _loadTemplates(BuildContext context) async {
    try {
      final GetTemplateModel? response = await myRepo.getEmailTemplates(
        context,
      );

      if (response != null) {
        emailTemplates = response.data ?? [];

        debugPrint("EMAIL TEMPLATES COUNT => ${emailTemplates.length}");
      }
    } catch (e, s) {
      debugPrint("========== LOAD TEMPLATES ERROR ==========");

      debugPrint("ERROR => $e");
      debugPrintStack(stackTrace: s);
    }
  }

  // ==========================================================
  // CREATE EMAIL TEMPLATE
  // ==========================================================

  Future<bool> createEmailTemplate(BuildContext context) async {
    if (isLoading) {
      return false;
    }

    final String name = nameController.text.trim();

    final String subject = subjectController.text.trim();

    final String body = bodyController.text.trim();

    // ==========================================================
    // VALIDATION
    // ==========================================================

    if (name.isEmpty) {
      debugPrint("EMAIL TEMPLATE NAME EMPTY");
      return false;
    }

    if (subject.isEmpty) {
      debugPrint("EMAIL TEMPLATE SUBJECT EMPTY");
      return false;
    }

    if (body.isEmpty) {
      debugPrint("EMAIL TEMPLATE BODY EMPTY");
      return false;
    }

    isLoading = true;
    notifyListeners();

    try {
      // ========================================================
      // POST DATA
      // ========================================================

      final Map<String, dynamic> data = {
        "body": body,
        "is_default": isDefault,
        "name": name,
        "subject": subject,
      };

      debugPrint("========== EMAIL TEMPLATE CREATE ==========");

      debugPrint("DATA => $data");

      // ========================================================
      // POST API
      // ========================================================

      final response = await myRepo.createEmailTemplate(data, context);

      if (response == null) {
        debugPrint("EMAIL TEMPLATE CREATE FAILED");

        return false;
      }

      debugPrint("EMAIL TEMPLATE CREATE SUCCESS");

      // ========================================================
      // REFRESH GET LIST
      // ========================================================

      await _loadTemplates(context);

      // ========================================================
      // CLEAR FORM
      // ========================================================

      clearFields();

      return true;
    } catch (e, s) {
      debugPrint("========== EMAIL TEMPLATE CREATE VM ERROR ==========");

      debugPrint("ERROR => $e");
      debugPrint("ERROR TYPE => ${e.runtimeType}");
      debugPrintStack(stackTrace: s);

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // SELECT TEMPLATE
  // ==========================================================

  void selectTemplate(TemplateData template) {
    selectedTemplate = template;

    nameController.text = template.name ?? "";

    subjectController.text = template.subject ?? "";

    bodyController.text = template.body ?? "";

    isDefault = template.defaultValue ?? false;

    notifyListeners();
  }

  // ==========================================================
  // CLEAR FIELDS
  // ==========================================================

  void clearFields() {
    nameController.clear();
    subjectController.clear();
    bodyController.clear();

    isDefault = false;

    selectedTemplate = null;

    notifyListeners();
  }

  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    nameController.dispose();
    subjectController.dispose();
    bodyController.dispose();

    super.dispose();
  }
}
