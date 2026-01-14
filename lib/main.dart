import 'package:anonymousapp/admin.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MaterialApp(home: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController messageController = TextEditingController();
  List messagesFromServer = [];

  Future<void> sendData() async {
    FirebaseFirestore firebase = FirebaseFirestore.instance;
    await firebase.collection("messages").add({
      'message': messageController.text,
    });
  }

  Future<List<QueryDocumentSnapshot>> receiveData() async {
    FirebaseFirestore firebase = FirebaseFirestore.instance;
    final QuerySnapshot snapshot = await firebase.collection('messages').get();
    return snapshot.docs;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 188, 159, 231), // top
            Color.fromARGB(255, 193, 193, 193), // bottom
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            'Anonymous Confession',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: messageController,
                scrollPadding: EdgeInsets.all(10),
                style: TextStyle(fontSize: 22),
                decoration: InputDecoration(
                  hintText: "Enter the message",
                  labelText: "Message",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                SizedBox(width: 290),
                ElevatedButton(
                  onPressed: () {
                    sendData();
                    messageController.clear();
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(60, 50),
                  ),
                  child: Text("Send", style: TextStyle(fontSize: 21)),
                ),
              ],
            ),
            SizedBox(height: 550),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AdminPanel()),
                        );
                      });
                    },
                    child: Text("Admin"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServerData extends StatefulWidget {
  const ServerData({super.key});

  @override
  State<ServerData> createState() => _ServerDataState();
}

class _ServerDataState extends State<ServerData> {
  Future<List<QueryDocumentSnapshot>> receiveData() async {
    FirebaseFirestore firebase = FirebaseFirestore.instance;
    final QuerySnapshot snapshot = await firebase.collection('messages').get();
    return snapshot.docs;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 188, 159, 231), // top
            Color.fromARGB(255, 193, 193, 193), // bottom
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            'Anonymous Messages',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
          ),
        ),
        body: FutureBuilder(
          future: receiveData(),
          builder: (context, snapshot) {
            var data1 = snapshot.data;
            return ListView.builder(
              itemCount: data1!.length,
              itemBuilder: (snapshot, index) {
                return Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(data1[index]['message']),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
