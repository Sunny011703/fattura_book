class GetPaymentModel {
  bool? success;
  int? status;
  String? message;
  List<Data>? data;
  String? timestamp;

  GetPaymentModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetPaymentModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];

    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }

    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['success'] = success;
    data['status'] = status;
    data['message'] = message;

    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }

    data['timestamp'] = timestamp;

    return data;
  }
}

class Data {
  String? id;
  String? invoiceId;
  double? amount;
  String? method;
  dynamic reference;
  String? paidAt;
  dynamic notes;
  String? createdAt;
  String? updatedAt;
  String? invoiceNumber;
  String? invoiceType;
  String? partyKind;
  String? partyNameSnapshot;
  double? invoiceTotal;

  Data({
    this.id,
    this.invoiceId,
    this.amount,
    this.method,
    this.reference,
    this.paidAt,
    this.notes,
    this.createdAt,
    this.updatedAt,
    this.invoiceNumber,
    this.invoiceType,
    this.partyKind,
    this.partyNameSnapshot,
    this.invoiceTotal,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceId = json['invoice_id'];

    amount = json['amount'] != null
        ? double.tryParse(json['amount'].toString())
        : null;

    method = json['method'];
    reference = json['reference'];
    paidAt = json['paid_at'];
    notes = json['notes'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    invoiceNumber = json['invoice_number'];
    invoiceType = json['invoice_type'];
    partyKind = json['party_kind'];
    partyNameSnapshot = json['party_name_snapshot'];

    invoiceTotal = json['invoice_total'] != null
        ? double.tryParse(json['invoice_total'].toString())
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['invoice_id'] = invoiceId;
    data['amount'] = amount;
    data['method'] = method;
    data['reference'] = reference;
    data['paid_at'] = paidAt;
    data['notes'] = notes;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['invoice_number'] = invoiceNumber;
    data['invoice_type'] = invoiceType;
    data['party_kind'] = partyKind;
    data['party_name_snapshot'] = partyNameSnapshot;
    data['invoice_total'] = invoiceTotal;

    return data;
  }
}