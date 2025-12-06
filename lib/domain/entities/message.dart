class Message {
  final int id;
  final String type; // 'user' or 'ai'
  final String text;
  final String time;

  Message({
    required this.id,
    required this.type,
    required this.text,
    required this.time,
  });
}

