namespace shapes {
// <- keyword

class Circle final : public Shape {
// <- keyword
//           ^ keyword
//                   ^ keyword
public:
// <- keyword
  virtual double area() const override;
  // <- keyword
  //             ^ function
};

}

template <typename T>
// <- keyword
//        ^ keyword
concept Small = sizeof(T) < 8;
// <- keyword

void run() {
  auto *p = new int(1);
  // <- type
  //        ^ keyword
  delete p;
  // <- keyword
  p = nullptr;
  //  ^ constant
  this->stop();
  // <- variable.builtin
  throw 1;
  // <- keyword
}
