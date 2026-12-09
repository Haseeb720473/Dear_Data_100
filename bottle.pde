class bottle {
  PImage img;
  float x, y;


  bottle(PImage img_, float x_, float y_ ) {
    img =img_;
    x = x_;
    y = y_;
  }
  void display() {
    image(img, x, y);
  }
}
