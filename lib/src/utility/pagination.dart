import 'package:wedding/src/component/sig_pagination/model/model.dart';

class DefaultPagination extends APagination {
  @override
  int page;

  @override
  int total;

  @override
  int size;

  DefaultPagination({
    this.page = 1,
    this.total = 0,
    this.size = 20,
    super.search,
    super.id,
    super.custom,
  });

  @override
  void reset() {
    page = 1;
    total = 0;
  }

  @override
  void increment() {
    page += 1;
  }

  @override
  String toString() {
    return '''
DefaultPagination(
  page: $page,
  total: $total,
  size: $size,
  search: $search,
  id: $id,
  custom: $custom
)''';
  }
}
