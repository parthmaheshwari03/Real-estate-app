import 'package:flutter/material.dart';
import '../models/project.dart';
import '../services/mock_service.dart';

class PlotMapScreen extends StatefulWidget {
  final Project project;
  const PlotMapScreen({super.key, required this.project});

  @override
  State<PlotMapScreen> createState() => _PlotMapScreenState();
}

class _PlotMapScreenState extends State<PlotMapScreen> {
  final MockService _service = MockService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('\${widget.project.name} — Plots')),
      body: Column(
        children: [
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              padding: const EdgeInsets.all(12),
              children: widget.project.plots.map((plot) {
                final color = plot.status == 'available' ? Colors.green[200] : plot.status == 'held' ? Colors.orange[200] : Colors.grey[400];
                return GestureDetector(
                  onTap: plot.status == 'available' ? () async {
                    final ok = await _service.holdPlot(widget.project, plot.id, seconds: 60);
                    if (ok) setState(() {});
                    if (ok) {
                      // navigate to checkout (mock)
                      final success = await Navigator.push(context, MaterialPageRoute(builder: (_) => MockCheckoutScreen(plot: plot)));
                      if (success == true) {
                        setState(() {
                          plot.status = 'sold';
                        });
                      } else {
                        // if checkout canceled, release is handled by timer in service
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Plot not available')));
                    }
                  } : null,
                  child: Card(
                    color: color,
                    child: Center(child: Text('\${plot.label}\n\${plot.area.toInt()} sqft', textAlign: TextAlign.center)),
                  ),
                );
              }).toList(),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Tap an available plot to reserve and go to checkout (prototype).'),
          )
        ],
      ),
    );
  }
}

class MockCheckoutScreen extends StatelessWidget {
  final dynamic plot;
  const MockCheckoutScreen({super.key, required this.plot});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mock Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Plot: \${plot.label}'),
            Text('Area: \${plot.area} sqft'),
            Text('Price: ₹\${(plot.price * plot.area).toStringAsFixed(0)}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // simulate payment success
                await Future.delayed(const Duration(seconds: 1));
                Navigator.pop(context, true);
              },
              child: const Text('Pay (Mock)'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel'))
          ],
        ),
      ),
    );
  }
}
