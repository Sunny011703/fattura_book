class GetHomeReportModel {
  bool? success;
  int? status;
  String? message;
  Data? data;
  String? timestamp;

  GetHomeReportModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetHomeReportModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = (json['status'] as num?)?.toInt();
    message = json['message'];

    data = json['data'] != null
        ? Data.fromJson(Map<String, dynamic>.from(json['data']))
        : null;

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

// ============================================================
// DATA
// ============================================================

class Data {
  Dashboard? dashboard;

  Data({this.dashboard});

  Data.fromJson(Map<String, dynamic> json) {
    dashboard = json['dashboard'] != null
        ? Dashboard.fromJson(Map<String, dynamic>.from(json['dashboard']))
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    if (dashboard != null) {
      data['dashboard'] = dashboard!.toJson();
    }

    return data;
  }
}

// ============================================================
// DASHBOARD
// ============================================================

class Dashboard {
  double? receivable;
  double? payable;
  double? overdue;

  double? dueToday;
  double? dueThisWeek;

  int? invoicesCount;
  int? overdueCount;

  List<MonthlyTrend>? monthlyTrend;
  List<Ageing>? ageing;

  Dashboard({
    this.receivable,
    this.payable,
    this.overdue,
    this.dueToday,
    this.dueThisWeek,
    this.invoicesCount,
    this.overdueCount,
    this.monthlyTrend,
    this.ageing,
  });

  Dashboard.fromJson(Map<String, dynamic> json) {
    // ========================================================
    // AMOUNT FIELDS
    // ========================================================

    receivable = (json['receivable'] as num?)?.toDouble();

    payable = (json['payable'] as num?)?.toDouble();

    overdue = (json['overdue'] as num?)?.toDouble();

    // ========================================================
    // DUE FIELDS
    // ========================================================

    dueToday = (json['due_today'] as num?)?.toDouble();

    dueThisWeek = (json['due_this_week'] as num?)?.toDouble();

    // ========================================================
    // COUNT FIELDS
    // ========================================================

    invoicesCount = (json['invoices_count'] as num?)?.toInt();

    overdueCount = (json['overdue_count'] as num?)?.toInt();

    // ========================================================
    // MONTHLY TREND
    // ========================================================

    if (json['monthly_trend'] is List) {
      monthlyTrend = [];

      for (final item in json['monthly_trend']) {
        if (item is Map) {
          monthlyTrend!.add(
            MonthlyTrend.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }

    // ========================================================
    // AGEING
    // ========================================================

    if (json['ageing'] is List) {
      ageing = [];

      for (final item in json['ageing']) {
        if (item is Map) {
          ageing!.add(Ageing.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['receivable'] = receivable;
    data['payable'] = payable;
    data['overdue'] = overdue;

    data['due_today'] = dueToday;
    data['due_this_week'] = dueThisWeek;

    data['invoices_count'] = invoicesCount;
    data['overdue_count'] = overdueCount;

    if (monthlyTrend != null) {
      data['monthly_trend'] = monthlyTrend!.map((v) => v.toJson()).toList();
    }

    if (ageing != null) {
      data['ageing'] = ageing!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

// ============================================================
// MONTHLY TREND
// ============================================================

class MonthlyTrend {
  String? month;

  double? receivable;
  double? payable;

  MonthlyTrend({this.month, this.receivable, this.payable});

  MonthlyTrend.fromJson(Map<String, dynamic> json) {
    month = json['month'];

    // IMPORTANT:
    // API can return:
    // 0
    // 0.0
    // 20.11
    //
    // num handles both int and double.

    receivable = (json['receivable'] as num?)?.toDouble();

    payable = (json['payable'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['month'] = month;
    data['receivable'] = receivable;
    data['payable'] = payable;

    return data;
  }
}

// ============================================================
// AGEING
// ============================================================

class Ageing {
  String? bucket;

  double? receivable;
  double? payable;

  Ageing({this.bucket, this.receivable, this.payable});

  Ageing.fromJson(Map<String, dynamic> json) {
    bucket = json['bucket'];

    // IMPORTANT:
    // API can return int or double.

    receivable = (json['receivable'] as num?)?.toDouble();

    payable = (json['payable'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['bucket'] = bucket;
    data['receivable'] = receivable;
    data['payable'] = payable;

    return data;
  }
}
