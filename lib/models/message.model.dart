import 'package:assistant/models/plandata.model.dart';

class Message{
  String body;
  String sender;
  String date;
  final bool isPlanButtons;
  final List<Plan>? plans;

Message({
  required this.body,
  required this.sender,
  required this.date,
  this.isPlanButtons = false,
  this.plans,
});
}