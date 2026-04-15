import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Activity Chats', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Pre-event voice intros, icebreaker cards, and group chat unlock after booking.'),
            SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: Icon(Icons.record_voice_over_outlined),
                title: Text('Voice intros'),
                subtitle: Text('30-second intros shared with confirmed participants.'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.lightbulb_outline),
                title: Text('AI icebreakers'),
                subtitle: Text('Questions tuned to mood and shared interests.'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
