import 'package:flutter/material.dart';
import 'announcement.dart'; // 👈 your file import

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Announcement> demoAnnouncements = [
      Announcement(
        title: "Flutter Workshop",
        description: "Learn Flutter basics with hands-on project",
        imageUrl: "https://picsum.photos/800/600",
        admin: "Admin Team",
        time: "2h ago",
        label: "NEW",
      ),
      Announcement(
        title: "Exam Update",
        description: "Mid semester exams schedule released",
        imageUrl: "https://picsum.photos/801/600",
        admin: "College Office",
        time: "1d ago",
        label: "URGENT",
      ),
      Announcement(
        title: "Holiday Notice",
        description: "College will remain closed tomorrow",
        imageUrl: "https://picsum.photos/802/600",
        admin: "Principal",
        time: "3h ago",
        label: "INFO",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Announcements"),
        backgroundColor: const Color(0xFF3F51B5),
      ),
      body: Center(
        child: AlignedStaticCarousel(announcements: demoAnnouncements),
      ),
    );
  }
}
