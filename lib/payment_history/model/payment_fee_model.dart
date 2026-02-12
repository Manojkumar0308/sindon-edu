// To parse this JSON data, do
//
//     final feesModel = feesModelFromJson(jsonString);

import 'dart:convert';

FeesModel feesModelFromJson(String str) => FeesModel.fromJson(json.decode(str));

String feesModelToJson(FeesModel data) => json.encode(data.toJson());

class FeesModel {
  String? firstName;
  String? lastName;
  String? rollNo;
  String? admissionNo;
  String? className;
  String? sectionName;
  String? sessionName;
  List<InvoiceHistory>? invoiceHistory;
  List<PendingFeeList>? pendingFeeList;

  FeesModel({
    this.firstName,
    this.lastName,
    this.rollNo,
    this.admissionNo,
    this.className,
    this.sectionName,
    this.sessionName,
    this.invoiceHistory,
    this.pendingFeeList,
  });

  factory FeesModel.fromJson(Map<String, dynamic> json) => FeesModel(
    firstName: json["first_name"],
    lastName: json["last_name"],
    rollNo: json["roll_no"],
    admissionNo: json["admission_no"],
    className: json["class_name"],
    sectionName: json["section_name"],
    sessionName: json["session_name"],
    invoiceHistory: json["invoice_history"] == null
        ? []
        : List<InvoiceHistory>.from(
            json["invoice_history"]!.map((x) => InvoiceHistory.fromJson(x)),
          ),
    pendingFeeList: json["pending_fee_list"] == null
        ? []
        : List<PendingFeeList>.from(
            json["pending_fee_list"]!.map((x) => PendingFeeList.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "first_name": firstName,
    "last_name": lastName,
    "roll_no": rollNo,
    "admission_no": admissionNo,
    "class_name": className,
    "section_name": sectionName,
    "session_name": sessionName,
    "invoice_history": invoiceHistory == null
        ? []
        : List<dynamic>.from(invoiceHistory!.map((x) => x.toJson())),
    "pending_fee_list": pendingFeeList == null
        ? []
        : List<dynamic>.from(pendingFeeList!.map((x) => x.toJson())),
  };
}

class InvoiceHistory {
  String? invoiceNo;
  String? paidDate;
  String? month;
  List<FeeHead>? feeHeads;
  int? totalPayable;
  int? totalPaid;
  int? remaining;
  String? status;

  InvoiceHistory({
    this.invoiceNo,
    this.paidDate,
    this.month,
    this.feeHeads,
    this.totalPayable,
    this.totalPaid,
    this.remaining,
    this.status,
  });

  factory InvoiceHistory.fromJson(Map<String, dynamic> json) => InvoiceHistory(
    invoiceNo: json["invoice_no"],
    paidDate: json["paid_date"],
    month: json["month"],
    feeHeads: json["fee_heads"] == null
        ? []
        : List<FeeHead>.from(
            json["fee_heads"]!.map((x) => FeeHead.fromJson(x)),
          ),
    totalPayable: json["total_payable"],
    totalPaid: json["total_paid"],
    remaining: json["remaining"],
    status: json["status"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "invoice_no": invoiceNo,
    "paid_date": paidDate,
    "month": month,
    "fee_heads": feeHeads == null
        ? []
        : List<dynamic>.from(feeHeads!.map((x) => x.toJson())),
    "total_payable": totalPayable,
    "total_paid": totalPaid,
    "remaining": remaining,
    "status": status,
  };
}

class FeeHead {
  String? headName;
  int? totalPayable;
  int? totalPaid;
  int? remaining;

  FeeHead({this.headName, this.totalPayable, this.totalPaid, this.remaining});

  factory FeeHead.fromJson(Map<String, dynamic> json) => FeeHead(
    headName: json["head_name"],
    totalPayable: json["total_payable"],
    totalPaid: json["total_paid"],
    remaining: json["remaining"],
  );

  Map<String, dynamic> toJson() => {
    "head_name": headName,
    "total_payable": totalPayable,
    "total_paid": totalPaid,
    "remaining": remaining,
  };
}

class PendingFeeList {
  String? month;
  int? totalPayable;
  int? pendingAmount;
  String? dueDate;
  String? status;

  PendingFeeList({
    this.month,
    this.totalPayable,
    this.pendingAmount,
    this.dueDate,
    this.status,
  });

  factory PendingFeeList.fromJson(Map<String, dynamic> json) => PendingFeeList(
    month: json["month"],
    totalPayable: json["total_payable"],
    pendingAmount: json["pending_amount"],
    dueDate: json["due_date"],
    status: json["status"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "month": month,
    "total_payable": totalPayable,
    "pending_amount": pendingAmount,
    "due_date": dueDate,

    "status": status,
  };
  PendingFeeList copyWith({String? month, int? totalPayable}) {
    return PendingFeeList(
      month: month ?? this.month,
      totalPayable: totalPayable ?? this.totalPayable,
      pendingAmount: pendingAmount,
      dueDate: dueDate,
      status: status,
    );
  }
}
