import 'package:chat_app/screens/message_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatSearchDelegate extends SearchDelegate {
  final List<Map<String, dynamic>> messages;

  ChatSearchDelegate(this.messages);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: const Icon(Icons.clear),
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null); // closes the search
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final resultList = messages.where((msg) =>
        msg['name'].toLowerCase().contains(query.toLowerCase())).toList();

    if (resultList.isEmpty) {
      return const Center(child: Text("No contact found."));
    }

    return ListView.builder(
      itemCount: resultList.length,
      itemBuilder: (context, index) {
        final msg = resultList[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(msg['profile']),
          ),
          title: Text(msg['name']),
          subtitle: Text(msg['message']),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MessagePage(
                  profile: msg['profile'],
                  name: msg['name'],
                  message: msg['message'],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return buildResults(context); // live suggestions
  }
}
