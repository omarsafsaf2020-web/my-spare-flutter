import 'package:flutter/material.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('حسابي')),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const CircleAvatar(radius: 42, child: Icon(Icons.person, size: 42)),
      const SizedBox(height: 12), const Center(child: Text('مرحباً بك في ماي سبير', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19))),
      const SizedBox(height: 22),
      const _ProfileRow(icon: Icons.person_outline, title: 'الملف الشخصي', subtitle: 'إعداد بيانات حسابك لاحقاً'),
      const _ProfileRow(icon: Icons.list_alt, title: 'إعلاناتي', subtitle: 'إدارة الإعلانات التي تنشرها'),
      const _ProfileRow(icon: Icons.location_on_outlined, title: 'المدينة', subtitle: 'ليبيا'),
      const _ProfileRow(icon: Icons.help_outline, title: 'المساعدة والدعم', subtitle: 'قريباً'),
      const SizedBox(height: 20),
      const Text('نسخة تجريبية: الحسابات وتسجيل الدخول والمزامنة السحابية غير مفعّلة بعد.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
    ]));
}
class _ProfileRow extends StatelessWidget {
  final IconData icon; final String title, subtitle;
  const _ProfileRow({required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => ListTile(leading: Icon(icon, color: const Color(0xFF146B50)), title: Text(title), subtitle: Text(subtitle));
}
