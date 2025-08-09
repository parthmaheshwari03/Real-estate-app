import 'package:flutter/material.dart';
import '../models/project.dart';
import '../services/mock_service.dart';

class AppProvider extends ChangeNotifier {
  final MockService _service = MockService();
  List<Project> projects = [];

  AppProvider() {
    load();
  }

  Future<void> load() async {
    projects = await _service.fetchProjects();
    notifyListeners();
  }
}
