class GetWhatAppMassageModel {
  bool? success;
  int? status;
  String? message;
  List<Data>? data;
  String? timestamp;

  GetWhatAppMassageModel(
      {this.success, this.status, this.message, this.data, this.timestamp});

  GetWhatAppMassageModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['timestamp'] = this.timestamp;
    return data;
  }
}

class Data {
  String? id;
  Null? providerMessageId;
  String? direction;
  String? fromNumber;
  String? fromName;
  String? body;
  Null? mediaMime;
  String? intent;
  String? status;
  Null? extracted;
  Null? detectedPartyKind;
  Null? detectedPartyId;
  Null? detectedConfidence;
  String? partyDraftId;
  String? createdInvoiceId;
  String? createdSalesOrderId;
  Null? error;
  String? receivedAt;
  String? createdAt;

  Data(
      {this.id,
        this.providerMessageId,
        this.direction,
        this.fromNumber,
        this.fromName,
        this.body,
        this.mediaMime,
        this.intent,
        this.status,
        this.extracted,
        this.detectedPartyKind,
        this.detectedPartyId,
        this.detectedConfidence,
        this.partyDraftId,
        this.createdInvoiceId,
        this.createdSalesOrderId,
        this.error,
        this.receivedAt,
        this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    providerMessageId = json['provider_message_id'];
    direction = json['direction'];
    fromNumber = json['from_number'];
    fromName = json['from_name'];
    body = json['body'];
    mediaMime = json['media_mime'];
    intent = json['intent'];
    status = json['status'];
    extracted = json['extracted'];
    detectedPartyKind = json['detected_party_kind'];
    detectedPartyId = json['detected_party_id'];
    detectedConfidence = json['detected_confidence'];
    partyDraftId = json['party_draft_id'];
    createdInvoiceId = json['created_invoice_id'];
    createdSalesOrderId = json['created_sales_order_id'];
    error = json['error'];
    receivedAt = json['received_at'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['provider_message_id'] = this.providerMessageId;
    data['direction'] = this.direction;
    data['from_number'] = this.fromNumber;
    data['from_name'] = this.fromName;
    data['body'] = this.body;
    data['media_mime'] = this.mediaMime;
    data['intent'] = this.intent;
    data['status'] = this.status;
    data['extracted'] = this.extracted;
    data['detected_party_kind'] = this.detectedPartyKind;
    data['detected_party_id'] = this.detectedPartyId;
    data['detected_confidence'] = this.detectedConfidence;
    data['party_draft_id'] = this.partyDraftId;
    data['created_invoice_id'] = this.createdInvoiceId;
    data['created_sales_order_id'] = this.createdSalesOrderId;
    data['error'] = this.error;
    data['received_at'] = this.receivedAt;
    data['created_at'] = this.createdAt;
    return data;
  }
}
