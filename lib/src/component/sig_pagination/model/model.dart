abstract class APagination {
  int get page;
  set page(int value);

  int get total;
  set total(int value);
  int get size;
  set size(int value);
  String? search;
  String? id;
  Map<String, dynamic>? custom;

  APagination({this.search, this.id, this.custom}) {
    reset();
  }

  void reset() {}

  void increment() {}

  @override
  String toString() {
    return '''
APagination(
  page: $page,
  total: $total,
  size: $size,
)''';
  }
}
