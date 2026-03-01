
import '../../models/Responses/pagination_response.dart';

mixin PaginationManager<T> {
  int initialPage = 1;
  int pageSize = 20;
  int _currentPage = 1;
  int? _totalPages;
  bool _isLoading = false;
  final List<T> _items = [];

  List<T> get items => List.unmodifiable(_items);

  bool get canLoadMore =>
      _totalPages == null || _currentPage < (_totalPages ?? 0);

  bool get isLoading => _isLoading;

  int get currentPage => _currentPage;

  Future<PaginationResponse<T>> loadNextPage(
      Future<PaginationResponse<T>> Function(int page, int pageSize) request,
      ) async {
    if (!canLoadMore || _isLoading) {
      throw Exception('No more pages to load or already loading.');
    }

    _isLoading = true;
    try {
      final response = await request(_currentPage, pageSize);

      _totalPages = response.totalPages;
      _currentPage++;

      if (response.data != null) {
        _items.addAll(response.data!);
      }

      return response;
    } finally {
      _isLoading = false;
    }
  }

  Future<PaginationResponse<T>> refresh(
      Future<PaginationResponse<T>> Function(int page, int pageSize) request,
      ) async {
    reset();
    return loadNextPage(request);
  }

  void reset() {
    _currentPage = initialPage;
    _totalPages = null;
    _items.clear();
    _isLoading = false;
  }
}
