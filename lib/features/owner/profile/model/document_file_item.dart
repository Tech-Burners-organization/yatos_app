// একটা document/file আইটেমের তথ্য (নাম + দেখানোর জন্য dummy ছবি)
class DocumentFileItem {
  final String fileName;
  final String imageUrl; // আপাতত dummy placeholder ছবি, পরে backend url বসবে

  const DocumentFileItem({
    required this.fileName,
    required this.imageUrl,
  });
}