import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WorkScreen extends StatelessWidget {
  const WorkScreen({super.key});

  List<String> getStringList(dynamic value) {
    if (value == null) {
      return [];
    }

    return List<String>.from(value);
  }

  @override
  Widget build(BuildContext context) {
    return const AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: WorkScreenBody(),
    );
  }
}

class WorkScreenBody extends StatelessWidget {
  const WorkScreenBody({super.key});

  List<String> getStringList(dynamic value) {
    if (value == null) {
      return [];
    }

    return List<String>.from(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 10,
              ),

              color: Colors.white,

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  const Text(
                    'work',
                    style: TextStyle(
                      fontSize: 24,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Image.asset(
                      'lib/images/home.png',
                      width: 30,
                      height: 30,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                color: const Color(0xFFF2F2F2),

                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('projects')
                      .snapshots(),

                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return const Center(
                        child: Text('Something went wrong'),
                      );
                    }

                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    final docs = snapshot.data!.docs;

                    return SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(24),

                        child: Column(
                          children: [
                            const SizedBox(height: 20),

                            const Text(
                              'Noteworthy projects I have built:',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black87,
                              ),
                            ),

                            const SizedBox(height: 30),

                            ...docs.map((doc) {
                              final data =
                              doc.data() as Map<String, dynamic>;

                              return ProjectCard(
                                title: data['title'] ?? '',
                                description: data['description'] ?? '',
                                imagePath: data['imagePath'] ?? '',
                                tools: getStringList(data['tools']),
                              );
                            }).toList(),

                            const SizedBox(height: 25),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;
  final List<String> tools;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.tools,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 30),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),

        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Image section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: const BoxDecoration(
              color: Color(0xFFF6F6F6),

              borderRadius: BorderRadius.vertical(
                top: Radius.circular(22),
              ),
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),

              child: Image.asset(
                imagePath,
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Text section
          Padding(
            padding: const EdgeInsets.all(22),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 18),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,

                  children: tools.map((tool) {
                    return ToolChip(label: tool);
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ToolChip extends StatelessWidget {
  final String label;

  const ToolChip({
    super.key,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 7,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFFE5E7EB),

        borderRadius: BorderRadius.circular(20),
      ),

      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }
}