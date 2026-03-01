import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class PaginationResponse<T> extends Equatable {
  int? pageNumber;
  int? pageSize;
  int? totalRecords;
  int? totalPages;
  int? currentPage;
  List<T>? data;
  String? nextPage;
  String? previousPage;
  String? firstPage;
  String? lastPage;
  bool? hasNextPage;
  bool? hasPreviousPage;

  PaginationResponse({
    this.pageNumber,
    this.pageSize,
    this.totalRecords,
    this.totalPages,
    this.currentPage,
    this.data,
    this.nextPage,
    this.previousPage,
    this.firstPage,
    this.lastPage,
    this.hasNextPage,
    this.hasPreviousPage,
  });

  // this function convert from json to object T
  factory PaginationResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return PaginationResponse<T>(
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
      totalRecords: json["totalRecords"],
      totalPages: json["totalPages"],
      currentPage: json["currentPage"],
      data:
          json["data"] == null
              ? []
              : List<T>.from(json["data"].map((x) => fromJsonT(x))),
      nextPage: json["nextPage"],
      previousPage: json["previousPage"],
      firstPage: json["firstPage"],
      lastPage: json["lastPage"],
      hasNextPage:
          json["hasNextPage"] ??
          ((json["totalPages"] ?? 0) > (json["pageNumber"] ?? 0)),
      hasPreviousPage: json["hasPreviousPage"],
    );
  }

  // this function convert from T to json
  Map<String, dynamic> toJson(Map<String, dynamic> Function(T) toJsonT) {
    return {
      "pageNumber": pageNumber,
      "pageSize": pageSize,
      "totalRecords": totalRecords,
      "totalPages": totalPages,
      "currentPage": currentPage,
      "data":
          data == null ? [] : List<dynamic>.from(data!.map((x) => toJsonT(x))),
      "nextPage": nextPage,
      "previousPage": previousPage,
      "firstPage": firstPage,
      "lastPage": lastPage,
      "hasNextPage": hasNextPage,
      "hasPreviousPage": hasPreviousPage,
    };
  }

  @override
  List<Object?> get props => [
    pageNumber,
    pageSize,
    totalRecords,
    totalPages,
    data,
    nextPage,
    previousPage,
    firstPage,
    lastPage,
    hasNextPage,
    hasPreviousPage,
  ];
}
