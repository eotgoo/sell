class Message {
  final String text;
  final String float;

  Message(this.text, this.float);

  Message.fromJson(Map<String, dynamic> json)
      : text = json['text'] as String,
        float = json['float'] as String;
}
