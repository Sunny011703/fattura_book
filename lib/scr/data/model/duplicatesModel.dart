class DuplicatesModel {
  bool? success;
  int? status;
  String? message;
  Data? data;
  String? timestamp;

  DuplicatesModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  DuplicatesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null
        ? Data.fromJson(json['data'])
        : null;
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'status': status,
      'message': message,
      'data': data?.toJson(),
      'timestamp': timestamp,
    };
  }
}

class Data {
  List<Exact>? exact;
  List<Similar>? similar;

  Data({
    this.exact,
    this.similar,
  });

  Data.fromJson(Map<String, dynamic> json) {
    if (json['exact'] != null) {
      exact = <Exact>[];
      for (var v in json['exact']) {
        exact!.add(Exact.fromJson(v));
      }
    }

    if (json['similar'] != null) {
      similar = <Similar>[];
      for (var v in json['similar']) {
        similar!.add(Similar.fromJson(v));
      }
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'exact': exact?.map((v) => v.toJson()).toList(),
      'similar': similar?.map((v) => v.toJson()).toList(),
    };
  }
}

class Exact {
  String? id;
  String? number;
  String? type;
  String? partyKind;
  String? partyId;
  String? partyNameSnapshot;
  String? date;
  String? dueDate;
  int? taxable;
  double? cgst;
  double? sgst;
  double? igst;
  double? total;
  double? paid;
  double? outstanding;
  String? status;
  String? notes;
  String? source;
  dynamic sourceRef;
  dynamic lastReminderSentAt;
  dynamic nextReminderDueAt;
  String? createdAt;
  String? updatedAt;

  Exact({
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

  Exact.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    number = json['number'];
    type = json['type'];
    partyKind = json['party_kind'];
    partyId = json['party_id'];
    partyNameSnapshot = json['party_name_snapshot'];
    date = json['date'];
    dueDate = json['due_date'];

    taxable = json['taxable'] is num
        ? (json['taxable'] as num).toInt()
        : int.tryParse(json['taxable']?.toString() ?? '');

    cgst = json['cgst'] is num
        ? (json['cgst'] as num).toDouble()
        : double.tryParse(json['cgst']?.toString() ?? '');

    sgst = json['sgst'] is num
        ? (json['sgst'] as num).toDouble()
        : double.tryParse(json['sgst']?.toString() ?? '');

    igst = json['igst'] is num
        ? (json['igst'] as num).toDouble()
        : double.tryParse(json['igst']?.toString() ?? '');

    total = json['total'] is num
        ? (json['total'] as num).toDouble()
        : double.tryParse(json['total']?.toString() ?? '');

    paid = json['paid'] is num
        ? (json['paid'] as num).toDouble()
        : double.tryParse(json['paid']?.toString() ?? '');

    outstanding = json['outstanding'] is num
        ? (json['outstanding'] as num).toDouble()
        : double.tryParse(json['outstanding']?.toString() ?? '');

    status = json['status'];
    notes = json['notes'];
    source = json['source'];

    sourceRef = json['source_ref'];
    lastReminderSentAt = json['last_reminder_sent_at'];
    nextReminderDueAt = json['next_reminder_due_at'];

    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'number': number,
      'type': type,
      'party_kind': partyKind,
      'party_id': partyId,
      'party_name_snapshot': partyNameSnapshot,
      'date': date,
      'due_date': dueDate,
      'taxable': taxable,
      'cgst': cgst,
      'sgst': sgst,
      'igst': igst,
      'total': total,
      'paid': paid,
      'outstanding': outstanding,
      'status': status,
      'notes': notes,
      'source': source,
      'source_ref': sourceRef,
      'last_reminder_sent_at': lastReminderSentAt,
      'next_reminder_due_at': nextReminderDueAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

class Similar {
  // API ke actual "similar" object ke fields yahan add karo.
  //
  // Example:
  // String? id;
  // String? number;
  // String? type;

  Similar();

  Similar.fromJson(Map<String, dynamic> json);

  Map<String, dynamic> toJson() {
    return {};
  }
}