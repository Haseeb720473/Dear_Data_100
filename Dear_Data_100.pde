int screen = 2; //<>//
String[] lines;
String [] drinks;
String [] date;
String [] time;
String [] uniquedrinks;
String [] dates;
PImage img;
PImage pepsiM, cola, rb, rbIce, rbPeach, straw, robins, choco, shake, colaD, colaZ, fanta;
ArrayList<bottle> bottles;
int n = 0;
int m = 0;
void setup()
{
  size(700, 700);
  background(255);
  textSize(26);
  textAlign(LEFT, CENTER);

  img = loadImage ("bottle.png");
  pepsiM = loadImage ("pepsi_max.png");
  pepsiM.resize(70, 0);
  cola = loadImage ("coca_cola.png");
  cola.resize(70, 0);
  rb = loadImage ("rb.png");
  rb.resize(70, 0);
  rbIce = loadImage("rb_ice.png");
  rbIce.resize(70, 0);
  rbPeach = loadImage("rb_peach.png");
  rbPeach.resize(70, 0);
  straw = loadImage("strawberry.png");
  straw.resize(70, 0);
  robins = loadImage("blackcurrant.png");
  robins.resize(70, 0);
  choco = loadImage("hot_chocolate.png");
  choco.resize(70, 0);
  shake = loadImage("milkshake.png");
  shake.resize(70, 0);
  colaD = loadImage("diet_cola.png");
  colaD.resize(70, 0);
  colaZ = loadImage("cola_zero.png");
  colaZ.resize(70, 0);
  fanta = loadImage("fanta.png");
  fanta.resize(70, 0);

  img.resize(70, 0);
  bottles = new ArrayList<bottle>();
  lines = loadStrings("drinks.txt");
  drinks = new String[lines.length];
  date = new String[lines.length];
  time = new String[lines.length];
  uniquedrinks = new String[drinks.length];
  dates = new String[date.length];
  for (int i=0; i<lines.length; i=i+1)
  {
    String[] values = split(lines[i], ",");

    drinks[i] = values[0];
    date[i] = values[1];
    time[i] = values[2];
  }
  uniquedrinks = sorting(drinks, uniquedrinks);
  dates = sorting(date, dates);
}

void draw() {
  bottles.clear();

  if (screen == 2) {
    background(255);
    visual();
    for (bottle b : bottles) {
      b.display();
      
    }
  } else {
    background(255);
    bottles.add(new bottle(img, 30, 70));
    bottles.add(new bottle(pepsiM, 30, 140));
    bottles.add(new bottle(rbIce, 30, 210));
    bottles.add(new bottle(rbPeach, 30, 280));
    bottles.add(new bottle(rb, 30, 350));
    bottles.add(new bottle(cola, 30, 420));
    bottles.add(new bottle(straw, 30, 490));
    bottles.add(new bottle(robins, 350, 70));
    bottles.add(new bottle(choco, 350, 140));
    bottles.add(new bottle(shake, 350, 210));
    bottles.add(new bottle(colaD, 350, 280));
    bottles.add(new bottle(colaZ, 350, 350));
    bottles.add(new bottle(fanta, 350, 420));
    for (bottle b : bottles) {
      b.display();
    }
    fill(0);

    text("Nothing", 100, 110);
    text("Pepsi Max", 100, 180);
    text("Red Bull Ice Edition", 100, 250);
    text("Red Bull Peach Edition", 100, 320);
    text("Red Bull", 100, 390);
    text("Coca Cola", 100, 460);
    text("Strawberry Boba", 100, 530);
    text("Robinsons Blackcurrant", 420, 110);
    text("Hot Chocolate", 420, 180);
    text("Millionaire Shake", 420, 250);
    text("Diet Coca Cola", 420, 320);
    text("Coca Cola Zero", 420, 390);
    text("Fanta Fruit Twist", 420, 460);
  }
  noLoop();
}


String[] sorting(String[] x, String[] y) {
  int count =0;
  for (int i = 1; i < x.length; i++) {

    boolean found = false;

    for (int j = 0; j < count; j++) {

      if (x[i].equals(y[j])) {
        found = true;
      }
    }

    if (found == false) {
      y[count] = x[i];
      count++;
    }
  }
  return subset(y, 0, count);
}
void keyPressed() {
  if (key =='1') {
    screen = 1;
  }

  if (key =='2') {
    screen = 2;
    m = 0;
    n = 0;
  }
  redraw();
}

void visual() {
  for (int i = 0; i<drinks.length; i++) {
    if (drinks[i].equals("Nothing")) {
      bottles.add(new bottle(img, n, m));
    };
    if (drinks[i].equals("Pepsi Max")) {
      bottles.add(new bottle(pepsiM, n, m));
    };
    if (drinks[i].equals("Red Bull Ice Edition")) {
      bottles.add(new bottle(rbIce, n, m));
    };
    if (drinks[i].equals("Red Bull Peach Edition")) {
      bottles.add(new bottle(rbPeach, n, m));
    };
    if (drinks[i].equals("Red Bull")) {
      bottles.add(new bottle(rb, n, m));
    };
    if (drinks[i].equals("Coca Cola")) {
      bottles.add(new bottle(cola, n, m));
    };
    if (drinks[i].equals("Strawberry Boba")) {
      bottles.add(new bottle(straw, n, m));
    };
    if (drinks[i].equals("Robinsons Blackcurrant")) {
      bottles.add(new bottle(robins, n, m));
    };
    if (drinks[i].equals("Hot Chocolate")) {
      bottles.add(new bottle(choco, n, m));
    };
    if (drinks[i].equals("Millionaire Shake")) {
      bottles.add(new bottle(shake, n, m));
    };
    if (drinks[i].equals("Diet Coca Cola")) {
      bottles.add(new bottle(colaD, n, m));
    };
    if (drinks[i].equals("Coca Cola Zero")) {
      bottles.add(new bottle(colaZ, n, m));
    };
    if (drinks[i].equals("Fanta Fruit Twist")) {
      bottles.add(new bottle(fanta, n, m));
    };
    n =n+70;
    if (n>=width) {
      m =m+70;
      n =0;
    }
  }
}
