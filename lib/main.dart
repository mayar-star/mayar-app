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

  Future<void> login() async {
    final number = phone.text.trim().replaceFirst(RegExp(r
