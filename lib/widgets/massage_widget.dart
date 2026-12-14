import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:whatsapp/model/massage.dart';

class MassageWidget extends StatelessWidget {
  const MassageWidget({super.key, required this.massage});

  final MassageModel massage;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: massage.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
        margin: EdgeInsets.all(12),
        padding: EdgeInsets.all(12),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(massage.isMe ? 12 : 0),
            topRight: Radius.circular(massage.isMe ? 0 : 12),
            bottomLeft: Radius.circular(12),
            bottomRight: Radius.circular(12),
          ),
          color: massage.isMe ? Color(0xff232D36) : Color(0xff168C4B),
        ),
        child: Column(
          spacing: 10,
          crossAxisAlignment: massage.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              massage.massage,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: Colors.white,
              ),
            ),
            if (massage.imageUrl != null)
              Image.asset(massage.imageUrl!, width: 200),
          ],
        ),
      ),
    );
  }
}
