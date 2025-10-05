import 'package:json_annotation/json_annotation.dart';

part 'page_model.g.dart';

@JsonSerializable(genericArgumentFactories: true, createFactory: false)
class PaginationData<T> {
  final PaginationMeta meta;
  final List<T> data;

  PaginationData({required this.meta, required this.data});

  factory PaginationData.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return PaginationData(
      meta: PaginationMeta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List).map((item) => fromJsonT(item)).toList(),
    );
  }

  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$PaginationDataToJson(this, toJsonT);
}

@JsonSerializable()
class PaginationMeta {
  final int total;
  final int perPage;
  final int currentPage;
  final int lastPage;
  final int firstPage;

  final String? firstPageUrl;
  final String? lastPageUrl;
  final String? nextPageUrl;
  final String? previousPageUrl;

  PaginationMeta({
    required this.total,
    required this.perPage,
    required this.currentPage,
    required this.lastPage,
    required this.firstPage,
    this.firstPageUrl,
    this.lastPageUrl,
    this.nextPageUrl,
    this.previousPageUrl,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetaFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationMetaToJson(this);
}
