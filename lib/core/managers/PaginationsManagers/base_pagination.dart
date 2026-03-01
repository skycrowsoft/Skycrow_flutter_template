
import '../../models/Responses/pagination_response.dart';

abstract class PaginationBase<T> {
  int get initialPage;
  int get pageSize;
  int get currentPage;
  int? get totalPages;
  bool get isLoading;
  List<T> get items;

  bool get canLoadMore => totalPages == null || currentPage < (totalPages ?? 0);

  Future<PaginationResponse<T>> loadNextPage(
      Future<PaginationResponse<T>> Function(int page, int pageSize) request,
      );

  Future<PaginationResponse<T>> refresh(
      Future<PaginationResponse<T>> Function(int page, int pageSize) request,
      );

  void reset();
}
