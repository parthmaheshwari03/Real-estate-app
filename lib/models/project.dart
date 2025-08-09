class Plot {
  final String id;
  final String label;
  final double area;
  final double price;
  String status; // available | held | sold

  Plot({required this.id, required this.label, required this.area, required this.price, this.status = 'available'});
}

class Project {
  final String id;
  final String name;
  final String location;
  final String masterPlanAsset; // local asset path for prototype
  final List<Plot> plots;

  Project({required this.id, required this.name, required this.location, required this.masterPlanAsset, required this.plots});
}
