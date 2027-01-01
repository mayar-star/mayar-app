import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ميار',
      theme: ThemeData(primarySwatch: Colors.green, fontFamily: 'Roboto'),
      builder: (c, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String phone = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('⭐', style: TextStyle(fontSize: 60)),
            const Text('ميار',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.green)),
            const Text('خدمات لكل السوريين'),
            const SizedBox(height: 40),
            Directionality(
              textDirection: TextDirection.ltr,
              child: IntlPhoneField(
                initialCountryCode: 'SY',
                decoration: const InputDecoration(
                  labelText: 'رقم الموبايل',
                  border: OutlineInputBorder(),
                ),
                onChanged: (p) => phone = p.completeNumber,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () async {
                  if (phone.length < 10) return;
                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(phone)
                      .set({'phone': phone, 'name': phone}, SetOptions(merge: true));
                  if (!mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Shell(myPhone: phone)),
                  );
                },
                child: const Text('دخول', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Shell extends StatefulWidget {
  final String myPhone;
  const Shell({super.key, required this.myPhone});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(myPhone: widget.myPhone),
      ChatsPage(myPhone: widget.myPhone),
      const Center(child: Text('المكالمات قريباً 📞', style: TextStyle(fontSize: 20))),
      Center(child: Text('حسابي\n${widget.myPhone}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 20))),
    ];
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.green,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'الدردشات'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'المكالمات'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'حسابي'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String myPhone;
  const HomePage({super.key, required this.myPhone});

  @override
  Widget build(BuildContext context) {
    final services = [
      ['🍔', 'مطاعم'],
      ['🏨', 'فنادق'],
      ['💊', 'صيدليات'],
      ['🛒', 'محلات'],
      ['🛵', 'توصيل'],
      ['🚕', 'تكسي'],
      ['🔧', 'صيانة'],
      ['💈', 'حلاقة'],
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('⭐ ميار', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: Colors.white)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications, color: Colors.white)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('أهلاً فيك بميار 👋',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text('كل خدمات سوريا بمكان واحد',
                    style: TextStyle(color: Colors.white70, fontSize: 15)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('الخدمات', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemBuilder: (c, i) => InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${services[i][1]} قريباً')),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(services[i][0], style: const TextStyle(fontSize: 30)),
                    const SizedBox(height: 4),
                    Text(services[i][1], style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChatsPage extends StatelessWidget {
  final String myPhone;
  const ChatsPage({super.key, required this.myPhone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('الدردشات', style: TextStyle(color: Colors.white)),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (c, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final users = snap.data!.docs.where((d) => d.id != myPhone).toList();
          if (users.isEmpty) {
            return const Center(child: Text('ما في مستخدمين بعد'));
          }
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (c, i) {
              final other = users[i].id;
              return ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text(other),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatPage(myPhone: myPhone, otherPhone: other),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  final String myPhone;
  final String otherPhone;
  const ChatPage({super.key, required this.myPhone, required this.otherPhone});
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final ctrl = TextEditingController();
  String get chatId {
    final list = [widget.myPhone, widget.otherPhone]..sort();
    return list.join('_');
  }

  @override
  Widget build(BuildContext context) {
    final msgs = FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('time');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(widget.otherPhone, style: const TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: msgs.snapshots(),
              builder: (c, snap) {
                if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                final docs = snap.data!.docs;
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (c, i) {
                    final d = docs[i].data() as Map<String, dynamic>;
                    final mine = d['from'] == widget.myPhone;
                    return Align(
                      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.all(6),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: mine ? Colors.green : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          d['text'] ?? '',
                          style: TextStyle(color: mine ? Colors.white : Colors.black),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: ctrl,
                    decoration: const InputDecoration(
                      hintText: 'اكتب رسالة...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: () async {
                    final text = ctrl.text.trim();
                    if (text.isEmpty) return;
                    ctrl.clear();
                    await msgs.add({
                      'text': text,
                      'from': widget.myPhone,
                      'time': FieldValue.serverTimestamp(),
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
