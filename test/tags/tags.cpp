struct Point { int x; };
//     ^ definition.class

class Canvas {
//    ^ definition.class
  void clear();
  //   ^ definition.function
};

enum Mode { Fast, Slow };
//   ^ definition.type

typedef unsigned long Handle;
//                    ^ definition.type

void draw(Canvas &canvas) {}
//   ^ definition.function

void Canvas::clear() {}
//           ^ definition.method
