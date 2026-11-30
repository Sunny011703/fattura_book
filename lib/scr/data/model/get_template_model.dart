class GetTemplateModel {
  bool? success;
  int? status;
  String? message;
  List<TemplateData>? data;
  String? timestamp;

  GetTemplateModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  factory GetTemplateModel.fromJson(Map<String, dynamic> json) {
    return GetTemplateModel(
      success: json['success'] as bool?,
      status: json['status'] as int?,
      message: json['message']?.toString(),
      data: json['data'] is List
          ? (json['data'] as List)
                .whereType<Map>()
                .map(
                  (item) =>
                      TemplateData.fromJson(Map<String, dynamic>.from(item)),
                )
                .toList()
          : <TemplateData>[],
      timestamp: json['timestamp']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'status': status,
      'message': message,
      'data': data?.map((item) => item.toJson()).toList(),
      'timestamp': timestamp,
    };
  }
}

class TemplateData {
  String? id;
  String? name;
  String? subject;
  String? body;
  String? createdAt;
  String? updatedAt;
  bool? defaultValue;

  TemplateData({
    this.id,
    this.name,
    this.subject,
    this.body,
    this.createdAt,
    this.updatedAt,
    this.defaultValue,
  });

  factory TemplateData.fromJson(Map<String, dynamic> json) {
    return TemplateData(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      subject: json['subject']?.toString(),
      body: json['body']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      defaultValue: json['default'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subject': subject,
      'body': body,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'default': defaultValue,
    };
  }
}
