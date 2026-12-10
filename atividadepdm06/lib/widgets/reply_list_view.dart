import 'package:flutter/material.dart';

import '../models/data.dart' as data;
import 'email_widget.dart';

/// Painel de detalhe (lado direito em telas largas).
class ReplyListView extends StatelessWidget {
  const ReplyListView({super.key, this.selectedIndex = 0});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final email = data.emails[selectedIndex];
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ListView(
        children: [
          const SizedBox(height: 8),
          EmailWidget(
            key: ValueKey(selectedIndex),
            email: email,
            isPreview: false,
            isThreaded: true,
            showHeadline: true,
          ),
          const SizedBox(height: 8),
          ...data.emails
              .where((e) => e != email)
              .take(2)
              .map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: EmailWidget(
                      email: e,
                      isPreview: false,
                      isThreaded: true,
                    ),
                  )),
        ],
      ),
    );
  }
}
