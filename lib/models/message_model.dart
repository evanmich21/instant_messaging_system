import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String text;
  final String senderId;
  final Timestamp timestamp;

  MessageModel({
    required this.text,
    required this.senderId,
    required this.timestamp,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) => MessageModel(
    text: map['text'],
    senderId: map['senderId'],
    timestamp: map['timestamp'],
  );

  Map<String, dynamic> toMap() => {
    'text': text,
    'senderId': senderId,
    'timestamp': timestamp,
  };
}
