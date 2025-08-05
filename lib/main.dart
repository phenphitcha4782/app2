import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ปฏิบัติการบทที่ 5',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo)),
      home: const PracticePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PracticePage extends StatelessWidget {
  const PracticePage({super.key});

  final List<Map<String, dynamic>> contactData = const [
    {'name': 'สมชาย ใจดี', 'phone': '081-123-4567', 'icon': Icons.person},
    {'name': 'สมหญิง รักงาน', 'phone': '082-987-6543', 'icon': Icons.build},
    {'name': 'วิชัย มีสุข', 'phone': '083-555-1111', 'icon': Icons.movie},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ปฏิบัติการบทที่ 5 - Layouts'),
        backgroundColor: Colors.indigo, // สีแถบบน
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // การ์ดโปรไฟล์
            Card(
              margin: const EdgeInsets.all(10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.account_circle, size: 50, color: Colors.indigo),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text('โปรไฟล์ผู้ใช้',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('แก้ไขรายละเอียดโปรไฟล์ของคุณที่นี่'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // รายชื่อผู้ติดต่อ (เลื่อนในพื้นที่จำกัด)
            Expanded(
              child: ListView.builder(
                itemCount: contactData.length,
                itemBuilder: (context, index) {
                  final contact = contactData[index];
                  return ListTile(
                    leading: Icon(contact['icon'] as IconData, color: Colors.blue),
                    title: Text(contact['name'] as String),
                    subtitle: Text(contact['phone'] as String),
                    trailing: IconButton(
                      icon: const Icon(Icons.message),
                      onPressed: () {
                        print('ส่งข้อความถึง ${contact['name']}...');
                      },
                    ),
                    onTap: () {
                      print('แตะที่ ${contact['name']}');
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