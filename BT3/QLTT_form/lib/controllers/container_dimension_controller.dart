import 'package:material_ui/material_ui.dart';

class ContainerDimensionController extends ChangeNotifier {
  double _radius = 50.0;

  double get radius => _radius;

  void updateRadius(double newRadius) {
    _radius = newRadius;
    notifyListeners();
  }
}