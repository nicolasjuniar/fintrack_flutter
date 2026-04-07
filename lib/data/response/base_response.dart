class BaseResponse<T> {
  final String? message;
  final T? data;

  BaseResponse({this.message, this.data});

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJsonT,
  ) {
    return BaseResponse(
      message: json["message"],
      data: json["data"] != null ? fromJsonT(json["data"]) : null,
    );
  }
}
