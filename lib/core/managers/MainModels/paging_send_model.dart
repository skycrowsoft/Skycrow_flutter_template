import 'package:equatable/equatable.dart';

class PagingListSendModel extends Equatable {
  final int? pageNumber;
  final int pageSize;
  final String? status;
  final DateTime? start;
  final DateTime? end;

  const PagingListSendModel({
    this.pageNumber,
    this.pageSize = 10,
    this.status,
    this.start,
    this.end,
  });

  Map<String, dynamic> toJson() => {
    'page': pageNumber ?? 1,
    'per_page': pageSize,
    if (status != null) "Status": status,
    if (start != null) "Start": start,
    if (end != null) "End": start,
  };

  @override
  List<Object?> get props {
    return [pageNumber, pageSize];
  }
}
