import 'dart:math';

enum CoordSystem { cartesian, polar }

enum FigureType { unknown, point, line, triangle, quadrilateral, polygon }

class CartCoords {
  final double x;
  final double y;
  CartCoords(this.x, this.y);
}

class PolarCoords {
  final double r;
  final double a;
  PolarCoords(this.r, this.a);
}

class CartesianPoint {
  double _x;
  double _y;

  double get x => _x;
  double get y => _y;

  CartesianPoint([this._x = 0, this._y = 0]);

  void move(double dx, double dy) {
    _x += dx;
    _y += dy;
  }
}

class PolarPoint {
  double _radius;
  double _angle;

  double get radius => _radius;
  double get angle => _angle;

  PolarPoint([this._radius = 0, this._angle = 0]);

  void move(double dr, double da) {
    _radius += dr;
    _angle += da;
  }
}

class Point {
  double _x = 0;
  double _y = 0;
  double _radius = 0;
  double _angle = 0;

  double get x => _x;
  double get y => _y;
  double get radius => _radius;
  double get angle => _angle;

  Point.cartesian([double x = 0, double y = 0]) {
    _x = x;
    _y = y;
    _radius = sqrt(x * x + y * y);
    _angle = atan2(y, x);
  }

  Point.polar([double radius = 0, double angle = 0]) {
    _radius = radius;
    _angle = angle;
    _x = radius * cos(angle);
    _y = radius * sin(angle);
  }

  Point.fromCart(CartCoords c) : this.cartesian(c.x, c.y);

  Point.fromPolar(PolarCoords c) : this.polar(c.r, c.a);

  void moveCartesian(double dx, double dy) {
    _x += dx;
    _y += dy;
    _radius = sqrt(_x * _x + _y * _y);
    _angle = atan2(_y, _x);
  }

  void movePolar(double dr, double da) {
    _radius += dr;
    _angle += da;
    _x = _radius * cos(_angle);
    _y = _radius * sin(_angle);
  }

  String format([CoordSystem system = CoordSystem.cartesian]) {
    if (system == CoordSystem.polar) {
      return 'Polar(r: $_radius, a: $_angle)';
    }
    return 'Cartesian(x: $_x, y: $_y)';
  }

  static Point createCartesian(double x, double y) => Point.cartesian(x, y);
  static Point createPolar(double r, double a) => Point.polar(r, a);
  static Point createFromCart(CartCoords c) => Point.fromCart(c);
  static Point createFromPolar(PolarCoords c) => Point.fromPolar(c);
}

extension PointMath on Point {
  static double distance(Point a, Point b) {
    return sqrt(pow(b.x - a.x, 2) + pow(b.y - a.y, 2));
  }
}

class Figure {
  final List<Point> _points;
  late final FigureType type;

  List<Point> get points => List.unmodifiable(_points);

  Figure(List<Point> points) : _points = List.from(points) {
    type = _detectType(_points.length);
  }

  FigureType _detectType(int count) {
    switch (count) {
      case 1:
        return FigureType.point;
      case 2:
        return FigureType.line;
      case 3:
        return FigureType.triangle;
      case 4:
        return FigureType.quadrilateral;
      default:
        return count > 4 ? FigureType.polygon : FigureType.unknown;
    }
  }

  Point operator [](int index) => _points[index];
}

extension FigureGeometry on Figure {
  static double calcPerimeter(Figure f) {
    if (f.points.length < 2) return 0;
    double sum = 0;
    for (int i = 0; i < f.points.length; i++) {
      final p1 = f.points[i];
      final p2 = f.points[(i + 1) % f.points.length];
      sum += PointMath.distance(p1, p2);
    }
    return f.points.length == 2 ? sum / 2 : sum;
  }

  static double calcArea(Figure f) {
    if (f.points.length < 3) return 0;
    double sum = 0;
    for (int i = 0; i < f.points.length; i++) {
      final p1 = f.points[i];
      final p2 = f.points[(i + 1) % f.points.length];
      sum += (p1.x * p2.y) - (p2.x * p1.y);
    }
    return sum.abs() / 2;
  }

  double get perimeter => calcPerimeter(this);
  double get area => calcArea(this);
}

void main() {
  final p1 = Point.createCartesian(0, 0);
  final p2 = Point.createCartesian(0, 4);
  final p3 = Point.createCartesian(3, 0);

  final f = Figure([p1, p2, p3]);
  print(f.type);
  print(f[1].format());
  print(f.perimeter);
  print(f.area);
}