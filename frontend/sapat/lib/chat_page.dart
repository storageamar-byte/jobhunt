import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  List<Map<String, String?>> messages = [
    {"sender": "Purnomo Kasim", "message": "Hello Mahmud"},
    {
      "sender": "Mahmud",
      "message": "Hallo Pak, Bisa jelaskan detailnya?",
      "isUser": "true"
    },
    {
      "sender": "Purnomo Kasim",
      "message":
          "Saya membutuhkan orang yang cekatan dan bisa bekerja hari ini apa kamu sanggup?"
    },
    {
      "sender": "Mahmud",
      "message": "Saya sanggup untuk bekerja hari ini pak",
      "isUser": "true"
    },
    {
      "sender": "Purnomo Kasim",
      "message": "Ok saya memilih kamu, saya menyalakan kontraknya"
    },
    {
      "sender": "Purnomo Kasim",
      "message":
          "Dibutuhkan Hari ini, Cat Tembok Rumah. Depan SDN 5 Pasar Sini.",
      "contract": "true"
    },
    {
      "sender": "Purnomo Kasim",
      "message":
          "Ok saya memilih kamu, saya menyalakan kontraknya, sekarang kamu bisa melihat lokasi saya"
    },
    {
      "sender": "Mahmud",
      "message": "Baik pak saya segera kesana sekarang",
      "isUser": "true"
    },
  ];
  int _selectedIndex = 2;
  void _onItemTapped(int index) {
    if (index == 0) {
      Navigator.pushNamed(context, '/home');
    } else if (index == 1) {
      Navigator.pushNamed(context, '/notification');
    } else if (index == 3) {
      Navigator.pushNamed(context, '/profile');
    }
  }

  TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Widget _buildMessage(Map<String, String?> message) {
    bool isUser = message["isUser"] == "true";
    bool isContract = message["contract"] == "true";

    return Container(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (!isUser)
            Text(
              message["sender"] ?? "",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          if (isContract)
            Container(
              padding: EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Column(
                children: [
                  const Text(
                    "Kontrak Dimulai",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  SizedBox(height: 4.0),
                  Text(message["message"] ?? ""),
                ],
              ),
            )
          else
            Container(
              padding: EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: isUser ? Color(0xff51FFA2) : Colors.grey[300],
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Text(message["message"] ?? ""),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Chatroom: Purnomo Kasim'),
            Text(
              'Dibutuhkan Hari ini, Cat Tembok Rumah. Depan SDN 5 Pasar Sini.',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return _buildMessage(messages[index]);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: "Pesan...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    setState(() {
                      messages.add({
                        "sender": "Mahmud",
                        "message": _messageController.text,
                        "isUser": "true"
                      });
                      _messageController.clear();
                    });
                  },
                )
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '',
          ),
        ],
        selectedItemColor: Color(0xff51FFA2),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
      ),
    );
  }
}
