import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/message_model.dart';

class ChatService {
  final _messages = FirebaseFirestore.instance.collection('messages');

  Stream<List<MessageModel>> getMessages() {
    return _messages.orderBy('timestamp').snapshots().map(
      (snapshot) => snapshot.docs.map(
        (doc) => MessageModel.fromMap(doc.data()),
      ).toList(),
    );
  }

  Future<void> sendMessage(MessageModel message) async {
    await _messages.add(message.toMap());
  }
}
