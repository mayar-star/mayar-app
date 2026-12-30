import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MayarApp());
}

class MayarApp extends StatelessWidget {
  const MayarApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mayar Chat',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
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
  final phone = TextEditingController();
  final password = TextEditingController();
  String code = '+963';
  final countries = const {
    '+963': '🇸🇾 سوريا +963',
    '+961': '🇱🇧 لبنان +961',
    '+962': '🇯🇴 الأردن +962',
    '+964': '🇮🇶 العراق +964',
    '+20': '🇪🇬 مصر +20',
    '+966': '🇸🇦 السعودية +966',
    '+971': '🇦🇪 الإمارات +971',
    '+965': '🇰🇼 الكويت +965',
    '+974': '🇶🇦 قطر +974',
    '+968': '🇴🇲 عُمان +968',
    '+973': '🇧🇭 البحرين +973',
    '+967': '🇾🇪 اليمن +967',
    '+970': '🇵🇸 فلسطين +970',
    '+218': '🇱🇾 ليبيا +218',
    '+216': '🇹🇳 تونس +216',
    '+213': '🇩🇿 الجزائر +213',
    '+212': '🇲🇦 المغرب +212',
    '+249': '🇸🇩 السودان +249',
  };

  void login() {
    if (phone.text.trim().length < 7 || password.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تأكد من الرقم، وكلمة السر 6 أحرف على الأقل')),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ChatsPage(number: '$code${phone.text.trim()}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.chat_bubble, size: 80, color: Colors.teal),
              const SizedBox(height: 16),
              const Text('ميار شات', textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('سجّل دخولك برقم موبايلك', textAlign: TextAlign.center),
              const SizedBox(height: 32),
              DropdownButtonFormField<String>(
                value: code,
                decoration: const InputDecoration(labelText: 'البلد', border: OutlineInputBorder()),
                items: countries.entries
                    .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                    .toList(),
                onChanged: (v) => setState(() => code = v!),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'رقم الموبايل بدون صفر',
                  hintText: '9xxxxxxxx',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'كلمة السر',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: login, child: const Text('دخول / إنشاء حساب')),
            ],
          ),
        ),
      ),
    );
  }
}

class ChatsPage extends StatelessWidget {
  final String number;
  const ChatsPage({super.key, required this.number});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المحادثات')),
      body: Center(child: Text('أهلاً فيك\n$number', textAlign: TextAlign.center)),
    );
  }
}
