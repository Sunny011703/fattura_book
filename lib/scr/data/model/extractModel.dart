class extractModel {
  bool? success;
  int? status;
  String? message;
  Data? data;
  String? timestamp;

  extractModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  extractModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];

    data = json['data'] != null ? Data.fromJson(json['data']) : null;

    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['success'] = success;
    data['status'] = status;
    data['message'] = message;

    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }

    data['timestamp'] = timestamp;

    return data;
  }
}

class Data {
  Extracted? extracted;
  String? matchedPartyId;
  String? matchedPartyKind;

  Data({this.extracted, this.matchedPartyId, this.matchedPartyKind});

  Data.fromJson(Map<String, dynamic> json) {
    extracted = json['extracted'] != null
        ? Extracted.fromJson(json['extracted'])
        : null;

    matchedPartyId = json['matched_party_id']?.toString();
    matchedPartyKind = json['matched_party_kind']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    if (extracted != null) {
      data['extracted'] = extracted!.toJson();
    }

    data['matched_party_id'] = matchedPartyId;
    data['matched_party_kind'] = matchedPartyKind;

    return data;
  }
}

class Extracted {
  String? number;
  String? type;
  String? partyKind;
  String? partyName;
  String? partyGstin;
  String? date;
  String? dueDate;

  double? taxable;
  double? cgst;
  double? sgst;
  double? igst;
  double? total;

  String? notes;

  Extracted({
    this.number,
    this.type,
    this.partyKind,
    this.partyName,
    this.partyGstin,
    this.date,
    this.dueDate,
    this.taxable,
    this.cgst,
    this.sgst,
    this.igst,
    this.total,
    this.notes,
  });

  Extracted.fromJson(Map<String, dynamic> json) {
    number = json['number']?.toString();

    type = json['type']?.toString();

    partyKind = json['party_kind']?.toString();

    partyName = json['party_name']?.toString();

    partyGstin = json['party_gstin']?.toString();

    date = json['date']?.toString();

    dueDate = json['due_date']?.toString();

    // API int ya double dono bhej sakti hai.
    // num -> double conversion safely handle karega.
    taxable = (json['taxable'] as num?)?.toDouble();

    cgst = (json['cgst'] as num?)?.toDouble();

    sgst = (json['sgst'] as num?)?.toDouble();

    igst = (json['igst'] as num?)?.toDouble();

    total = (json['total'] as num?)?.toDouble();

    notes = json['notes']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['number'] = number;
    data['type'] = type;
    data['party_kind'] = partyKind;
    data['party_name'] = partyName;
    data['party_gstin'] = partyGstin;
    data['date'] = date;
    data['due_date'] = dueDate;

    data['taxable'] = taxable;
    data['cgst'] = cgst;
    data['sgst'] = sgst;
    data['igst'] = igst;
    data['total'] = total;

    data['notes'] = notes;

    return data;
  }
}
