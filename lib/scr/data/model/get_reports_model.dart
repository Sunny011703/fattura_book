class GetReportsModel {
  bool? success;
  int? status;
  String? message;
  Data? data;
  String? timestamp;

  GetReportsModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetReportsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;

    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }

    data['timestamp'] = this.timestamp;

    return data;
  }
}

class Data {
  Ledger? ledger;

  Data({this.ledger});

  Data.fromJson(Map<String, dynamic> json) {
    ledger = json['ledger'] != null
        ? Ledger.fromJson(json['ledger'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    if (this.ledger != null) {
      data['ledger'] = this.ledger!.toJson();
    }

    return data;
  }
}

class Ledger {
  String? partyId;
  String? partyName;
  List<Entries>? entries;

  // CHANGE: int? -> double?
  double? closingBalance;

  Ledger({
    this.partyId,
    this.partyName,
    this.entries,
    this.closingBalance,
  });

  Ledger.fromJson(Map<String, dynamic> json) {
    partyId = json['party_id'];
    partyName = json['party_name'];

    if (json['entries'] != null) {
      entries = <Entries>[];

      json['entries'].forEach((v) {
        entries!.add(Entries.fromJson(v));
      });
    }

    // CHANGE: safe double conversion
    closingBalance = (json['closing_balance'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['party_id'] = this.partyId;
    data['party_name'] = this.partyName;

    if (this.entries != null) {
      data['entries'] = this.entries!.map((v) => v.toJson()).toList();
    }

    data['closing_balance'] = this.closingBalance;

    return data;
  }
}

class Entries {
  String? kind;
  String? date;
  String? particulars;

  // CHANGE: int? -> double?
  double? debit;
  double? credit;

  String? refId;

  // CHANGE: int? -> double?
  double? balance;

  Entries({
    this.kind,
    this.date,
    this.particulars,
    this.debit,
    this.credit,
    this.refId,
    this.balance,
  });

  Entries.fromJson(Map<String, dynamic> json) {
    kind = json['kind'];
    date = json['date'];
    particulars = json['particulars'];

    // IMPORTANT: API double/int dono bhej sakti hai
    debit = (json['debit'] as num?)?.toDouble();
    credit = (json['credit'] as num?)?.toDouble();

    refId = json['ref_id'];

    balance = (json['balance'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['kind'] = this.kind;
    data['date'] = this.date;
    data['particulars'] = this.particulars;
    data['debit'] = this.debit;
    data['credit'] = this.credit;
    data['ref_id'] = this.refId;
    data['balance'] = this.balance;

    return data;
  }
}