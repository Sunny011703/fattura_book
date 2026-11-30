class GetInvoiceDetailModel {
  bool? success;
  int? status;
  String? message;
  InvoiceDetailData? data;
  String? timestamp;

  GetInvoiceDetailModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetInvoiceDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];

    if (json['data'] is Map<String, dynamic>) {
      data = InvoiceDetailData.fromJson(json['data']);
    }

    timestamp = json['timestamp'];
  }
}

class InvoiceDetailData {
  Invoice? invoice;
  List<InvoiceItem>? items;
  List<InvoicePayment>? payments;

  InvoiceDetailData({
    this.invoice,
    this.items,
    this.payments,
  });

  InvoiceDetailData.fromJson(Map<String, dynamic> json) {
    if (json['invoice'] is Map<String, dynamic>) {
      invoice = Invoice.fromJson(json['invoice']);
    }

    if (json['items'] is List) {
      items = <InvoiceItem>[];

      for (final item in json['items']) {
        if (item is Map<String, dynamic>) {
          items!.add(InvoiceItem.fromJson(item));
        }
      }
    }

    if (json['payments'] is List) {
      payments = <InvoicePayment>[];

      for (final payment in json['payments']) {
        if (payment is Map<String, dynamic>) {
          payments!.add(InvoicePayment.fromJson(payment));
        }
      }
    }
  }
}

class Invoice {
  String? id;
  String? number;
  String? type;
  String? partyKind;
  String? partyId;
  String? partyNameSnapshot;
  String? date;
  String? dueDate;

  double? taxable;
  double? cgst;
  double? sgst;
  double? igst;
  double? total;
  double? paid;
  double? outstanding;

  String? status;
  String? notes;
  String? source;
  String? sourceRef;

  dynamic lastReminderSentAt;
  dynamic nextReminderDueAt;

  String? createdAt;
  String? updatedAt;

  Invoice.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    number = json['number']?.toString();
    type = json['type']?.toString();
    partyKind = json['party_kind']?.toString();
    partyId = json['party_id']?.toString();
    partyNameSnapshot = json['party_name_snapshot']?.toString();
    date = json['date']?.toString();
    dueDate = json['due_date']?.toString();

    taxable = (json['taxable'] as num?)?.toDouble();
    cgst = (json['cgst'] as num?)?.toDouble();
    sgst = (json['sgst'] as num?)?.toDouble();
    igst = (json['igst'] as num?)?.toDouble();
    total = (json['total'] as num?)?.toDouble();
    paid = (json['paid'] as num?)?.toDouble();
    outstanding = (json['outstanding'] as num?)?.toDouble();

    status = json['status']?.toString();
    notes = json['notes']?.toString();
    source = json['source']?.toString();
    sourceRef = json['source_ref']?.toString();

    lastReminderSentAt = json['last_reminder_sent_at'];
    nextReminderDueAt = json['next_reminder_due_at'];

    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }
}

class InvoiceItem {
  String? id;
  String? invoiceId;
  int? position;
  String? description;
  String? hsnCode;

  double? quantity;
  double? rate;
  double? amount;
  double? gstRate;

  InvoiceItem.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    invoiceId = json['invoice_id']?.toString();
    position = json['position'];
    description = json['description']?.toString();
    hsnCode = json['hsn_code']?.toString();

    quantity = (json['quantity'] as num?)?.toDouble();
    rate = (json['rate'] as num?)?.toDouble();
    amount = (json['amount'] as num?)?.toDouble();
    gstRate = (json['gst_rate'] as num?)?.toDouble();
  }
}

class InvoicePayment {
  String? id;
  String? invoiceId;
  double? amount;
  String? method;
  String? reference;
  String? paidAt;
  String? notes;

  InvoicePayment.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    invoiceId = json['invoice_id']?.toString();

    amount = (json['amount'] as num?)?.toDouble();

    method = json['method']?.toString();
    reference = json['reference']?.toString();
    paidAt = json['paid_at']?.toString();
    notes = json['notes']?.toString();
  }
}