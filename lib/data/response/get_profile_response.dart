class GetProfileResponse {
  final String id;
  final String username;

  GetProfileResponse({required this.id, required this.username});

  factory GetProfileResponse.fromJson(Map<String, dynamic> json) {
    return GetProfileResponse(id: json["id"], username: json["username"]);
  }
}
