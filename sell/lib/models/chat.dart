class Chat {
  final String icon;
  final String name;
  final String text;
  final String createdAt;

  Chat(this.icon, this.name, this.text, this.createdAt);

  Chat.fromJson(Map<String, dynamic> json)
      : icon = json['icon'] ?? "",
        name = json['name'] ?? "",
        text = json['text'] ?? "",
        createdAt = json['created_at'] ?? "";
}
