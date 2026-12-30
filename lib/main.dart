import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class SyriaFlag extends StatelessWidget {
  const SyriaFlag({super.key});
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 120,
        height: 72,
        child: Column(
          children: [
            Expanded(child: Container(color: const Color(0xFF007A3D))),
            Expanded(
              child: Container(
                color: Colors.white,
                alignment: Alignment.center,
                child: const Text(
                  '★  ★  ★',
                  style: TextStyle(color: Color(0xFFCE1126), fontSize: 18),
                ),
              ),
            ),
            Expanded(child: Container(color: Colors.black)),
          ],
        ),
      ),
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
  bool loading = false;
    String? error;

  final countries = const {
    '+963': '🟩⬜⬛ سوريا +963',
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

  Future<void> _login() async {
        final number = phone.text.trim().replaceAll(' ', '');

    if (number.isEmpty || password.text.isEmpty) {
      setState(() => error = 'دخّل رقم الهاتف وكلمة المرور');
      return;
    }

    setState(() {
      loading = true;
      error = null;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomePage(phone: code + number),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                DropdownButton<String>(
                  value: code,
                  items: countries.entries
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(e.value),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => code = value);
                    }
                  },
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: phone,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'رقم الهاتف',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'كلمة المرور',
                border: OutlineInputBorder(),
              ),
            ),
            if (error != null) ...[
              const SizedBox(height: 12),
              Text(
                error!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : _login,
                child: loading
                    ? const CircularProgressIndicator()
                    : const Text('دخول'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String phone;

  const HomePage({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الرئيسية')),
      body: Center(
        child: Text(
          'تم تسجيل الدخول بنجاح\n$phone',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
