import 'package:chat_app/controller/search.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/screens/message_page.dart';
import 'package:chat_app/widgets/circle.dart';
import 'package:chat_app/controller/map.dart'; // Contains messages list

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("ChatApp"),
        leading: IconButton(
          onPressed: () {
            showSearch(
              context: context,
              delegate: ChatSearchDelegate(messages),
            );
          },
          icon: const Icon(Icons.search),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Circle(size: 25),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Horizontal Avatar List
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  // My Status
                  Column(
                    children: [
                      Stack(
                        children: [
                          const Circle(size: 30),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: CircleAvatar(
                              backgroundColor: Colors.grey,
                              radius: 12,
                              child: const Icon(
                                Icons.add,
                                size: 15,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text("My Status", style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  const SizedBox(width: 10),
                  // Other user avatars
                  ...List.generate(6, (index) {
                    final names = ["Sahil", "Vivek", "Meet", "Dev", "Om", "Rushi"];
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Column(
                        children: [
                          const Circle(size: 30),
                          const SizedBox(height: 4),
                          Text(names[index], style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Chat List
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(msg['profile']),
                    ),
                    title: Text(msg['name']),
                    subtitle: Text(msg['message']),
                    trailing: msg['unread'] > 0
                        ? Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${msg['unread']}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    )
                        : null,
                    onTap: () {
                      setState(() {
                        messages[index]['unread'] = 0;
                      });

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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
