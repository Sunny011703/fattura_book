class GetRecentInvoiceModel {
  bool? success;
  int? status;
  String? message;
  List<Data>? data;
  String? timestamp;

  GetRecentInvoiceModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetRecentInvoiceModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];

    if (json['data'] is List) {
      data = <Data>[];

      for (final item in json['data']) {
        if (item is Map<String, dynamic>) {
          data!.add(Data.fromJson(item));
        }
      }
    } else {
      data = <Data>[];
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

  Data({
    this.id,
    this.number,
    this.type,
    this.partyKind,
    this.partyId,
    this.partyNameSnapshot,
    this.date,
    this.dueDate,
    this.taxable,
    this.cgst,
    this.sgst,
    this.igst,
    this.total,
    this.paid,
    this.outstanding,
    this.status,
    this.notes,
    this.source,
    this.sourceRef,
    this.lastReminderSentAt,
    this.nextReminderDueAt,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['number'] = number;
    data['type'] = type;
    data['party_kind'] = partyKind;
    data['party_id'] = partyId;
    data['party_name_snapshot'] = partyNameSnapshot;
    data['date'] = date;
    data['due_date'] = dueDate;

    data['taxable'] = taxable;
    data['cgst'] = cgst;
    data['sgst'] = sgst;
    data['igst'] = igst;
    data['total'] = total;
    data['paid'] = paid;
    data['outstanding'] = outstanding;

    data['status'] = status;
    data['notes'] = notes;
    data['source'] = source;
    data['source_ref'] = sourceRef;

    data['last_reminder_sent_at'] = lastReminderSentAt;
    data['next_reminder_due_at'] = nextReminderDueAt;

    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    return data;
  }
}