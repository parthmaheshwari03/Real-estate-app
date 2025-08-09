import 'dart:async';
import '../models/project.dart';

class MockService {
  Future<List<Project>> fetchProjects() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      Project(
        id: 'p1',
        name: 'Sanjeevni Hills',
        location: 'Hyderabad',
        masterPlanAsset: 'assets/masterplans/hills.png',
        plots: List.generate(12, (i) => Plot(id: 'p1-\${i+1}', label: '\${i+1}', area: 1200 + i * 50, price: 2000 + i * 10)),
      ),
    ];
  }

  /// Simulate a hold: mark plot as held for [seconds]
  Future<bool> holdPlot(Project project, String plotId, {int seconds = 900}) async {
    final plot = project.plots.firstWhere((p) => p.id == plotId);
    if (plot.status != 'available') return false;
    plot.status = 'held';
    // expire after seconds
    Timer(Duration(seconds: seconds), () {
      if (plot.status == 'held') plot.status = 'available';
    });
    return true;
  }
}
