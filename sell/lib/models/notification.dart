class Notify {
  final String title;
  final String message;
  Notify({
    required this.title,
    required this.message,
  });
  factory Notify.fromJson(Map<String, dynamic> json) {
    return Notify(
      title: json['title'] ?? "",
      message: json['message'] ?? "",
    );
  }
}
