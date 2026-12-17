class Message {
  const Message({required this.isIncoming, this.text, this.imagePath});

  final bool isIncoming;
  final String? text;
  final String? imagePath;
}
