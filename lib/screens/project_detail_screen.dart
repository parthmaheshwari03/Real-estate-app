import 'package:flutter/material.dart';
import '../models/project.dart';
import 'plot_map_screen.dart';

class ProjectDetailScreen extends StatelessWidget {
  final Project project;
  const ProjectDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(project.name)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 200,
                child: Image.asset(project.masterPlanAsset, fit: BoxFit.cover),
              ),
              const SizedBox(height: 12),
              Text('Location: \${project.location}'),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PlotMapScreen(project: project))),
                child: const Text('Open Plot Map'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
